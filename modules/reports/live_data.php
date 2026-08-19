<?php
error_reporting(E_ALL);
ini_set('display_errors', 1);
// modules/reports/live_data.php
// AJAX JSON endpoint — powers the realtime "Live Reports" dashboard on
// modules/reports/index.php. Every query here reads straight from the
// database, so every call reflects the current state (no caching), and
// index.php polls this endpoint on an interval to keep the dashboard
// connected/live without a full page reload.

require_once __DIR__ . '/../../config/database.php';
require_once __DIR__ . '/../../includes/auth.php';

header('Content-Type: application/json');

if (!hasAnyRole(['Administrator', 'Registrar', 'Teacher'])) {
    http_response_code(403);
    echo json_encode(['error' => 'Forbidden']);
    exit;
}

$active_sy = getRecord("SELECT * FROM school_years WHERE is_active = 1");
$school_year_id = $active_sy['sy_id'] ?? 0;

$pass_mark_row = getRecord("SELECT setting_value FROM system_settings WHERE setting_key = 'grading_pass_mark'");
$pass_mark = floatval($pass_mark_row['setting_value'] ?? 75);

$term = isset($_GET['term']) ? sanitize($_GET['term']) : '1st Quarter';
$valid_terms = ['1st Quarter', '2nd Quarter', '3rd Quarter', '4th Quarter'];
if (!in_array($term, $valid_terms, true)) {
    $term = '1st Quarter';
}

