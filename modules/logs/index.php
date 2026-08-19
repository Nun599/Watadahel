<?php
// Set current page for sidebar
$current_page = 'logs';
$page_title = 'Audit Trail';

// Enable error reporting for debugging
error_reporting(E_ALL);
ini_set('display_errors', 1);

require_once '../../config/database.php';
require_once '../../includes/auth.php';

// Check if user is logged in and has admin access
if (!isLoggedIn() || !hasRole('Administrator')) {
    header('Location: ../../index.php');
    exit;
}

// Pagination settings
$page = isset($_GET['page']) ? (int)$_GET['page'] : 1;
$limit = 20;
$offset = ($page - 1) * $limit;

// Filter settings
$filter_user = isset($_GET['user']) ? $_GET['user'] : '';
$filter_module = isset($_GET['module']) ? $_GET['module'] : '';
$filter_date = isset($_GET['date']) ? $_GET['date'] : '';

// Build WHERE clause
$where = [];
$params = [];

if (!empty($filter_user)) {
    $where[] = "user_id = ?";
    $params[] = $filter_user;
}

if (!empty($filter_module)) {
    $where[] = "module = ?";
    $params[] = $filter_module;
}

if (!empty($filter_date)) {
    $where[] = "DATE(created_at) = ?";
    $params[] = $filter_date;
}

$where_clause = !empty($where) ? "WHERE " . implode(" AND ", $where) : "";

// Get total count for pagination
$count_query = "SELECT COUNT(*) as total FROM activity_logs $where_clause";
$count_stmt = $db->prepare($count_query);
$count_stmt->execute($params);
$total_records = $count_stmt->fetch(PDO::FETCH_ASSOC)['total'];
$total_pages = ceil($total_records / $limit);

// Get logs with user details
$query = "SELECT 
            al.log_id,
            al.user_id,
            al.action,
            al.module,
            al.description as details,
            al.ip_address,
            al.user_agent,
            al.created_at as timestamp,
            u.username,
            CONCAT(u.first_name, ' ', u.last_name) as full_name,
            r.role_name as role
          FROM activity_logs al
          LEFT JOIN users u ON al.user_id = u.user_id
          LEFT JOIN roles r ON u.role_id = r.role_id
          $where_clause
          ORDER BY al.created_at DESC
          LIMIT $limit OFFSET $offset";

$stmt = $db->prepare($query);
$stmt->execute($params);
$logs = $stmt->fetchAll(PDO::FETCH_ASSOC);

// Get unique users and modules for filter dropdowns
$users_query = "SELECT user_id as id, username, CONCAT(first_name, ' ', last_name) as full_name FROM users ORDER BY first_name";
$users = $db->query($users_query)->fetchAll(PDO::FETCH_ASSOC);

$modules_query = "SELECT DISTINCT module FROM activity_logs ORDER BY module";
$modules = $db->query($modules_query)->fetchAll(PDO::FETCH_COLUMN);

// Stats tiles
$stats_total = (int)$db->query("SELECT COUNT(*) FROM activity_logs")->fetchColumn();
$stats_today = (int)$db->query("SELECT COUNT(*) FROM activity_logs WHERE DATE(created_at) = CURDATE()")->fetchColumn();
$stats_7days = (int)$db->query("SELECT COUNT(*) FROM activity_logs WHERE created_at >= DATE_SUB(NOW(), INTERVAL 7 DAY)")->fetchColumn();
$stats_active_users = (int)$db->query("SELECT COUNT(DISTINCT user_id) FROM activity_logs WHERE created_at >= DATE_SUB(NOW(), INTERVAL 7 DAY)")->fetchColumn();

// Include header
include '../../includes/header.php';
?>

