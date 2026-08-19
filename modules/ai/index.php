<?php
error_reporting(E_ALL);
ini_set('display_errors', 1);
// modules/ai/index.php
// AI Analytics Dashboard

require_once __DIR__ . '/../../config/database.php';
require_once __DIR__ . '/../../includes/auth.php';

if (!defined('BASE_URL')) {
    define('BASE_URL', '/watdahel/');
}

if (!hasAnyRole(['Administrator', 'Teacher'])) {
    header('Location: ../../index.php');
    exit;
}

$page_title = 'AI Analytics';
$current_page = 'ai';
$base_url = '../../';

// Get active school year
$active_sy = getRecord("SELECT * FROM school_years WHERE is_active = 1");

// Get teacher's classes if teacher
$teacher_id = $_SESSION['user_id'];
$is_teacher = hasRole('Teacher');

// Get students based on role
$students = [];
if ($is_teacher) {
    // Get students from teacher's classes
    $students = getRecords("
        SELECT DISTINCT s.student_id, s.lrn, s.first_name, s.last_name, s.grade_level
        FROM students s
        JOIN enrollments e ON s.student_id = e.student_id
        JOIN teacher_subjects ts ON e.section_id = ts.section_id
        WHERE ts.teacher_id = ? AND e.school_year_id = ? AND e.enrollment_status = 'Approved'
        ORDER BY s.last_name, s.first_name",
        [$teacher_id, $active_sy['sy_id'] ?? 0]
    );
} else {
    // Administrator - get all students
    $students = getRecords("
        SELECT s.student_id, s.lrn, s.first_name, s.last_name, s.grade_level
        FROM students s
        JOIN enrollments e ON s.student_id = e.student_id
        WHERE e.school_year_id = ? AND e.enrollment_status = 'Approved'
        ORDER BY s.last_name, s.first_name",
        [$active_sy['sy_id'] ?? 0]
    );
}

// Run AI analysis for each student
$ai_results = [];
$at_risk = [];
$top_performers = [];
$class_averages = [];

foreach ($students as $student) {
    // Get grades for this student
    $grades = getRecords("
        SELECT sub.subject_name, g.final_grade, g.term
        FROM grades g
        JOIN subjects sub ON g.subject_code = sub.subject_code
        WHERE g.student_id = ? AND g.school_year_id = ?
        ORDER BY g.term",
        [$student['student_id'], $active_sy['sy_id'] ?? 0]
    );

    if ($grades && count($grades) > 0) {
        $final_grades = array_column($grades, 'final_grade');
        $average = array_sum($final_grades) / count($final_grades);
        $min_grade = min($final_grades);
        $max_grade = max($final_grades);

        // Determine risk level
        $risk_level = 'Low';
        if ($average < 75 || $min_grade < 70) {
            $risk_level = 'High';
        } elseif ($average < 80 || $min_grade < 75) {
            $risk_level = 'Medium';
        }

        // Generate recommendations
        $recommendations = [];
        if ($risk_level === 'High') {
            $recommendations[] = 'Student needs immediate academic intervention.';
            if ($min_grade < 70) {
                $recommendations[] = 'Schedule parent-teacher conference.';
            }
        }
        if ($average < 75) {
            $recommendations[] = 'Additional remedial classes recommended.';
        }
        if ($min_grade < 75 && $average >= 75) {
            $recommendations[] = 'Focus on improving weakest subject(s).';
        }
        if ($average >= 90) {
            $recommendations[] = 'Excellent performance! Consider advanced work.';
        } else if ($average >= 85) {
            $recommendations[] = 'Good performance. Keep up the momentum.';
        }

        if (empty($recommendations)) {
            $recommendations[] = 'Student is performing at expected level.';
        }

        $ai_results[$student['student_id']] = [
            'student' => $student,
            'grades' => $grades,
            'average' => $average,
            'min_grade' => $min_grade,
            'max_grade' => $max_grade,
            'risk_level' => $risk_level,
            'recommendations' => implode(' ', $recommendations),
            'subject_count' => count($grades)
        ];

        // Track at-risk and top performers
        if ($risk_level === 'High') {
            $at_risk[] = $student['student_id'];
        }
        if ($average >= 90) {
            $top_performers[] = $student['student_id'];
        }

        // Class averages by subject
        foreach ($grades as $grade) {
            if (!isset($class_averages[$grade['subject_name']])) {
                $class_averages[$grade['subject_name']] = ['total' => 0, 'count' => 0];
            }
            $class_averages[$grade['subject_name']]['total'] += $grade['final_grade'];
            $class_averages[$grade['subject_name']]['count']++;
        }
    }
}