// ============================================================
// 1. ENROLLMENT STATUS — live counts per grade level
// ============================================================
$enrollment_status = getRecords("
    SELECT grade_level,
           SUM(CASE WHEN enrollment_status = 'Pending' THEN 1 ELSE 0 END) AS pending,
           SUM(CASE WHEN enrollment_status = 'Approved' THEN 1 ELSE 0 END) AS approved,
           SUM(CASE WHEN enrollment_status = 'Rejected' THEN 1 ELSE 0 END) AS rejected,
           COUNT(*) AS total
    FROM enrollments
    WHERE school_year_id = ?
    GROUP BY grade_level
    ORDER BY grade_level
", [$school_year_id]);

$enrollment_totals = getRecord("
    SELECT
        SUM(CASE WHEN enrollment_status = 'Pending' THEN 1 ELSE 0 END) AS pending,
        SUM(CASE WHEN enrollment_status = 'Approved' THEN 1 ELSE 0 END) AS approved,
        SUM(CASE WHEN enrollment_status = 'Rejected' THEN 1 ELSE 0 END) AS rejected,
        COUNT(*) AS total
    FROM enrollments
    WHERE school_year_id = ?
", [$school_year_id]);

// ============================================================
// 2. SECTION OCCUPANCY — capacity vs. approved vs. still-pending walk-ins
// ============================================================
$section_occupancy = getRecords("
    SELECT sec.section_id, sec.section_name, sec.grade_level, sec.strand,
           sec.capacity, sec.current_enrollment AS approved,
           COALESCE(p.pending_count, 0) AS pending
    FROM sections sec
    LEFT JOIN (
        SELECT section_id, COUNT(*) AS pending_count
        FROM enrollments
        WHERE school_year_id = ? AND enrollment_status = 'Pending'
        GROUP BY section_id
    ) p ON p.section_id = sec.section_id
    WHERE sec.is_active = 1
    ORDER BY sec.grade_level, sec.section_name
", [$school_year_id]);

foreach ($section_occupancy as &$sec) {
    $sec['capacity'] = intval($sec['capacity']);
    $sec['approved'] = intval($sec['approved']);
    $sec['pending'] = intval($sec['pending']);
    $occupied = $sec['approved'] + $sec['pending'];
    $sec['remaining'] = max(0, $sec['capacity'] - $occupied);
    $sec['occupied'] = $occupied;
    $sec['percent_full'] = $sec['capacity'] > 0 ? round(min(100, ($occupied / $sec['capacity']) * 100)) : 0;
}
unset($sec);

// ============================================================
// 3. GRADE SUBMISSION / COMPLETION TRACKER (per selected term)
// ============================================================
$grade_completion = getRecords("
    SELECT ts.teacher_id, u.first_name, u.last_name, ts.subject_code, sub.subject_name,
           ts.section_id, sec.section_name, sec.grade_level,
           (SELECT COUNT(*) FROM enrollments e 
            WHERE e.section_id = ts.section_id AND e.school_year_id = ts.school_year_id 
            AND e.enrollment_status = 'Approved') AS expected_students,
           (SELECT COUNT(DISTINCT g.student_id) FROM grades g 
            WHERE g.subject_code = ts.subject_code AND g.section_id = ts.section_id 
            AND g.school_year_id = ts.school_year_id AND g.term = ?) AS graded_students
    FROM teacher_subjects ts
    JOIN users u ON u.user_id = ts.teacher_id
    JOIN subjects sub ON sub.subject_code = ts.subject_code
    JOIN sections sec ON sec.section_id = ts.section_id
    WHERE ts.school_year_id = ?
    ORDER BY sec.grade_level, sec.section_name, sub.subject_name
", [$term, $school_year_id]);

foreach ($grade_completion as &$row) {
    $row['expected_students'] = intval($row['expected_students']);
    $row['graded_students'] = intval($row['graded_students']);
    $row['complete'] = $row['expected_students'] > 0 && $row['graded_students'] >= $row['expected_students'];
    $row['teacher_name'] = trim($row['first_name'] . ' ' . $row['last_name']);
}
unset($row);

// ============================================================
// 4. AT-RISK STUDENTS — average grade within +/-5 of the passing mark
// ============================================================
$at_risk_low = $pass_mark - 5;
$at_risk_high = $pass_mark + 5;

$at_risk = getRecords("
    SELECT s.student_id, s.lrn, s.first_name, s.last_name, s.grade_level,
           sec.section_name, AVG(g.final_grade) AS average
    FROM students s
    JOIN enrollments e ON e.student_id = s.student_id AND e.school_year_id = ?
    LEFT JOIN sections sec ON sec.section_id = e.section_id
    JOIN grades g ON g.student_id = s.student_id AND g.school_year_id = ?
    WHERE s.is_active = 1 AND e.enrollment_status = 'Approved'
    GROUP BY s.student_id
    HAVING average >= ? AND average < ?
    ORDER BY average ASC
", [$school_year_id, $school_year_id, $at_risk_low, $at_risk_high]);

foreach ($at_risk as &$stu) {
    $stu['average'] = round(floatval($stu['average']), 2);
    $stu['student_name'] = trim($stu['last_name'] . ', ' . $stu['first_name']);
}
unset($stu);

// Students already failing (below the at-risk band) — surfaced separately
$failing = getRecords("
    SELECT s.student_id, s.lrn, s.first_name, s.last_name, s.grade_level,
           sec.section_name, AVG(g.final_grade) AS average
    FROM students s
    JOIN enrollments e ON e.student_id = s.student_id AND e.school_year_id = ?
    LEFT JOIN sections sec ON sec.section_id = e.section_id
    JOIN grades g ON g.student_id = s.student_id AND g.school_year_id = ?
    WHERE s.is_active = 1 AND e.enrollment_status = 'Approved'
    GROUP BY s.student_id
    HAVING average < ?
    ORDER BY average ASC
", [$school_year_id, $school_year_id, $at_risk_low]);

foreach ($failing as &$stu) {
    $stu['average'] = round(floatval($stu['average']), 2);
    $stu['student_name'] = trim($stu['last_name'] . ', ' . $stu['first_name']);
}
unset($stu);

// ============================================================
// 5. TEACHER LOAD — subjects/sections handled per teacher
// ============================================================
$teacher_load = getRecords("
    SELECT u.user_id AS teacher_id, u.first_name, u.last_name,
           COUNT(DISTINCT ts.subject_code) AS subjects_count,
           COUNT(DISTINCT ts.section_id) AS sections_count
    FROM users u
    JOIN teacher_subjects ts ON ts.teacher_id = u.user_id AND ts.school_year_id = ?
    WHERE u.role_id = 3 AND u.is_active = 1
    GROUP BY u.user_id
    ORDER BY sections_count DESC, u.last_name
", [$school_year_id]);

foreach ($teacher_load as &$t) {
    $t['subjects_count'] = intval($t['subjects_count']);
    $t['sections_count'] = intval($t['sections_count']);
    $t['teacher_name'] = trim($t['first_name'] . ' ' . $t['last_name']);
}
unset($t);

echo json_encode([
    'generated_at' => date('Y-m-d H:i:s'),
    'school_year' => $active_sy['sy_name'] ?? null,
    'term' => $term,
    'pass_mark' => $pass_mark,
    'enrollment_status' => $enrollment_status,
    'enrollment_totals' => $enrollment_totals,
    'section_occupancy' => $section_occupancy,
    'grade_completion' => $grade_completion,
    'at_risk' => $at_risk,
    'failing' => $failing,
    'teacher_load' => $teacher_load,
]);
