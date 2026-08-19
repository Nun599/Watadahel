<!DOCTYPE html>
<html lang="en">

<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title><?php echo $page_title ?? 'EGRADEPRO'; ?></title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css" rel="stylesheet">
    <link href="<?php echo BASE_URL; ?>assets/css/style.css" rel="stylesheet">
    <style>
        @media (max-width: 768px) {
            .sidebar {
                position: fixed !important;
                top: 0;
                left: -300px;
                width: 280px;
                height: 100vh;
                z-index: 1050;
                transition: left 0.3s ease;
                overflow-y: auto;
                padding-top: 20px;
                box-shadow: 2px 0 20px rgba(0, 0, 0, 0.3);
            }

            .sidebar.show {
                left: 0;
            }

            .sidebar .logo {
                padding: 15px 20px !important;
                font-size: 20px !important;
            }

            .sidebar .nav-link {
                padding: 12px 20px !important;
                font-size: 14px !important;
                border-radius: 0 !important;
                margin: 0 !important;
                border-bottom: 1px solid rgba(255, 255, 255, 0.05);
            }

            .mobile-menu-btn {
                display: inline-block !important;
            }

            .main-content {
                padding: 15px !important;
                margin-left: 0 !important;
            }

            .topbar {
                flex-wrap: wrap;
                gap: 10px;
                padding: 10px 15px !important;
            }

            .topbar h4 {
                font-size: 16px !important;
            }

            .topbar .badge {
                font-size: 11px !important;
                padding: 4px 10px !important;
            }

            .btn-logout {
                padding: 5px 12px !important;
                font-size: 12px !important;
            }

            .stats-card {
                margin-bottom: 10px;
            }

            .table-responsive {
                overflow-x: auto;
                -webkit-overflow-scrolling: touch;
            }

            .table {
                min-width: 600px;
                font-size: 13px;
            }

            .table td,
            .table th {
                padding: 8px 10px !important;
                white-space: nowrap;
            }

            .btn-group-sm .btn {
                padding: 4px 8px;
                font-size: 12px;
            }

            .card-body {
                padding: 15px !important;
            }
        }

        @media (max-width: 576px) {
            .sidebar {
                width: 260px;
                left: -280px;
            }

            .main-content {
                padding: 10px !important;
            }

            .topbar {
                padding: 8px 12px !important;
            }

            .topbar h4 {
                font-size: 14px !important;
            }

            .mobile-menu-btn {
                padding: 5px 12px;
                font-size: 16px;
            }

            .stats-card {
                padding: 12px !important;
            }

            .stats-card h2 {
                font-size: 18px !important;
            }

            .table {
                font-size: 12px;
                min-width: 500px;
            }

            .btn-group-sm .btn {
                padding: 3px 6px !important;
                font-size: 10px !important;
            }
        }

        @media (min-width: 769px) {
            .mobile-menu-btn {
                display: none !important;
            }

            .sidebar-overlay {
                display: none !important;
            }

            .sidebar {
                display: block !important;
                position: relative !important;
                left: 0 !important;
            }
        }
    </style>
</head>