// Save AI analysis results to database
foreach ($ai_results as $student_id => $result) {
    $existing = getRecord(
        "SELECT analysis_id FROM ai_analysis WHERE student_id = ? AND school_year_id = ?",
        [$student_id, $active_sy['sy_id'] ?? 0]
    );

    $analysis_data = json_encode([
        'average' => $result['average'],
        'min_grade' => $result['min_grade'],
        'max_grade' => $result['max_grade'],
        'subject_count' => $result['subject_count']
    ]);

    if ($existing) {
        $sql = "UPDATE ai_analysis SET 
                performance_score = ?, risk_level = ?, analysis_data = ?, recommendations = ?, generated_at = NOW()
                WHERE analysis_id = ?";
        executeQuery($sql, [
            $result['average'],
            $result['risk_level'],
            $analysis_data,
            $result['recommendations'],
            $existing['analysis_id']
        ]);
    } else {
        $sql = "INSERT INTO ai_analysis (student_id, school_year_id, term, performance_score, risk_level, analysis_data, recommendations)
                VALUES (?, ?, ?, ?, ?, ?, ?)";
        executeQuery($sql, [
            $student_id,
            $active_sy['sy_id'] ?? 0,
            'Overall',
            $result['average'],
            $result['risk_level'],
            $analysis_data,
            $result['recommendations']
        ]);
    }
}

// Calculate overall statistics
$total_students = count($students);
$at_risk_count = count($at_risk);
$top_count = count($top_performers);
$passing_count = 0;
$failing_count = 0;

foreach ($ai_results as $result) {
    if ($result['average'] >= 75) {
        $passing_count++;
    } else {
        $failing_count++;
    }
}

// Calculate subject averages
$subject_averages = [];
foreach ($class_averages as $subject => $data) {
    $subject_averages[$subject] = round($data['total'] / $data['count'], 2);
}
arsort($subject_averages);

include '../../includes/header.php';
?>

<div class="row mt-4">
    <div class="col-12">
        <div class="d-flex justify-content-between align-items-center mb-4">
            <h2><i class="fas fa-brain text-primary me-2"></i>AI Analytics Dashboard</h2>
            <button class="btn btn-primary" onclick="location.reload()">
                <i class="fas fa-sync me-2"></i>Refresh Analysis
            </button>
        </div>
    </div>
</div>

<!-- Summary Cards -->
<div class="row g-3 mb-4">
    <div class="col-xl-3 col-md-6">
        <div class="card stats-card border-0 shadow-sm rounded-3">
            <div class="card-body">
                <div class="d-flex justify-content-between align-items-center">
                    <div>
                        <h6 class="text-muted mb-1">Total Students Analyzed</h6>
                        <h2 class="mb-0 fw-bold"><?php echo number_format($total_students); ?></h2>
                    </div>
                    <div class="stats-icon bg-primary bg-opacity-10">
                        <i class="fas fa-users text-primary"></i>
                    </div>
                </div>
            </div>
        </div>
    </div>
    <div class="col-xl-3 col-md-6">
        <div class="card stats-card border-0 shadow-sm rounded-3">
            <div class="card-body">
                <div class="d-flex justify-content-between align-items-center">
                    <div>
                        <h6 class="text-muted mb-1">Passing Students</h6>
                        <h2 class="mb-0 fw-bold text-success"><?php echo number_format($passing_count); ?></h2>
                    </div>
                    <div class="stats-icon bg-success bg-opacity-10">
                        <i class="fas fa-check-circle text-success"></i>
                    </div>
                </div>
                <div class="mt-2">
                    <small class="text-muted"><?php echo $total_students > 0 ? round(($passing_count / $total_students) * 100, 1) : 0; ?>% of total</small>
                </div>
            </div>
        </div>
    </div>
    <div class="col-xl-3 col-md-6">
        <div class="card stats-card border-0 shadow-sm rounded-3">
            <div class="card-body">
                <div class="d-flex justify-content-between align-items-center">
                    <div>
                        <h6 class="text-muted mb-1">At-Risk Students</h6>
                        <h2 class="mb-0 fw-bold text-danger"><?php echo number_format($at_risk_count); ?></h2>
                    </div>
                    <div class="stats-icon bg-danger bg-opacity-10">
                        <i class="fas fa-exclamation-triangle text-danger"></i>
                    </div>
                </div>
                <div class="mt-2">
                    <small class="text-muted"><?php echo $total_students > 0 ? round(($at_risk_count / $total_students) * 100, 1) : 0; ?>% of total</small>
                </div>
            </div>
        </div>
    </div>
    <div class="col-xl-3 col-md-6">
        <div class="card stats-card border-0 shadow-sm rounded-3">
            <div class="card-body">
                <div class="d-flex justify-content-between align-items-center">
                    <div>
                        <h6 class="text-muted mb-1">Top Performers</h6>
                        <h2 class="mb-0 fw-bold text-warning"><?php echo number_format($top_count); ?></h2>
                    </div>
                    <div class="stats-icon bg-warning bg-opacity-10">
                        <i class="fas fa-star text-warning"></i>
                    </div>
                </div>
                <div class="mt-2">
                    <small class="text-muted">Students with 90%+ average</small>
                </div>
            </div>
        </div>
    </div>
</div>

