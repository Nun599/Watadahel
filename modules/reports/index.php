<?php
error_reporting(E_ALL);
ini_set('display_errors', 1);
// modules/reports/index.php
// Report generation

require_once __DIR__ . '/../../config/database.php';
require_once __DIR__ . '/../../includes/auth.php';

if (!defined('BASE_URL')) {
    define('BASE_URL', '/watdahel/');
}

if (!hasAnyRole(['Administrator', 'Registrar', 'Teacher'])) {
    header('Location: ../../index.php');
    exit;
}

$page_title = 'Reports';
$current_page = 'reports';
$base_url = '../../';

// Get active school year
$active_sy = getRecord("SELECT * FROM school_years WHERE is_active = 1");

// Get sections for filtering
$sections = getRecords("SELECT section_id, section_name, grade_level FROM sections WHERE is_active = 1 ORDER BY grade_level, section_name");

// Get grade levels
$grade_levels = ['Grade 7', 'Grade 8', 'Grade 9', 'Grade 10', 'Grade 11', 'Grade 12'];

// Handle report generation
$generated_report = null;
$report_type = isset($_GET['report_type']) ? sanitize($_GET['report_type']) : '';
$section_id = isset($_GET['section_id']) ? intval($_GET['section_id']) : 0;
$grade_level = isset($_GET['grade_level']) ? sanitize($_GET['grade_level']) : '';
$student_id = isset($_GET['student_id']) ? intval($_GET['student_id']) : 0;

if ($report_type && ($section_id || $grade_level || $student_id)) {
    ob_start();
    
    switch ($report_type) {
        case 'sf1':
            generateSF1($section_id, $grade_level);
            break;
        case 'sf5':
            generateSF5($section_id);
            break;
        case 'sf9':
            generateSF9($student_id);
            break;
        case 'grade_summary':
            generateGradeSummary($section_id);
            break;
        case 'report_card':
            generateReportCard($student_id);
            break;
    }
    
    $generated_report = ob_get_clean();
}