<body>
    <div class="container-fluid">
        <div class="row">
            <!-- SIDEBAR -->
            <div class="col-md-2 sidebar" id="mainSidebar">
                <div class="logo">
                    <span>EGRADEPRO<br><small
                            style="font-size:10px;font-weight:500;letter-spacing:0.08em;color:rgba(255,255,255,0.5);">GRADING
                            &amp; ENROLLMENT</small></span>
                </div>
                <nav class="nav flex-column">

                    <!-- ✅ DASHBOARD -->
                    <?php if (hasRole('Administrator')): ?>
                        <a href="<?php echo BASE_URL; ?>index.php"
                            class="nav-link <?php echo $current_page == 'dashboard' ? 'active' : ''; ?>">
                            <i class="fas fa-home"></i> Dashboard
                        </a>
                    <?php elseif (hasRole('Teacher')): ?>
                        <a href="<?php echo BASE_URL; ?>index.php"
                            class="nav-link <?php echo $current_page == 'dashboard' ? 'active' : ''; ?>">
                            <i class="fas fa-home"></i> Dashboard
                        </a>
                    <?php else: ?>
                        <a href="<?php echo BASE_URL; ?>index.php"
                            class="nav-link <?php echo $current_page == 'dashboard' ? 'active' : ''; ?>">
                            <i class="fas fa-home"></i> Dashboard
                        </a>
                    <?php endif; ?>

                    <!-- MANAGEMENT -->
                    <?php if (hasAnyRole(['Administrator', 'Registrar'])): ?>
                        <div class="nav-item">
                            <span class="nav-link text-uppercase small fw-bold text-white-50"
                                style="font-size: 11px; padding: 10px 15px 5px; border-bottom: none;">
                                <i class="fas fa-chevron-right"></i> MANAGEMENT
                            </span>
                        </div>
                        <a href="<?php echo BASE_URL; ?>modules/teachers/index.php"
                            class="nav-link <?php echo $current_page == 'teachers' ? 'active' : ''; ?>">
                            <i class="fas fa-chalkboard-teacher"></i> Teachers
                        </a>
                        <a href="<?php echo BASE_URL; ?>modules/students/index.php"
                            class="nav-link <?php echo $current_page == 'students' ? 'active' : ''; ?>">
                            <i class="fas fa-user-graduate"></i> Students
                        </a>
                        <a href="<?php echo BASE_URL; ?>modules/subjects/index.php"
                            class="nav-link <?php echo $current_page == 'subjects' ? 'active' : ''; ?>">
                            <i class="fas fa-book"></i> Subjects
                        </a>
                        <a href="<?php echo BASE_URL; ?>modules/enrollment/index.php"
                            class="nav-link <?php echo $current_page == 'enrollment' ? 'active' : ''; ?>">
                            <i class="fas fa-user-plus"></i> Enrollment
                        </a>

                    <?php endif; ?>

                    <!-- ACADEMICS -->
                    <?php if (hasAnyRole(['Administrator', 'Teacher'])): ?>
                        <div class="nav-item">
                            <span class="nav-link text-uppercase small fw-bold text-white-50"
                                style="font-size: 11px; padding: 10px 15px 5px; border-bottom: none;">
                                <i class="fas fa-chevron-right"></i> ACADEMICS
                            </span>
                        </div>
                        <a href="<?php echo BASE_URL; ?>modules/grading/index.php"
                            class="nav-link <?php echo $current_page == 'grading' ? 'active' : ''; ?>">
                            <i class="fas fa-calculator"></i> Grading
                        </a>
                        <a href="<?php echo BASE_URL; ?>modules/reports/index.php"
                            class="nav-link <?php echo $current_page == 'reports' ? 'active' : ''; ?>">
                            <i class="fas fa-file-alt"></i> Reports
                        </a>
                        <a href="<?php echo BASE_URL; ?>modules/ai/index.php"
                            class="nav-link <?php echo $current_page == 'ai' ? 'active' : ''; ?>">
                            <i class="fas fa-robot"></i> AI Analytics
                        </a>
                    <?php endif; ?>

                    <?php if (hasAnyRole(['Administrator', 'Registrar', 'Teacher'])): ?>
                        <a href="<?php echo BASE_URL; ?>modules/analytics/index.php"
                            class="nav-link <?php echo $current_page == 'analytics' ? 'active' : ''; ?>">
                            <i class="fas fa-chart-line"></i> Analytics
                        </a>
                    <?php endif; ?>

                    <!-- SYSTEM -->
                    <?php if (hasRole('Administrator')): ?>
                        <div class="nav-item">
                            <span class="nav-link text-uppercase small fw-bold text-white-50"
                                style="font-size: 11px; padding: 10px 15px 5px; border-bottom: none;">
                                <i class="fas fa-chevron-right"></i> SYSTEM
                            </span>
                        </div>
                        <a href="<?php echo BASE_URL; ?>modules/users/index.php"
                            class="nav-link <?php echo $current_page == 'users' ? 'active' : ''; ?>">
                            <i class="fas fa-users-cog"></i> Users
                        </a>
                        <a href="<?php echo BASE_URL; ?>modules/settings/index.php"
                            class="nav-link <?php echo $current_page == 'settings' ? 'active' : ''; ?>">
                            <i class="fas fa-cog"></i> Settings
                        </a>
                        <!-- ✅ AUDIT TRAIL -->
                        <a href="<?php echo BASE_URL; ?>modules/logs/index.php"
                            class="nav-link <?php echo $current_page == 'logs' ? 'active' : ''; ?>">
                            <i class="fas fa-history"></i> Audit Trail
                        </a>
                    <?php endif; ?>

                    <hr style="border-color: rgba(255,255,255,0.1);">
                    <a href="<?php echo BASE_URL; ?>profile.php"
                        class="nav-link <?php echo $current_page == 'profile' ? 'active' : ''; ?>">
                        <i class="fas fa-user"></i> My Profile
                    </a>
                    <a href="<?php echo BASE_URL; ?>logout.php" class="nav-link text-danger">
                        <i class="fas fa-sign-out-alt"></i> Logout
                    </a>
                </nav>
            </div>
            <!-- MAIN CONTENT -->
            <div class="col-md-10 main-content">

                <!-- Mobile Header -->
                <div class="mobile-topbar">
                    <button type="button" class="mobile-menu-btn" onclick="toggleSidebar()"
                        aria-label="Open navigation">
                        <i class="fas fa-bars"></i>
                    </button>

                    <div class="mobile-brand">
                    </div>
                </div>