<!-- Subject Performance -->
<?php if ($subject_averages): ?>
    <div class="card shadow-sm rounded-3 mb-4">
        <div class="card-header bg-white border-0 pt-3">
            <h5 class="mb-0"><i class="fas fa-chart-bar text-primary me-2"></i>Subject Performance</h5>
        </div>
        <div class="card-body">
            <div class="table-responsive">
                <table class="table table-hover">
                    <thead class="table-light">
                        <tr>
                            <th>Subject</th>
                            <th>Average Grade</th>
                            <th>Status</th>
                        </tr>
                    </thead>
                    <tbody>
                        <?php foreach ($subject_averages as $subject => $avg): ?>
                            <tr>
                                <td><?php echo htmlspecialchars($subject); ?></td>
                                <td><strong><?php echo number_format($avg, 2); ?>%</strong></td>
                                <td>
                                    <span class="badge bg-<?php echo $avg >= 75 ? 'success' : 'danger'; ?>">
                                        <?php echo $avg >= 75 ? 'Passing' : 'Needs Improvement'; ?>
                                    </span>
                                </td>
                            </tr>
                        <?php endforeach; ?>
                    </tbody>
                </table>
            </div>
        </div>
    </div>
<?php endif; ?>

<!-- At-Risk Students -->
<div class="card shadow-sm rounded-3 mb-4">
    <div class="card-header bg-white border-0 pt-3 d-flex justify-content-between align-items-center">
        <h5 class="mb-0"><i class="fas fa-exclamation-triangle text-danger me-2"></i>At-Risk Students</h5>
        <span class="badge bg-danger"><?php echo $at_risk_count; ?> students</span>
    </div>
    <div class="card-body p-0">
        <?php if ($at_risk_count > 0): ?>
            <div class="table-responsive">
                <table class="table table-hover mb-0">
                    <thead class="table-light">
                        <tr>
                            <th>LRN</th>
                            <th>Student Name</th>
                            <th>Grade Level</th>
                            <th>Average</th>
                            <th>Lowest Grade</th>
                            <th>Recommendations</th>
                        </tr>
                    </thead>
                    <tbody>
                        <?php foreach ($ai_results as $result): ?>
                            <?php if ($result['risk_level'] === 'High'): ?>
                                <tr class="table-danger">
                                    <td><?php echo htmlspecialchars($result['student']['lrn']); ?></td>
                                    <td><?php echo htmlspecialchars($result['student']['last_name'] . ', ' . $result['student']['first_name']); ?></td>
                                    <td><?php echo htmlspecialchars($result['student']['grade_level']); ?></td>
                                    <td><strong><?php echo number_format($result['average'], 2); ?>%</strong></td>
                                    <td><?php echo number_format($result['min_grade'], 2); ?>%</td>
                                    <td><span class="text-danger"><i class="fas fa-info-circle me-1"></i><?php echo htmlspecialchars($result['recommendations']); ?></span></td>
                                </tr>
                            <?php endif; ?>
                        <?php endforeach; ?>
                    </tbody>
                </table>
            </div>
        <?php else: ?>
            <div class="text-center py-4 text-muted">
                <i class="fas fa-check-circle fa-2x text-success d-block mb-2"></i>
                No at-risk students identified. Great job!
            </div>
        <?php endif; ?>
    </div>
</div>

<!-- Top Performers -->
<div class="card shadow-sm rounded-3">
    <div class="card-header bg-white border-0 pt-3 d-flex justify-content-between align-items-center">
        <h5 class="mb-0"><i class="fas fa-star text-warning me-2"></i>Top Performers</h5>
        <span class="badge bg-warning"><?php echo $top_count; ?> students</span>
    </div>
    <div class="card-body p-0">
        <?php if ($top_count > 0): ?>
            <div class="table-responsive">
                <table class="table table-hover mb-0">
                    <thead class="table-light">
                        <tr>
                            <th>LRN</th>
                            <th>Student Name</th>
                            <th>Grade Level</th>
                            <th>Average</th>
                            <th>Highest Grade</th>
                            <th>Recommendations</th>
                        </tr>
                    </thead>
                    <tbody>
                        <?php
                        $sorted_results = $ai_results;
                        usort($sorted_results, function ($a, $b) {
                            return $b['average'] <=> $a['average'];
                        });
                        $top_10 = array_slice($sorted_results, 0, 10);
                        ?>
                        <?php foreach ($top_10 as $result): ?>
                            <?php if ($result['average'] >= 90): ?>
                                <tr class="table-success">
                                    <td><?php echo htmlspecialchars($result['student']['lrn']); ?></td>
                                    <td><?php echo htmlspecialchars($result['student']['last_name'] . ', ' . $result['student']['first_name']); ?></td>
                                    <td><?php echo htmlspecialchars($result['student']['grade_level']); ?></td>
                                    <td><strong><?php echo number_format($result['average'], 2); ?>%</strong></td>
                                    <td><?php echo number_format($result['max_grade'], 2); ?>%</td>
                                    <td><span class="text-success"><i class="fas fa-award me-1"></i><?php echo htmlspecialchars($result['recommendations']); ?></span></td>
                                </tr>
                            <?php endif; ?>
                        <?php endforeach; ?>
                    </tbody>
                </table>
            </div>
        <?php else: ?>
            <div class="text-center py-4 text-muted">
                <i class="fas fa-star fa-2x d-block mb-2"></i>
                No top performers identified yet.
            </div>
        <?php endif; ?>
    </div>
</div>

<?php include '../../includes/footer.php'; ?>