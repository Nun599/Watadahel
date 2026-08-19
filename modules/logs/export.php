<?php
// modules/logs/export.php
// CSV export of activity logs, respecting the same filters as index.php

require_once '../../config/database.php';
require_once '../../includes/auth.php';

// Check if user is logged in and has admin access
if (!isLoggedIn() || !hasRole('Administrator')) {
    header('Location: ../../index.php');
    exit;
}

// Filter settings (same as index.php)
$filter_user = isset($_GET['user']) ? $_GET['user'] : '';
$filter_module = isset($_GET['module']) ? $_GET['module'] : '';
$filter_date = isset($_GET['date']) ? $_GET['date'] : '';

// Build WHERE clause
$where = [];
$params = [];

if (!empty($filter_user)) {
    $where[] = "al.user_id = ?";
    $params[] = $filter_user;
}

if (!empty($filter_module)) {
    $where[] = "al.module = ?";
    $params[] = $filter_module;
}

if (!empty($filter_date)) {
    $where[] = "DATE(al.created_at) = ?";
    $params[] = $filter_date;
}

$where_clause = !empty($where) ? "WHERE " . implode(" AND ", $where) : "";

// Get all matching logs (no pagination for export)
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
          ORDER BY al.created_at DESC";

$stmt = $db->prepare($query);
$stmt->execute($params);
$logs = $stmt->fetchAll(PDO::FETCH_ASSOC);

// Prepare CSV headers
$filename = 'audit_trail_' . date('Y-m-d_His') . '.csv';
header('Content-Type: text/csv; charset=utf-8');
header('Content-Disposition: attachment; filename="' . $filename . '"');
header('Pragma: no-cache');
header('Expires: 0');

$output = fopen('php://output', 'w');

// UTF-8 BOM so Excel reads special characters (e.g. ñ) correctly
fwrite($output, "\xEF\xBB\xBF");

// Column headers
fputcsv($output, ['#', 'Timestamp', 'Full Name', 'Username', 'Role', 'Module', 'Action', 'Details', 'IP Address']);

// Data rows
foreach ($logs as $index => $log) {
    $details = $log['details'];
    $decoded = json_decode($details, true);
    if ($decoded && is_array($decoded)) {
        $parts = [];
        foreach ($decoded as $key => $value) {
            if (is_scalar($value)) {
                $parts[] = "$key: $value";
            }
        }
        $details = implode('; ', $parts);
    }

    fputcsv($output, [
        $index + 1,
        date('Y-m-d H:i:s', strtotime($log['timestamp'])),
        $log['full_name'] ?? 'Unknown',
        $log['username'] ?? 'N/A',
        $log['role'] ?? 'N/A',
        ucfirst($log['module'] ?? ''),
        $log['action'] ?? '',
        $details,
        $log['ip_address'] ?? ''
    ]);
}

fclose($output);

// Log the export action itself
if (function_exists('logActivity')) {
    logActivity($_SESSION['user_id'], 'logs', 'Export CSV', 'Exported ' . count($logs) . ' audit trail records');
}

exit;