// Function to generate SF1 - School Register
function generateSF1($section_id, $grade_level) {
    ?>
    <!DOCTYPE html>
    <html>
    <head>
        <title>SF1 - School Register</title>
        <style>
            body { font-family: Arial, sans-serif; font-size: 12px; }
            .header { text-align: center; margin-bottom: 20px; }
            .header h2 { margin: 0; }
            .header p { margin: 5px 0; }
            table { width: 100%; border-collapse: collapse; margin-top: 10px; }
            table th, table td { border: 1px solid #000; padding: 5px; text-align: left; }
            table th { background: #f0f0f0; }
        </style>
    </head>
    <body>
        <div class="header">
            <h2>DEPARTMENT OF EDUCATION</h2>
            <h3>SCHOOL FORM 1 (SF1) - School Register</h3>
            <p><strong>Imelda Integrated Secondary School</strong></p>
            <p>School Year: <?php echo date('Y') . '-' . (date('Y') + 1); ?></p>
            <?php if ($section_id): ?>
                <?php $section = getRecord("SELECT section_name, grade_level FROM sections WHERE section_id = ?", [$section_id]); ?>
                <p>Section: <?php echo htmlspecialchars($section['section_name'] ?? 'N/A'); ?></p>
                <p>Grade Level: <?php echo htmlspecialchars($section['grade_level'] ?? 'N/A'); ?></p>
            <?php elseif ($grade_level): ?>
                <p>Grade Level: <?php echo htmlspecialchars($grade_level); ?></p>
            <?php endif; ?>
        </div>
        
        <table>
            <thead>
                <tr>
                    <th>No.</th>
                    <th>LRN</th>
                    <th>Student Name</th>
                    <th>Birth Date</th>
                    <th>Gender</th>
                    <th>Guardian</th>
                    <th>Status</th>
                </tr>
            </thead>
            <tbody>
                <?php
                $sql = "SELECT s.*, e.enrollment_status 
                        FROM students s 
                        JOIN enrollments e ON s.student_id = e.student_id 
                        WHERE s.is_active = 1 AND e.enrollment_status = 'Approved'";
                $params = [];
                
                if ($section_id) {
                    $sql .= " AND e.section_id = ?";
                    $params[] = $section_id;
                }
                if ($grade_level) {
                    $sql .= " AND s.grade_level = ?";
                    $params[] = $grade_level;
                }
                
                $sql .= " ORDER BY s.last_name, s.first_name";
                $students = getRecords($sql, $params);
                
                $counter = 1;
                foreach ($students as $student):
                ?>
                <tr>
                    <td><?php echo $counter++; ?></td>
                    <td><?php echo htmlspecialchars($student['lrn']); ?></td>
                    <td><?php echo htmlspecialchars($student['last_name'] . ', ' . $student['first_name']); ?></td>
                    <td><?php echo date('Y-m-d', strtotime($student['birth_date'])); ?></td>
                    <td><?php echo $student['gender']; ?></td>
                    <td><?php echo htmlspecialchars($student['guardian_name'] ?? ''); ?></td>
                    <td><?php echo $student['enrollment_status']; ?></td>
                </tr>
                <?php endforeach; ?>
            </tbody>
            <tfoot>
                <tr>
                    <td colspan="7"><strong>Total: <?php echo count($students); ?> students</strong></td>
                </tr>
            </tfoot>
        </table>
    </body>
    </html>
    <?php
}

// Function to generate SF5 - Report on Promotion and Learning Progress
function generateSF5($section_id) {
    ?>
    <!DOCTYPE html>
    <html>
    <head>
        <title>SF5 - Report on Promotion</title>
        <style>
            body { font-family: Arial, sans-serif; font-size: 12px; }
            .header { text-align: center; margin-bottom: 20px; }
            .header h2 { margin: 0; }
            table { width: 100%; border-collapse: collapse; margin-top: 10px; }
            table th, table td { border: 1px solid #000; padding: 5px; text-align: center; }
            table th { background: #f0f0f0; }
        </style>
    </head>
    <body>
        <div class="header">
            <h2>DEPARTMENT OF EDUCATION</h2>
            <h3>SCHOOL FORM 5 (SF5) - Report on Promotion and Learning Progress</h3>
            <p><strong>Imelda Integrated Secondary School</strong></p>
            <p>School Year: <?php echo date('Y') . '-' . (date('Y') + 1); ?></p>
            <?php if ($section_id): ?>
                <?php $section = getRecord("SELECT section_name, grade_level FROM sections WHERE section_id = ?", [$section_id]); ?>
                <p>Section: <?php echo htmlspecialchars($section['section_name'] ?? 'N/A'); ?></p>
                <p>Grade Level: <?php echo htmlspecialchars($section['grade_level'] ?? 'N/A'); ?></p>
            <?php endif; ?>
        </div>
        
        <table>
            <thead>
                <tr>
                    <th>No.</th>
                    <th>LRN</th>
                    <th>Student Name</th>
                    <th>Average</th>
                    <th>Status</th>
                </tr>
            </thead>
            <tbody>
                <?php
                $sql = "SELECT s.student_id, s.lrn, s.first_name, s.last_name,
                               AVG(g.final_grade) as average
                        FROM students s 
                        JOIN enrollments e ON s.student_id = e.student_id
                        JOIN grades g ON s.student_id = g.student_id
                        WHERE s.is_active = 1 AND e.enrollment_status = 'Approved'";
                $params = [];
                
                if ($section_id) {
                    $sql .= " AND e.section_id = ?";
                    $params[] = $section_id;
                }
                
                $sql .= " GROUP BY s.student_id ORDER BY s.last_name, s.first_name";
                $students = getRecords($sql, $params);
                
                $counter = 1;
                foreach ($students as $student):
                    $avg = round($student['average'] ?? 0, 2);
                    $status = $avg >= 75 ? 'Promoted' : 'Retained';
                ?>
                <tr>
                    <td><?php echo $counter++; ?></td>
                    <td><?php echo htmlspecialchars($student['lrn']); ?></td>
                    <td><?php echo htmlspecialchars($student['last_name'] . ', ' . $student['first_name']); ?></td>
                    <td><?php echo number_format($avg, 2); ?></td>
                    <td><?php echo $status; ?></td>
                </tr>
                <?php endforeach; ?>
            </tbody>
        </table>
    </body>
    </html>
    <?php
}

// Function to generate SF9 - Report Card
function generateSF9($student_id) {
    ?>
    <!DOCTYPE html>
    <html>
    <head>
        <title>SF9 - Report Card</title>
        <style>
            body { font-family: Arial, sans-serif; font-size: 12px; }
            .header { text-align: center; margin-bottom: 20px; }
            .header h2 { margin: 0; }
            table { width: 100%; border-collapse: collapse; margin-top: 10px; }
            table th, table td { border: 1px solid #000; padding: 5px; text-align: center; }
            table th { background: #f0f0f0; }
        </style>
    </head>
    <body>
        <?php
        $student = getRecord("SELECT * FROM students WHERE student_id = ? AND is_active = 1", [$student_id]);
        if (!$student) return;
        ?>
        <div class="header">
            <h2>DEPARTMENT OF EDUCATION</h2>
            <h3>SCHOOL FORM 9 (SF9) - Report Card</h3>
            <p><strong>Imelda Integrated Secondary School</strong></p>
            <p>School Year: <?php echo date('Y') . '-' . (date('Y') + 1); ?></p>
        </div>
        
        <div style="margin-bottom: 15px;">
            <p><strong>Student Name:</strong> <?php echo htmlspecialchars($student['last_name'] . ', ' . $student['first_name']); ?></p>
            <p><strong>LRN:</strong> <?php echo htmlspecialchars($student['lrn']); ?></p>
            <p><strong>Grade Level:</strong> <?php echo htmlspecialchars($student['grade_level']); ?></p>
        </div>
        
        <table>
            <thead>
                <tr>
                    <th>Subject</th>
                    <th>1st Quarter</th>
                    <th>2nd Quarter</th>
                    <th>3rd Quarter</th>
                    <th>4th Quarter</th>
                    <th>Final Average</th>
                </tr>
            </thead>
            <tbody>
                <?php
                $grades = getRecords("
                    SELECT sub.subject_name, g.term, g.final_grade 
                    FROM grades g 
                    JOIN subjects sub ON g.subject_code = sub.subject_code 
                    WHERE g.student_id = ? 
                    ORDER BY sub.subject_name",
                    [$student_id]
                );
                
                // Group by subject
                $subject_grades = [];
                foreach ($grades as $g) {
                    $subject_grades[$g['subject_name']][$g['term']] = $g['final_grade'];
                }
                
                $subjects = ['1st Quarter', '2nd Quarter', '3rd Quarter', '4th Quarter'];
                foreach ($subject_grades as $subject => $grades_by_term):
                    $averages = [];
                    foreach ($subjects as $term) {
                        $averages[] = $grades_by_term[$term] ?? '';
                    }
                    $final_avg = array_sum(array_filter($averages)) / count(array_filter($averages));
                ?>
                <tr>
                    <td><?php echo htmlspecialchars($subject); ?></td>
                    <?php foreach ($subjects as $term): ?>
                        <td><?php echo isset($grades_by_term[$term]) ? number_format($grades_by_term[$term], 2) : '-'; ?></td>
                    <?php endforeach; ?>
                    <td><?php echo $final_avg ? number_format($final_avg, 2) : '-'; ?></td>
                </tr>
                <?php endforeach; ?>
            </tbody>
        </table>
    </body>
    </html>
    <?php
}

// Function to generate Grade Summary
function generateGradeSummary($section_id) {
    ?>
    <!DOCTYPE html>
    <html>
    <head>
        <title>Grade Summary</title>
        <style>
            body { font-family: Arial, sans-serif; font-size: 12px; }
            .header { text-align: center; margin-bottom: 20px; }
            .header h2 { margin: 0; }
            table { width: 100%; border-collapse: collapse; margin-top: 10px; }
            table th, table td { border: 1px solid #000; padding: 5px; text-align: center; }
            table th { background: #f0f0f0; }
        </style>
    </head>
    <body>
        <div class="header">
            <h2>GRADE SUMMARY</h2>
            <p><strong>Imelda Integrated Secondary School</strong></p>
            <p>School Year: <?php echo date('Y') . '-' . (date('Y') + 1); ?></p>
            <?php if ($section_id): ?>
                <?php $section = getRecord("SELECT section_name, grade_level FROM sections WHERE section_id = ?", [$section_id]); ?>
                <p>Section: <?php echo htmlspecialchars($section['section_name'] ?? 'N/A'); ?></p>
            <?php endif; ?>
        </div>
        
        <table>
            <thead>
                <tr>
                    <th>No.</th>
                    <th>LRN</th>
                    <th>Student Name</th>
                    <th>Average</th>
                    <th>Passing</th>
                    <th>Remarks</th>
                </tr>
            </thead>
            <tbody>
                <?php
                $sql = "SELECT s.student_id, s.lrn, s.first_name, s.last_name,
                               AVG(g.final_grade) as average
                        FROM students s 
                        JOIN enrollments e ON s.student_id = e.student_id
                        JOIN grades g ON s.student_id = g.student_id
                        WHERE s.is_active = 1 AND e.enrollment_status = 'Approved'";
                $params = [];
                
                if ($section_id) {
                    $sql .= " AND e.section_id = ?";
                    $params[] = $section_id;
                }
                
                $sql .= " GROUP BY s.student_id ORDER BY s.last_name, s.first_name";
                $students = getRecords($sql, $params);
                
                $counter = 1;
                $passing_count = 0;
                foreach ($students as $student):
                    $avg = round($student['average'] ?? 0, 2);
                    $is_passing = $avg >= 75;
                    if ($is_passing) $passing_count++;
                    $remarks = $is_passing ? 'Passed' : 'Failed';
                ?>
                <tr>
                    <td><?php echo $counter++; ?></td>
                    <td><?php echo htmlspecialchars($student['lrn']); ?></td>
                    <td><?php echo htmlspecialchars($student['last_name'] . ', ' . $student['first_name']); ?></td>
                    <td><?php echo number_format($avg, 2); ?></td>
                    <td><?php echo $is_passing ? 'Yes' : 'No'; ?></td>
                    <td><?php echo $remarks; ?></td>
                </tr>
                <?php endforeach; ?>
            </tbody>
            <tfoot>
                <tr>
                    <td colspan="3"><strong>Total: <?php echo count($students); ?> students</strong></td>
                    <td colspan="3"><strong>Passing: <?php echo $passing_count; ?> (<?php echo count($students) > 0 ? round(($passing_count / count($students)) * 100, 2) : 0; ?>%)</strong></td>
                </tr>
            </tfoot>
        </table>
    </body>
    </html>
    <?php
}

// Function to generate Report Card
function generateReportCard($student_id) {
    generateSF9($student_id);
}

include '../../includes/header.php';
?>

<div class="row mt-4">
    <div class="col-12">
        <div class="d-flex justify-content-between align-items-center mb-4">
            <h2><i class="fas fa-file-alt text-primary me-2"></i>Reports</h2>
        </div>
    </div>
</div>

<!-- Report Generation Form -->
<div class="card shadow-sm rounded-3 mb-4">
    <div class="card-body">
        <h5 class="mb-3"><i class="fas fa-cog text-primary me-2"></i>Generate Report</h5>
        <form method="GET" action="" class="row g-3" target="_blank">
            <div class="col-md-3">
                <label class="form-label">Report Type <span class="text-danger">*</span></label>
                <select name="report_type" class="form-select" required>
                    <option value="">Select Report</option>
                    <option value="sf1">SF1 - School Register</option>
                    <option value="sf5">SF5 - Promotion Report</option>
                    <option value="sf9">SF9 - Report Card</option>
                    <option value="grade_summary">Grade Summary</option>
                    <option value="report_card">Report Card</option>
                </select>
            </div>
            <div class="col-md-3">
                <label class="form-label">Grade Level</label>
                <select name="grade_level" class="form-select">
                    <option value="">All Grade Levels</option>
                    <?php foreach ($grade_levels as $g): ?>
                        <option value="<?php echo $g; ?>"><?php echo $g; ?></option>
                    <?php endforeach; ?>
                </select>
            </div>
            <div class="col-md-3">
                <label class="form-label">Section</label>
                <select name="section_id" class="form-select">
                    <option value="">All Sections</option>
                    <?php foreach ($sections as $sec): ?>
                        <option value="<?php echo $sec['section_id']; ?>">
                            <?php echo htmlspecialchars($sec['section_name']); ?>
                        </option>
                    <?php endforeach; ?>
                </select>
            </div>
            <div class="col-md-3">
                <label class="form-label">Student (for SF9/Report Card)</label>
                <input type="number" name="student_id" class="form-control" placeholder="Enter Student ID">
            </div>
            <div class="col-12">
                <button type="submit" class="btn btn-primary">
                    <i class="fas fa-file-pdf me-2"></i>Generate Report
                </button>
            </div>
        </form>
    </div>
</div>

<!-- Quick Reports -->
<div class="row g-3">
    <div class="col-md-6">
        <div class="card shadow-sm rounded-3">
            <div class="card-header bg-white border-0 pt-3">
                <h5 class="mb-0"><i class="fas fa-file-alt text-primary me-2"></i>Quick Reports</h5>
            </div>
            <div class="card-body">
                <div class="list-group">
                    <a href="?report_type=sf1" class="list-group-item list-group-item-action d-flex justify-content-between align-items-center" target="_blank">
                        <span><i class="fas fa-users me-2"></i>SF1 - School Register</span>
                        <span class="badge bg-primary">All Students</span>
                    </a>
                    <a href="?report_type=sf5" class="list-group-item list-group-item-action d-flex justify-content-between align-items-center" target="_blank">
                        <span><i class="fas fa-chart-bar me-2"></i>SF5 - Promotion Report</span>
                        <span class="badge bg-primary">All Students</span>
                    </a>
                    <a href="?report_type=grade_summary" class="list-group-item list-group-item-action d-flex justify-content-between align-items-center" target="_blank">
                        <span><i class="fas fa-calculator me-2"></i>Grade Summary</span>
                        <span class="badge bg-primary">All Students</span>
                    </a>
                </div>
            </div>
        </div>
    </div>
    
    <div class="col-md-6">
        <div class="card shadow-sm rounded-3">
            <div class="card-header bg-white border-0 pt-3">
                <h5 class="mb-0"><i class="fas fa-download text-primary me-2"></i>Export Options</h5>
            </div>
            <div class="card-body">
                <div class="list-group">
                    <a href="#" class="list-group-item list-group-item-action d-flex justify-content-between align-items-center" onclick="exportTable()">
                        <span><i class="fas fa-file-excel me-2 text-success"></i>Export to Excel</span>
                        <span class="badge bg-success">CSV</span>
                    </a>
                    <a href="#" class="list-group-item list-group-item-action d-flex justify-content-between align-items-center" onclick="window.print()">
                        <span><i class="fas fa-print me-2 text-primary"></i>Print Report</span>
                        <span class="badge bg-primary">Print</span>
                    </a>
                </div>
            </div>
        </div>
    </div>
</div>

<!-- Display Generated Report -->
<?php if ($generated_report): ?>
<div class="card shadow-sm rounded-3 mt-4">
    <div class="card-header bg-white border-0 pt-3 d-flex justify-content-between align-items-center">
        <h5 class="mb-0"><i class="fas fa-eye text-primary me-2"></i>Generated Report</h5>
        <div>
            <button class="btn btn-sm btn-success" onclick="exportToPDF()">
                <i class="fas fa-file-pdf me-1"></i>PDF
            </button>
            <button class="btn btn-sm btn-primary" onclick="window.print()">
                <i class="fas fa-print me-1"></i>Print
            </button>
        </div>
    </div>
    <div class="card-body" id="report-content">
        <?php echo $generated_report; ?>
    </div>
</div>

<script>
function exportToPDF() {
    window.print();
}
</script>
<?php endif; ?>

<script>
function exportTable() {
    showToast('Export feature coming soon!', 'info');
}
</script>

<?php include '../../includes/footer.php'; ?>