<div class="container-fluid">
    <div class="row">
        <div class="col-md-12">

            <!-- Stats Tiles -->
            <div class="row mb-4">
                <div class="col-md-3">
                    <div class="card stats-card">
                        <div class="card-body">
                            <h6 class="text-muted mb-1">Total Logs</h6>
                            <h2><?= number_format($stats_total) ?></h2>
                        </div>
                    </div>
                </div>
                <div class="col-md-3">
                    <div class="card stats-card">
                        <div class="card-body">
                            <h6 class="text-muted mb-1">Today</h6>
                            <h2><?= number_format($stats_today) ?></h2>
                        </div>
                    </div>
                </div>
                <div class="col-md-3">
                    <div class="card stats-card">
                        <div class="card-body">
                            <h6 class="text-muted mb-1">Last 7 Days</h6>
                            <h2><?= number_format($stats_7days) ?></h2>
                        </div>
                    </div>
                </div>
                <div class="col-md-3">
                    <div class="card stats-card">
                        <div class="card-body">
                            <h6 class="text-muted mb-1">Active Users (7d)</h6>
                            <h2><?= number_format($stats_active_users) ?></h2>
                        </div>
                    </div>
                </div>
            </div>

            <div class="card">
                <div class="card-header d-flex justify-content-between align-items-center">
                    <h3 class="mb-0"><i class="fas fa-history"></i> Audit Trail</h3>
                    <a href="export.php?user=<?= urlencode($filter_user) ?>&module=<?= urlencode($filter_module) ?>&date=<?= urlencode($filter_date) ?>"
                       class="btn btn-success btn-sm">
                        <i class="fas fa-file-csv"></i> Export CSV
                    </a>
                </div>
                <div class="card-body">
                    
                    <!-- Filter Form -->
                    <form method="GET" class="mb-4">
                        <div class="row">
                            <div class="col-md-3">
                                <label>User</label>
                                <select name="user" class="form-control">
                                    <option value="">All Users</option>
                                    <?php foreach ($users as $user): ?>
                                        <option value="<?= $user['id'] ?>" <?= $filter_user == $user['id'] ? 'selected' : '' ?>>
                                            <?= htmlspecialchars($user['full_name']) ?> (<?= htmlspecialchars($user['username']) ?>)
                                        </option>
                                    <?php endforeach; ?>
                                </select>
                            </div>
                            <div class="col-md-3">
                                <label>Module</label>
                                <select name="module" class="form-control">
                                    <option value="">All Modules</option>
                                    <?php foreach ($modules as $module): ?>
                                        <option value="<?= htmlspecialchars($module) ?>" <?= $filter_module == $module ? 'selected' : '' ?>>
                                            <?= htmlspecialchars(ucfirst($module)) ?>
                                        </option>
                                    <?php endforeach; ?>
                                </select>
                            </div>
                            <div class="col-md-3">
                                <label>Date</label>
                                <input type="date" name="date" class="form-control" value="<?= htmlspecialchars($filter_date) ?>">
                            </div>
                            <div class="col-md-3">
                                <label>&nbsp;</label>
                                <div>
                                    <button type="submit" class="btn btn-primary">
                                        <i class="fas fa-filter"></i> Filter
                                    </button>
                                    <a href="index.php" class="btn btn-secondary">
                                        <i class="fas fa-undo"></i> Reset
                                    </a>
                                </div>
                            </div>
                        </div>
                    </form>

                    <!-- Logs Table -->
                    <?php if (count($logs) > 0): ?>
                        <div class="table-responsive">
                            <table class="table table-striped table-hover">
                                <thead>
                                    <tr>
                                        <th>#</th>
                                        <th>Timestamp</th>
                                        <th>User</th>
                                        <th>Module</th>
                                        <th>Action</th>
                                        <th>Details</th>
                                        <th>IP Address</th>
                                    </tr>
                                </thead>
                                <tbody>
                                    <?php foreach ($logs as $index => $log): ?>
                                        <tr>
                                            <td><?= $offset + $index + 1 ?></td>
                                            <td><?= date('Y-m-d H:i:s', strtotime($log['timestamp'])) ?></td>
                                            <td>
                                                <strong><?= htmlspecialchars($log['full_name'] ?? 'Unknown') ?></strong>
                                                <br>
                                                <small class="text-muted">(<?= htmlspecialchars($log['username'] ?? 'N/A') ?>)</small>
                                                <br>
                                                <span class="badge badge-info"><?= htmlspecialchars($log['role'] ?? 'N/A') ?></span>
                                            </td>
                                            <td>
                                                <span class="badge badge-secondary"><?= htmlspecialchars(ucfirst($log['module'])) ?></span>
                                            </td>
                                            <td><?= htmlspecialchars($log['action']) ?></td>
                                            <td>
                                                <?php 
                                                $details = json_decode($log['details'], true);
                                                if ($details && is_array($details)) {
                                                    echo '<ul class="mb-0" style="padding-left: 15px;">';
                                                    foreach ($details as $key => $value) {
                                                        if (is_scalar($value)) {
                                                            echo '<li><strong>' . htmlspecialchars($key) . ':</strong> ' . htmlspecialchars($value) . '</li>';
                                                        }
                                                    }
                                                    echo '</ul>';
                                                } else {
                                                    echo htmlspecialchars($log['details'] ?? '');
                                                }
                                                ?>
                                            </td>
                                            <td><?= htmlspecialchars($log['ip_address']) ?></td>
                                        </tr>
                                    <?php endforeach; ?>
                                </tbody>
                            </table>
                        </div>

                        <!-- Pagination -->
                        <?php if ($total_pages > 1): ?>
                            <nav>
                                <ul class="pagination justify-content-center">
                                    <?php if ($page > 1): ?>
                                        <li class="page-item">
                                            <a class="page-link" href="?page=<?= $page-1 ?>&user=<?= urlencode($filter_user) ?>&module=<?= urlencode($filter_module) ?>&date=<?= urlencode($filter_date) ?>">
                                                Previous
                                            </a>
                                        </li>
                                    <?php endif; ?>
                                    
                                    <?php for ($i = 1; $i <= $total_pages; $i++): ?>
                                        <li class="page-item <?= $i == $page ? 'active' : '' ?>">
                                            <a class="page-link" href="?page=<?= $i ?>&user=<?= urlencode($filter_user) ?>&module=<?= urlencode($filter_module) ?>&date=<?= urlencode($filter_date) ?>">
                                                <?= $i ?>
                                            </a>
                                        </li>
                                    <?php endfor; ?>
                                    
                                    <?php if ($page < $total_pages): ?>
                                        <li class="page-item">
                                            <a class="page-link" href="?page=<?= $page+1 ?>&user=<?= urlencode($filter_user) ?>&module=<?= urlencode($filter_module) ?>&date=<?= urlencode($filter_date) ?>">
                                                Next
                                            </a>
                                        </li>
                                    <?php endif; ?>
                                </ul>
                            </nav>
                        <?php endif; ?>

                        <div class="text-muted">
                            Showing <?= count($logs) ?> of <?= $total_records ?> records
                        </div>
                    <?php else: ?>
                        <div class="alert alert-info">
                            <i class="fas fa-info-circle"></i> No logs found.
                        </div>
                    <?php endif; ?>
                </div>
            </div>
        </div>
    </div>
</div>

<?php include '../../includes/footer.php'; ?>
