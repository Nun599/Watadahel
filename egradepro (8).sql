-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Aug 19, 2026 at 01:58 PM
-- Server version: 10.4.32-MariaDB
-- PHP Version: 8.0.30

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `egradepro`
--

-- --------------------------------------------------------

--
-- Table structure for table `activity_logs`
--

CREATE TABLE `activity_logs` (
  `log_id` int(11) NOT NULL,
  `user_id` int(11) DEFAULT NULL,
  `action` varchar(100) NOT NULL,
  `module` varchar(50) NOT NULL,
  `description` text DEFAULT NULL,
  `ip_address` varchar(45) DEFAULT NULL,
  `user_agent` text DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `activity_logs`
--

INSERT INTO `activity_logs` (`log_id`, `user_id`, `action`, `module`, `description`, `ip_address`, `user_agent`, `created_at`) VALUES
(1, 9, 'auth', 'Login', 'User logged in', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/151.0.0.0 Safari/537.36 Edg/151.0.0.0', '2026-08-18 10:25:49'),
(2, 9, 'teachers', 'Assigned subject to teacher', 'Assigned ENG7 to Jay Nunez', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/151.0.0.0 Safari/537.36 Edg/151.0.0.0', '2026-08-18 10:26:12'),
(3, 9, 'teachers', 'Assigned subject to teacher', 'Assigned FIL7 to Jay Nunez', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/151.0.0.0 Safari/537.36 Edg/151.0.0.0', '2026-08-18 10:26:15'),
(4, 9, 'teachers', 'Assigned subject to teacher', 'Assigned AP9 to Jay Nunez', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/151.0.0.0 Safari/537.36 Edg/151.0.0.0', '2026-08-18 10:26:22'),
(5, 9, 'teachers', 'Assigned subject to teacher', 'Assigned ESP9 to Jay Nunez', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/151.0.0.0 Safari/537.36 Edg/151.0.0.0', '2026-08-18 10:26:25'),
(6, 20, 'auth', 'Login', 'User logged in', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/151.0.0.0 Safari/537.36 Edg/151.0.0.0', '2026-08-18 10:26:40'),
(7, 20, 'grading', 'Saved grades', 'Saved grades for subject: ENG7, section: 45, term: 1st Quarter', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/151.0.0.0 Safari/537.36 Edg/151.0.0.0', '2026-08-18 10:37:52'),
(8, 20, 'grading', 'Saved grades', 'Saved grades for subject: ENG7, section: 45, term: 1st Quarter', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/151.0.0.0 Safari/537.36 Edg/151.0.0.0', '2026-08-18 10:38:12'),
(9, 9, 'auth', 'Login', 'User logged in', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/151.0.0.0 Safari/537.36 Edg/151.0.0.0', '2026-08-18 10:38:26'),
(10, NULL, 'student', 'Student Portal Login', 'Student 110100100005 logged in', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/151.0.0.0 Safari/537.36 Edg/151.0.0.0', '2026-08-18 10:39:13'),
(11, 9, 'auth', 'Login', 'User logged in', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/151.0.0.0 Safari/537.36 Edg/151.0.0.0', '2026-08-18 10:39:43'),
(12, 20, 'auth', 'Login', 'User logged in', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/151.0.0.0 Safari/537.36 Edg/151.0.0.0', '2026-08-18 10:39:49'),
(13, NULL, 'student', 'Student Portal Login', 'Student 110100100005 logged in', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/151.0.0.0 Safari/537.36 Edg/151.0.0.0', '2026-08-18 10:42:26'),
(14, 9, 'auth', 'Login', 'User logged in', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/151.0.0.0 Safari/537.36 Edg/151.0.0.0', '2026-08-19 06:51:35'),
(15, NULL, 'student', 'Student Portal Login', 'Student 110100100005 logged in', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/151.0.0.0 Safari/537.36 Edg/151.0.0.0', '2026-08-19 06:51:51'),
(16, 20, 'auth', 'Login', 'User logged in', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/151.0.0.0 Safari/537.36 Edg/151.0.0.0', '2026-08-19 06:52:26'),
(17, 9, 'auth', 'Login', 'User logged in', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/151.0.0.0 Safari/537.36 Edg/151.0.0.0', '2026-08-19 06:53:21'),
(18, 20, 'auth', 'Login', 'User logged in', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/151.0.0.0 Safari/537.36 Edg/151.0.0.0', '2026-08-19 06:54:18'),
(19, 9, 'auth', 'Login', 'User logged in', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/151.0.0.0 Safari/537.36 Edg/151.0.0.0', '2026-08-19 06:55:46'),
(20, 9, 'teachers', 'Assigned subject to teacher', 'Assigned MAPEH7 to Jay Nunez', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/151.0.0.0 Safari/537.36 Edg/151.0.0.0', '2026-08-19 06:58:56'),
(21, 20, 'auth', 'Login', 'User logged in', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/151.0.0.0 Safari/537.36 Edg/151.0.0.0', '2026-08-19 07:22:53'),
(22, 9, 'auth', 'Login', 'User logged in', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/151.0.0.0 Safari/537.36 Edg/151.0.0.0', '2026-08-19 07:45:16'),
(23, 9, 'teachers', 'Assigned subject to teacher', 'Assigned MATH7 to Jay Nunez', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/151.0.0.0 Safari/537.36 Edg/151.0.0.0', '2026-08-19 07:47:27'),
(24, 9, 'teachers', 'Assigned subject to teacher', 'Assigned SCI7 to Jay Nunez', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/151.0.0.0 Safari/537.36 Edg/151.0.0.0', '2026-08-19 07:47:35'),
(25, 20, 'auth', 'Login', 'User logged in', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/151.0.0.0 Safari/537.36 Edg/151.0.0.0', '2026-08-19 07:48:33'),
(26, 9, 'auth', 'Login', 'User logged in', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/151.0.0.0 Safari/537.36 Edg/151.0.0.0', '2026-08-19 07:49:30'),
(27, 20, 'auth', 'Login', 'User logged in', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/151.0.0.0 Safari/537.36 Edg/151.0.0.0', '2026-08-19 07:53:39'),
(28, 9, 'auth', 'Login', 'User logged in', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/151.0.0.0 Safari/537.36 Edg/151.0.0.0', '2026-08-19 07:56:45'),
(29, 9, 'settings', 'Updated settings', 'Updated general settings', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/151.0.0.0 Safari/537.36 Edg/151.0.0.0', '2026-08-19 08:00:34'),
(30, 9, 'settings', 'Updated settings', 'Updated general settings', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/151.0.0.0 Safari/537.36 Edg/151.0.0.0', '2026-08-19 08:01:20'),
(31, 9, 'Added section', 'settings', 'Added C (Grade 8)', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/151.0.0.0 Safari/537.36 Edg/151.0.0.0', '2026-08-19 08:22:04'),
(32, 9, 'Added section', 'settings', 'Added 8-C (Grade 8)', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/151.0.0.0 Safari/537.36 Edg/151.0.0.0', '2026-08-19 08:22:33'),
(33, 9, 'enrollment', 'Created enrollment', 'Enrolled student ID: 20 for school year: 2', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/151.0.0.0 Safari/537.36 Edg/151.0.0.0', '2026-08-19 08:23:27'),
(34, 9, 'enrollment', 'Email failed', 'Failed to send email to: jaynunez017@gmail.com - Email could not be sent. Mailer Error: SMTP Error: Could not authenticate.', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/151.0.0.0 Safari/537.36 Edg/151.0.0.0', '2026-08-19 08:23:44'),
(35, 9, 'enrollment', 'Approved enrollment', 'Approved enrollment ID: 18 for student: Dela Cruz, Mark', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/151.0.0.0 Safari/537.36 Edg/151.0.0.0', '2026-08-19 08:23:44'),
(36, 9, 'teachers', 'Assigned subject to teacher', 'Assigned AP8 to Jay Nunez', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/151.0.0.0 Safari/537.36 Edg/151.0.0.0', '2026-08-19 08:24:25'),
(37, NULL, 'auth', 'Failed Login', 'Failed login attempt for: teacherjay', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/151.0.0.0 Safari/537.36 Edg/151.0.0.0', '2026-08-19 08:24:45'),
(38, 20, 'auth', 'Login', 'User logged in', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/151.0.0.0 Safari/537.36 Edg/151.0.0.0', '2026-08-19 08:24:53'),
(39, 9, 'auth', 'Login', 'User logged in', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/151.0.0.0 Safari/537.36 Edg/151.0.0.0', '2026-08-19 08:25:48'),
(40, 9, 'teachers', 'Assigned section adviser', 'Set Jay Nunez as adviser of 7-C', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/151.0.0.0 Safari/537.36 Edg/151.0.0.0', '2026-08-19 09:18:44'),
(41, 9, 'teachers', 'Assigned section adviser', 'Set Jay Nunez as adviser of 7-B', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/151.0.0.0 Safari/537.36 Edg/151.0.0.0', '2026-08-19 09:19:21'),
(42, 9, 'teachers', 'Assigned section adviser', 'Set Yisoo Evangelista as adviser of 7-A', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/151.0.0.0 Safari/537.36 Edg/151.0.0.0', '2026-08-19 09:32:38'),
(43, 20, 'auth', 'Login', 'User logged in', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/151.0.0.0 Safari/537.36 Edg/151.0.0.0', '2026-08-19 09:33:15'),
(44, 9, 'auth', 'Login', 'User logged in', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/151.0.0.0 Safari/537.36 Edg/151.0.0.0', '2026-08-19 09:33:41'),
(45, 20, 'auth', 'Login', 'User logged in', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/151.0.0.0 Safari/537.36 Edg/151.0.0.0', '2026-08-19 09:34:57'),
(46, 9, 'auth', 'Login', 'User logged in', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/151.0.0.0 Safari/537.36 Edg/151.0.0.0', '2026-08-19 09:36:09'),
(47, 20, 'auth', 'Login', 'User logged in', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/151.0.0.0 Safari/537.36 Edg/151.0.0.0', '2026-08-19 09:54:55'),
(48, 9, 'auth', 'Login', 'User logged in', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/151.0.0.0 Safari/537.36 Edg/151.0.0.0', '2026-08-19 10:04:38'),
(49, 9, 'enrollment', 'Created enrollment', 'Enrolled student ID: 21 for school year: 2', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/151.0.0.0 Safari/537.36 Edg/151.0.0.0', '2026-08-19 10:06:04'),
(50, 9, 'enrollment', 'Email failed', 'Failed to send email to: jaynunez017@gmail.com - Email could not be sent. Mailer Error: SMTP Error: Could not authenticate.', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/151.0.0.0 Safari/537.36 Edg/151.0.0.0', '2026-08-19 10:06:25'),
(51, 9, 'enrollment', 'Approved enrollment', 'Approved enrollment ID: 19 for student: Dela Cruz, fra', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/151.0.0.0 Safari/537.36 Edg/151.0.0.0', '2026-08-19 10:06:25'),
(52, NULL, 'student', 'Student Portal Login', 'Student 110100100005 logged in', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/151.0.0.0 Safari/537.36 Edg/151.0.0.0', '2026-08-19 10:56:08'),
(53, NULL, 'student', 'Student Portal Login', 'Student 110100100005 logged in', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/151.0.0.0 Safari/537.36 Edg/151.0.0.0', '2026-08-19 11:39:17'),
(54, 9, 'auth', 'Login', 'User logged in', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/151.0.0.0 Safari/537.36 Edg/151.0.0.0', '2026-08-19 11:39:32'),
(55, NULL, 'student', 'Student Portal Login', 'Student 110100100052 logged in', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/151.0.0.0 Safari/537.36 Edg/151.0.0.0', '2026-08-19 11:57:23');

-- --------------------------------------------------------

--
-- Table structure for table `ai_analysis`
--

CREATE TABLE `ai_analysis` (
  `analysis_id` int(11) NOT NULL,
  `student_id` int(11) NOT NULL,
  `school_year_id` int(11) NOT NULL,
  `term` varchar(20) NOT NULL,
  `performance_score` decimal(5,2) DEFAULT 0.00,
  `risk_level` enum('Low','Medium','High') DEFAULT 'Low',
  `analysis_data` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`analysis_data`)),
  `recommendations` text DEFAULT NULL,
  `generated_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `ai_analysis`
--

INSERT INTO `ai_analysis` (`analysis_id`, `student_id`, `school_year_id`, `term`, `performance_score`, `risk_level`, `analysis_data`, `recommendations`, `generated_at`) VALUES
(1, 18, 2, 'Overall', 82.00, 'Low', '{\"average\":82,\"min_grade\":\"82.00\",\"max_grade\":\"82.00\",\"subject_count\":1}', 'Student is performing at expected level.', '2026-08-19 11:39:41'),
(2, 5, 2, 'Overall', 82.00, 'Low', '{\"average\":82,\"min_grade\":\"82.00\",\"max_grade\":\"82.00\",\"subject_count\":1}', 'Student is performing at expected level.', '2026-08-19 11:39:41'),
(3, 7, 2, 'Overall', 60.00, 'High', '{\"average\":60,\"min_grade\":\"60.00\",\"max_grade\":\"60.00\",\"subject_count\":1}', 'Student needs immediate academic intervention. Schedule parent-teacher conference. Additional remedial classes recommended.', '2026-08-19 11:39:41');

-- --------------------------------------------------------

--
-- Table structure for table `attendance`
--

CREATE TABLE `attendance` (
  `attendance_id` int(11) NOT NULL,
  `student_id` int(11) NOT NULL,
  `subject_code` varchar(20) NOT NULL,
  `section_id` int(11) NOT NULL,
  `date` date NOT NULL,
  `status` enum('Present','Absent','Late','Excused') DEFAULT 'Present',
  `remarks` text DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `enrollments`
--

CREATE TABLE `enrollments` (
  `enrollment_id` int(11) NOT NULL,
  `student_id` int(11) NOT NULL,
  `school_year_id` int(11) NOT NULL,
  `grade_level` varchar(20) NOT NULL,
  `strand` varchar(50) DEFAULT NULL,
  `section_id` int(11) DEFAULT NULL,
  `enrollment_date` date NOT NULL,
  `enrollment_status` enum('Pending','Approved','Rejected','Transferred','Graduated') DEFAULT 'Pending',
  `processed_by` int(11) DEFAULT NULL,
  `remarks` text DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `enrollments`
--

INSERT INTO `enrollments` (`enrollment_id`, `student_id`, `school_year_id`, `grade_level`, `strand`, `section_id`, `enrollment_date`, `enrollment_status`, `processed_by`, `remarks`, `created_at`, `updated_at`) VALUES
(7, 1, 2, 'Grade 11', 'HUMSS', 95, '2026-08-16', 'Approved', 9, NULL, '2026-08-16 07:55:31', '2026-08-16 07:55:45'),
(8, 5, 2, 'Grade 7', '', 45, '2026-08-16', 'Approved', 9, NULL, '2026-08-16 08:15:39', '2026-08-16 08:15:58'),
(10, 7, 2, 'Grade 7', '', 45, '2026-08-16', 'Approved', 9, NULL, '2026-08-16 08:48:15', '2026-08-16 08:48:19'),
(11, 8, 2, 'Grade 8', '', 47, '2026-08-16', 'Approved', 9, NULL, '2026-08-16 10:40:23', '2026-08-16 10:40:28'),
(12, 9, 2, 'Grade 9', '', 49, '2026-08-16', 'Approved', 9, NULL, '2026-08-16 10:56:28', '2026-08-16 10:57:38'),
(13, 10, 2, 'Grade 8', '', 47, '2026-08-16', 'Approved', 9, NULL, '2026-08-16 10:57:24', '2026-08-16 10:57:51'),
(14, 15, 2, 'Grade 10', '', 51, '2026-08-16', 'Approved', 9, NULL, '2026-08-16 11:01:13', '2026-08-16 11:01:21'),
(15, 16, 2, 'Grade 11', 'GAS', 89, '2026-08-16', 'Approved', 9, NULL, '2026-08-16 11:12:34', '2026-08-16 11:12:44'),
(16, 18, 2, 'Grade 7', '', 45, '2026-08-16', 'Approved', 9, NULL, '2026-08-16 11:18:30', '2026-08-16 11:18:37'),
(17, 19, 2, 'Grade 9', '', 50, '2026-08-16', 'Approved', 9, NULL, '2026-08-16 11:26:55', '2026-08-16 11:27:00'),
(18, 20, 2, 'Grade 8', '', 47, '2026-08-19', 'Approved', 9, NULL, '2026-08-19 08:23:27', '2026-08-19 08:23:41'),
(19, 21, 2, 'Grade 11', 'GAS', 91, '2026-08-19', 'Approved', 9, NULL, '2026-08-19 10:06:04', '2026-08-19 10:06:22');

-- --------------------------------------------------------

--
-- Table structure for table `grades`
--

CREATE TABLE `grades` (
  `grade_id` int(11) NOT NULL,
  `student_id` int(11) NOT NULL,
  `subject_code` varchar(20) NOT NULL,
  `teacher_id` int(11) NOT NULL,
  `section_id` int(11) NOT NULL,
  `school_year_id` int(11) NOT NULL,
  `term` varchar(20) NOT NULL,
  `written_work` decimal(5,2) DEFAULT 0.00,
  `performance_task` decimal(5,2) DEFAULT 0.00,
  `quarterly_assessment` decimal(5,2) DEFAULT 0.00,
  `initial_grade` decimal(5,2) DEFAULT 0.00,
  `transmuted_grade` decimal(5,2) DEFAULT 0.00,
  `final_grade` decimal(5,2) DEFAULT 0.00,
  `remarks` varchar(50) DEFAULT 'Passed',
  `encoded_by` int(11) DEFAULT NULL,
  `encoded_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `grades`
--

INSERT INTO `grades` (`grade_id`, `student_id`, `subject_code`, `teacher_id`, `section_id`, `school_year_id`, `term`, `written_work`, `performance_task`, `quarterly_assessment`, `initial_grade`, `transmuted_grade`, `final_grade`, `remarks`, `encoded_by`, `encoded_at`, `updated_at`) VALUES
(1, 18, 'ENG7', 20, 45, 2, '1st Quarter', 50.00, 50.00, 50.00, 50.00, 82.00, 82.00, 'Passed', 20, '2026-08-18 10:37:52', '2026-08-18 10:38:12'),
(2, 5, 'ENG7', 20, 45, 2, '1st Quarter', 50.00, 50.00, 50.00, 50.00, 82.00, 82.00, 'Passed', 20, '2026-08-18 10:37:52', '2026-08-18 10:38:12'),
(3, 7, 'ENG7', 20, 45, 2, '1st Quarter', 0.00, 0.00, 0.00, 0.00, 60.00, 60.00, 'Failed', 20, '2026-08-18 10:37:52', '2026-08-18 10:38:12');

-- --------------------------------------------------------

--
-- Table structure for table `notifications`
--

CREATE TABLE `notifications` (
  `notification_id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `title` varchar(255) NOT NULL,
  `message` text NOT NULL,
  `type` varchar(50) DEFAULT 'info',
  `link` varchar(255) DEFAULT NULL,
  `is_read` tinyint(1) DEFAULT 0,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `notifications`
--

INSERT INTO `notifications` (`notification_id`, `user_id`, `title`, `message`, `type`, `link`, `is_read`, `created_at`, `updated_at`) VALUES
(8, 5, 'Enrollment Approved', 'Your enrollment has been approved. You are now enrolled in 7-B.', 'success', '', 0, '2026-08-16 08:16:01', '2026-08-16 08:16:01'),
(10, 7, 'Enrollment Approved', 'Your enrollment has been approved. You are now enrolled in 7-B.', 'success', '', 0, '2026-08-16 08:48:30', '2026-08-16 08:48:30'),
(13, 9, 'Enrollment Approved', 'Your enrollment has been approved. You are now enrolled in 9-A.', 'success', '', 0, '2026-08-16 10:57:44', '2026-08-16 10:57:44'),
(17, 18, 'Enrollment Approved', 'Your enrollment has been approved. You are now enrolled in 7-B.', 'success', '', 0, '2026-08-16 11:18:40', '2026-08-16 11:18:40'),
(18, 19, 'Enrollment Approved', 'Your enrollment has been approved. You are now enrolled in 9-B.', 'success', '', 0, '2026-08-16 11:27:03', '2026-08-16 11:27:03'),
(19, 20, 'Enrollment Approved', 'Your enrollment has been approved. You are now enrolled in 8-A.', 'success', '', 0, '2026-08-19 08:23:44', '2026-08-19 08:23:44');

-- --------------------------------------------------------

--
-- Table structure for table `reports`
--

CREATE TABLE `reports` (
  `report_id` int(11) NOT NULL,
  `report_type` varchar(50) NOT NULL,
  `report_name` varchar(100) NOT NULL,
  `school_year_id` int(11) NOT NULL,
  `generated_by` int(11) NOT NULL,
  `file_path` varchar(255) DEFAULT NULL,
  `report_data` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`report_data`)),
  `generated_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `is_active` tinyint(1) DEFAULT 1
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `roles`
--

CREATE TABLE `roles` (
  `role_id` int(11) NOT NULL,
  `role_name` varchar(50) NOT NULL,
  `role_description` text DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `roles`
--

INSERT INTO `roles` (`role_id`, `role_name`, `role_description`, `created_at`, `updated_at`) VALUES
(1, 'Administrator', 'Full system access and management', '2026-07-21 05:47:43', '2026-07-21 05:47:43'),
(2, 'Registrar', 'Enrollment and student records management', '2026-07-21 05:47:43', '2026-07-21 05:47:43'),
(3, 'Teacher', 'Grade encoding and class management', '2026-07-21 05:47:43', '2026-07-21 05:47:43'),
(4, 'Student', 'View grades and enrollment status', '2026-07-21 05:47:43', '2026-07-21 05:47:43'),
(5, 'Parent', 'Monitor student progress', '2026-07-21 05:47:43', '2026-07-21 05:47:43');

-- --------------------------------------------------------

--
-- Table structure for table `school_years`
--

CREATE TABLE `school_years` (
  `sy_id` int(11) NOT NULL,
  `sy_name` varchar(50) NOT NULL,
  `start_date` date NOT NULL,
  `end_date` date NOT NULL,
  `is_active` tinyint(1) DEFAULT 0,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `school_years`
--

INSERT INTO `school_years` (`sy_id`, `sy_name`, `start_date`, `end_date`, `is_active`, `created_at`, `updated_at`) VALUES
(2, '2026-2027', '2026-07-06', '2027-04-20', 1, '2026-07-23 06:15:07', '2026-07-23 06:15:07');

-- --------------------------------------------------------

--
-- Table structure for table `sections`
--

CREATE TABLE `sections` (
  `section_id` int(11) NOT NULL,
  `section_name` varchar(50) NOT NULL,
  `strand` varchar(50) DEFAULT NULL,
  `grade_level` varchar(20) NOT NULL,
  `is_senior_high` tinyint(1) DEFAULT 0,
  `academic_year` varchar(20) NOT NULL,
  `adviser_id` int(11) DEFAULT NULL,
  `capacity` int(11) DEFAULT 45,
  `current_enrollment` int(11) DEFAULT 0,
  `is_active` tinyint(1) DEFAULT 1,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `sections`
--

INSERT INTO `sections` (`section_id`, `section_name`, `strand`, `grade_level`, `is_senior_high`, `academic_year`, `adviser_id`, `capacity`, `current_enrollment`, `is_active`, `created_at`, `updated_at`) VALUES
(44, '7-A', NULL, 'Grade 7', 0, '2025-2026', 19, 45, 0, 1, '2026-07-23 07:34:04', '2026-08-19 09:32:38'),
(45, '7-B', NULL, 'Grade 7', 0, '2025-2026', 20, 45, 3, 1, '2026-07-23 07:34:04', '2026-08-19 09:19:21'),
(46, '7-C', NULL, 'Grade 7', 0, '2025-2026', 20, 45, 0, 1, '2026-07-23 07:34:04', '2026-08-19 09:18:44'),
(47, '8-A', NULL, 'Grade 8', 0, '2025-2026', NULL, 45, 3, 1, '2026-07-23 07:34:04', '2026-08-19 08:23:41'),
(48, '8-B', NULL, 'Grade 8', 0, '2025-2026', NULL, 45, 0, 1, '2026-07-23 07:34:04', '2026-07-23 07:34:04'),
(49, '9-A', NULL, 'Grade 9', 0, '2025-2026', NULL, 45, 1, 1, '2026-07-23 07:34:04', '2026-08-16 11:08:53'),
(50, '9-B', NULL, 'Grade 9', 0, '2025-2026', NULL, 45, 1, 1, '2026-07-23 07:34:04', '2026-08-16 11:27:00'),
(51, '10-A', NULL, 'Grade 10', 0, '2025-2026', NULL, 45, 1, 1, '2026-07-23 07:34:04', '2026-08-16 11:08:53'),
(52, '10-B', NULL, 'Grade 10', 0, '2025-2026', NULL, 45, 0, 1, '2026-07-23 07:34:04', '2026-08-16 08:54:31'),
(89, '11-GAS A', 'GAS', 'Grade 11', 1, '2025-2026', NULL, 40, 1, 1, '2026-08-15 09:48:56', '2026-08-16 11:14:29'),
(90, '11-GAS B', 'GAS', 'Grade 11', 1, '2025-2026', NULL, 40, 0, 1, '2026-08-15 09:48:56', '2026-08-15 09:48:56'),
(91, '11-GAS C', 'GAS', 'Grade 11', 1, '2025-2026', NULL, 40, 1, 1, '2026-08-15 09:48:56', '2026-08-19 10:06:22'),
(92, '12-GAS A', 'GAS', 'Grade 12', 1, '2025-2026', NULL, 40, 0, 1, '2026-08-15 09:48:56', '2026-08-15 09:48:56'),
(93, '12-GAS B', 'GAS', 'Grade 12', 1, '2025-2026', NULL, 40, 0, 1, '2026-08-15 09:48:56', '2026-08-15 09:48:56'),
(94, '12-GAS C', 'GAS', 'Grade 12', 1, '2025-2026', NULL, 40, 0, 1, '2026-08-15 09:48:56', '2026-08-15 09:48:56'),
(95, '11-HUMSS A', 'HUMSS', 'Grade 11', 1, '2025-2026', NULL, 40, 1, 1, '2026-08-15 09:48:56', '2026-08-16 07:56:26'),
(96, '11-HUMSS B', 'HUMSS', 'Grade 11', 1, '2025-2026', NULL, 40, 0, 1, '2026-08-15 09:48:56', '2026-08-15 09:48:56'),
(97, '11-HUMSS C', 'HUMSS', 'Grade 11', 1, '2025-2026', NULL, 40, 0, 1, '2026-08-15 09:48:56', '2026-08-15 09:48:56'),
(98, '12-HUMSS A', 'HUMSS', 'Grade 12', 1, '2025-2026', NULL, 40, 0, 1, '2026-08-15 09:48:56', '2026-08-15 09:48:56'),
(99, '12-HUMSS B', 'HUMSS', 'Grade 12', 1, '2025-2026', NULL, 40, 0, 1, '2026-08-15 09:48:56', '2026-08-15 09:48:56'),
(100, '12-HUMSS C', 'HUMSS', 'Grade 12', 1, '2025-2026', NULL, 40, 0, 1, '2026-08-15 09:48:56', '2026-08-15 09:48:56'),
(102, '8-C', NULL, 'Grade 8', 0, '2026-2027', NULL, 45, 0, 1, '2026-08-19 08:22:33', '2026-08-19 08:22:33');

-- --------------------------------------------------------

--
-- Table structure for table `students`
--

CREATE TABLE `students` (
  `student_id` int(11) NOT NULL,
  `lrn` varchar(12) NOT NULL,
  `first_name` varchar(100) NOT NULL,
  `last_name` varchar(100) NOT NULL,
  `middle_name` varchar(100) DEFAULT NULL,
  `birth_date` date NOT NULL,
  `gender` enum('Male','Female') NOT NULL,
  `contact_number` varchar(15) DEFAULT NULL,
  `email` varchar(100) DEFAULT NULL,
  `profile_image` varchar(255) DEFAULT NULL,
  `address` text DEFAULT NULL,
  `guardian_name` varchar(200) DEFAULT NULL,
  `guardian_contact` varchar(15) DEFAULT NULL,
  `grade_level` varchar(20) NOT NULL,
  `strand` varchar(50) DEFAULT NULL,
  `section_id` int(11) DEFAULT NULL,
  `school_year_id` int(11) DEFAULT NULL,
  `enrollment_status` enum('Enrolled','Pending','Transferred','Graduated') DEFAULT 'Pending',
  `user_id` int(11) DEFAULT NULL,
  `is_active` tinyint(1) DEFAULT 1,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `students`
--

INSERT INTO `students` (`student_id`, `lrn`, `first_name`, `last_name`, `middle_name`, `birth_date`, `gender`, `contact_number`, `email`, `profile_image`, `address`, `guardian_name`, `guardian_contact`, `grade_level`, `strand`, `section_id`, `school_year_id`, `enrollment_status`, `user_id`, `is_active`, `created_at`, `updated_at`) VALUES
(1, '099265332251', 'Francis', 'Tejada', 'Torrefiel', '2005-02-16', 'Male', '09926533225', 'francistejada77@gmail.com', NULL, 'longos malabon', 'Malou tejada', '0985950364', 'Grade 11', 'HUMSS', 95, 2, 'Enrolled', NULL, 1, '2026-08-12 12:50:18', '2026-08-16 07:55:45'),
(3, '117281100039', 'Jay', 'Nuñeza', 'Torrefiel', '2004-12-11', 'Female', '09926533225', 'jaynunez017@gmail.com', NULL, '', 'Malou tejada', '0985950364', 'Grade 7', '', 46, 2, 'Pending', NULL, 0, '2026-08-14 10:49:50', '2026-08-16 07:46:25'),
(5, '110100100051', 'France Jhoruis', 'Robles', 'Torregoza', '2004-10-24', 'Male', '09072719163', 'fjroblestorregoza@gmail.com', NULL, 'Malabon City', 'John V.', '09072719163', 'Grade 7', '', 45, 2, 'Enrolled', NULL, 1, '2026-08-16 08:15:39', '2026-08-16 08:15:58'),
(7, '110100100052', 'Jhoruis', 'Robles', 'Torregoza', '2004-10-24', 'Female', '09072719163', 'fjroblestorregoza@gmail.com', NULL, 'Mlabaon', 'John V.', '09072719163', 'Grade 7', '', 45, 2, 'Enrolled', NULL, 1, '2026-08-16 08:48:15', '2026-08-16 08:48:19'),
(8, '110100100058', 'asd', 'Nunez', 'Mendoza', '2026-08-13', 'Male', '09123456789', 'jaynunez017@gmail.com', NULL, 'alexa', 'John V.', '09072719163', 'Grade 8', '', 47, 2, 'Enrolled', NULL, 1, '2026-08-16 10:40:23', '2026-08-16 10:40:28'),
(9, '110100100055', 'Jqwd', 'Nunez', 'Mendoza', '2026-08-06', 'Male', '09123456789', 'jaynunez017@gmail.com', NULL, 'alexa', 'John V.', '09072719163', 'Grade 9', '', 49, 2, 'Enrolled', NULL, 1, '2026-08-16 10:56:28', '2026-08-16 10:57:38'),
(10, '110100100056', 'asd', 'asx', 'aq', '2026-08-16', 'Male', '09123456789', 'jaynunez017@gmail.com', NULL, 'alexa', 'John V.', '09072719163', 'Grade 8', '', 47, 2, 'Enrolled', NULL, 1, '2026-08-16 10:57:24', '2026-08-16 10:57:51'),
(15, '110100100123', 'Yww', 'Evangelista', 'Mendoza', '2026-08-16', 'Male', '09123456789', 'jaynunez017@gmail.com', NULL, 'alexa', 'John V.', '09072719163', 'Grade 10', '', 51, 2, 'Enrolled', NULL, 1, '2026-08-16 11:01:13', '2026-08-16 11:01:21'),
(16, '123456789021', 'Oleg', 'Omaga', 'Alexander', '2026-08-16', 'Male', '09123456789', 'jaynunez017@gmail.com', NULL, 'alexa', 'John V.', '09072719163', 'Grade 11', 'GAS', 89, 2, 'Enrolled', NULL, 1, '2026-08-16 11:12:34', '2026-08-16 11:12:44'),
(18, '110100100005', 'Oleg', 'Nunez', 'Mendoza', '2026-08-16', 'Male', '09123456789', 'jaynunez017@gmail.com', NULL, 'alexa', 'John V.', '09072719163', 'Grade 7', '', 45, 2, 'Enrolled', NULL, 1, '2026-08-16 11:18:30', '2026-08-16 11:18:37'),
(19, '424242425252', 'Oleg', 'Nunez', 'Mendoza', '2026-08-16', 'Female', '09123456789', 'jaynunez017@gmail.com', NULL, 'alexa', 'John V.', '09072719163', 'Grade 9', '', 50, 2, 'Enrolled', NULL, 1, '2026-08-16 11:26:55', '2026-08-16 11:27:00'),
(20, '117281100330', 'Mark', 'Dela Cruz', 'Mendoza', '0012-12-12', 'Female', '09946832063', 'jaynunez017@gmail.com', NULL, 'ASD', 'Maria Dela Cruz', '09123456788', 'Grade 8', '', 47, 2, 'Enrolled', NULL, 1, '2026-08-19 08:23:27', '2026-08-19 08:23:41'),
(21, '117281100331', 'fra', 'Dela Cruz', 'Mendoza', '0012-12-12', 'Male', '09946832063', 'jaynunez017@gmail.com', NULL, 'sad', 'Maria Dela Cruz', '09123456788', 'Grade 11', 'GAS', 91, 2, 'Enrolled', NULL, 1, '2026-08-19 10:06:04', '2026-08-19 10:06:22');

-- --------------------------------------------------------

--
-- Table structure for table `subjects`
--

CREATE TABLE `subjects` (
  `subject_code` varchar(20) NOT NULL,
  `subject_name` varchar(100) NOT NULL,
  `description` text DEFAULT NULL,
  `grade_level` varchar(20) NOT NULL,
  `strand` varchar(50) DEFAULT NULL,
  `subject_type` varchar(30) NOT NULL DEFAULT 'Languages',
  `units` int(11) DEFAULT 1,
  `is_active` tinyint(1) DEFAULT 1,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `subjects`
--

INSERT INTO `subjects` (`subject_code`, `subject_name`, `description`, `grade_level`, `strand`, `subject_type`, `units`, `is_active`, `created_at`, `updated_at`) VALUES
('AP10', 'Araling Panlipunan 10', 'Grade 10 AP', 'Grade 10', NULL, 'AP', 1, 1, '2026-08-15 08:44:15', '2026-08-18 10:25:25'),
('AP101', 'Philippine Politics and Governance', NULL, 'Grade 11', 'GAS', 'Academic Track', 1, 1, '2026-07-29 06:31:25', '2026-08-18 10:25:25'),
('AP102', 'Understanding Culture, Society and Politics', NULL, 'Grade 11', 'HUMSS', 'Academic Track', 1, 1, '2026-07-29 06:31:25', '2026-08-18 10:25:25'),
('AP7', 'Araling Panlipunan 7', 'Grade 7 AP', 'Grade 7', NULL, 'AP', 1, 1, '2026-08-15 08:44:15', '2026-08-18 10:25:25'),
('AP8', 'Araling Panlipunan 8', 'Grade 8 AP', 'Grade 8', NULL, 'AP', 1, 1, '2026-08-15 08:44:15', '2026-08-18 10:25:25'),
('AP9', 'Araling Panlipunan 9', 'Grade 9 AP', 'Grade 9', NULL, 'AP', 1, 1, '2026-08-15 08:44:15', '2026-08-18 10:25:25'),
('ENG10', 'English 10', 'Grade 10 English', 'Grade 10', NULL, 'Languages', 1, 1, '2026-08-15 08:44:15', '2026-08-15 08:44:15'),
('ENG101', 'English for Academic Purposes', NULL, 'Grade 11', 'GAS', 'Academic Track', 1, 1, '2026-07-29 06:31:25', '2026-08-18 10:25:25'),
('ENG102', 'Creative Writing', NULL, 'Grade 11', 'HUMSS', 'Academic Track', 1, 1, '2026-07-29 06:31:25', '2026-08-18 10:25:25'),
('ENG7', 'English 7', 'Grade 7 English', 'Grade 7', NULL, 'Languages', 1, 1, '2026-08-15 08:44:15', '2026-08-15 08:44:15'),
('ENG8', 'English 8', 'Grade 8 English', 'Grade 8', NULL, 'Languages', 1, 1, '2026-08-15 08:44:15', '2026-08-15 08:44:15'),
('ENG9', 'English 9', 'Grade 9 English', 'Grade 9', NULL, 'Languages', 1, 1, '2026-08-15 08:44:15', '2026-08-15 08:44:15'),
('ESP10', 'Edukasyon sa Pagpapakatao 10', 'Grade 10 ESP', 'Grade 10', NULL, 'EsP', 1, 1, '2026-08-15 08:44:15', '2026-08-18 10:25:25'),
('ESP7', 'Edukasyon sa Pagpapakatao 7', 'Grade 7 ESP', 'Grade 7', NULL, 'EsP', 1, 1, '2026-08-15 08:44:15', '2026-08-18 10:25:25'),
('ESP8', 'Edukasyon sa Pagpapakatao 8', 'Grade 8 ESP', 'Grade 8', NULL, 'EsP', 1, 1, '2026-08-15 08:44:15', '2026-08-18 10:25:25'),
('ESP9', 'Edukasyon sa Pagpapakatao 9', 'Grade 9 ESP', 'Grade 9', NULL, 'EsP', 1, 1, '2026-08-15 08:44:15', '2026-08-18 10:25:25'),
('FIL10', 'Filipino 10', 'Grade 10 Filipino', 'Grade 10', NULL, 'Languages', 1, 1, '2026-08-15 08:44:15', '2026-08-15 08:44:15'),
('FIL101', 'Komunikasyon at Pananaliksik', NULL, 'Grade 11', 'GAS', 'Academic Track', 1, 1, '2026-07-29 06:31:25', '2026-08-18 10:25:25'),
('FIL102', 'Pagbasa at Pagsusuri', NULL, 'Grade 11', 'HUMSS', 'Academic Track', 1, 1, '2026-07-29 06:31:25', '2026-08-18 10:25:25'),
('FIL7', 'Filipino 7', 'Grade 7 Filipino', 'Grade 7', NULL, 'Languages', 1, 1, '2026-08-15 08:44:15', '2026-08-15 08:44:15'),
('FIL8', 'Filipino 8', 'Grade 8 Filipino', 'Grade 8', NULL, 'Languages', 1, 1, '2026-08-15 08:44:15', '2026-08-15 08:44:15'),
('FIL9', 'Filipino 9', 'Grade 9 Filipino', 'Grade 9', NULL, 'Languages', 1, 1, '2026-08-15 08:44:15', '2026-08-15 08:44:15'),
('GAS11-AP1', 'Philippine Politics and Governance', 'Grade 11 GAS AP', 'Grade 11', 'GAS', 'Academic Track', 1, 1, '2026-08-15 08:44:15', '2026-08-18 10:25:25'),
('GAS11-AP2', 'Understanding Culture, Society and Politics', 'Grade 11 GAS AP', 'Grade 11', 'GAS', 'Academic Track', 1, 1, '2026-08-15 08:44:15', '2026-08-18 10:25:25'),
('GAS11-ENG1', 'English for Academic Purposes', 'Grade 11 GAS English', 'Grade 11', 'GAS', 'Academic Track', 1, 1, '2026-08-15 08:44:15', '2026-08-18 10:25:25'),
('GAS11-FIL1', 'Komunikasyon at Pananaliksik', 'Grade 11 GAS Filipino', 'Grade 11', 'GAS', 'Academic Track', 1, 1, '2026-08-15 08:44:15', '2026-08-18 10:25:25'),
('GAS11-FIL2', 'Pagbasa at Pagsusuri', 'Grade 11 GAS Filipino', 'Grade 11', 'GAS', 'Academic Track', 1, 1, '2026-08-15 08:44:15', '2026-08-18 10:25:25'),
('GAS11-MAPEH', 'Music and Arts', 'Grade 11 GAS MAPEH', 'Grade 11', 'GAS', 'Academic Track', 1, 1, '2026-08-15 08:44:15', '2026-08-18 10:25:25'),
('GAS11-MATH1', 'General Mathematics', 'Grade 11 GAS Math', 'Grade 11', 'GAS', 'Academic Track', 1, 1, '2026-08-15 08:44:15', '2026-08-18 10:25:25'),
('GAS11-MATH2', 'Statistics and Probability', 'Grade 11 GAS Math', 'Grade 11', 'GAS', 'Academic Track', 1, 1, '2026-08-15 08:44:15', '2026-08-18 10:25:25'),
('GAS11-PE', 'Physical Education and Health', 'Grade 11 GAS PE', 'Grade 11', 'GAS', 'Academic Track', 1, 1, '2026-08-15 08:44:15', '2026-08-18 10:25:25'),
('GAS11-SCI1', 'General Biology', 'Grade 11 GAS Science', 'Grade 11', 'GAS', 'Academic Track', 1, 1, '2026-08-15 08:44:15', '2026-08-18 10:25:25'),
('GAS11-SCI2', 'General Chemistry', 'Grade 11 GAS Science', 'Grade 11', 'GAS', 'Academic Track', 1, 1, '2026-08-15 08:44:15', '2026-08-18 10:25:25'),
('GAS11-TLE', 'Computer Systems Servicing', 'Grade 11 GAS TLE', 'Grade 11', 'GAS', 'Academic Track', 1, 1, '2026-08-15 08:44:15', '2026-08-18 10:25:25'),
('GAS12-CALC', 'Basic Calculus', 'Grade 12 GAS Math', 'Grade 12', 'GAS', 'Academic Track', 1, 1, '2026-08-15 08:45:13', '2026-08-18 10:25:25'),
('GAS12-ENG', 'Reading and Writing', 'Grade 12 GAS English', 'Grade 12', 'GAS', 'Academic Track', 1, 1, '2026-08-15 08:45:13', '2026-08-18 10:25:25'),
('GAS12-ENG2', 'Creative Non-Fiction', 'Grade 12 GAS English', 'Grade 12', 'GAS', 'Academic Track', 1, 1, '2026-08-15 08:45:13', '2026-08-18 10:25:25'),
('GAS12-FIL', 'Pananaliksik sa Filipino', 'Grade 12 GAS Filipino', 'Grade 12', 'GAS', 'Academic Track', 1, 1, '2026-08-15 08:45:13', '2026-08-18 10:25:25'),
('GAS12-MAPEH', 'Music and Arts', 'Grade 12 GAS MAPEH', 'Grade 12', 'GAS', 'Academic Track', 1, 1, '2026-08-15 08:45:13', '2026-08-18 10:25:25'),
('GAS12-MATH', 'Pre-Calculus', 'Grade 12 GAS Math', 'Grade 12', 'GAS', 'Academic Track', 1, 1, '2026-08-15 08:45:13', '2026-08-18 10:25:25'),
('GAS12-PE', 'Physical Education and Health', 'Grade 12 GAS PE', 'Grade 12', 'GAS', 'Academic Track', 1, 1, '2026-08-15 08:45:13', '2026-08-18 10:25:25'),
('GAS12-SCI', 'Earth and Life Science', 'Grade 12 GAS Science', 'Grade 12', 'GAS', 'Academic Track', 1, 1, '2026-08-15 08:45:13', '2026-08-18 10:25:25'),
('GAS12-SCI2', 'Physical Science', 'Grade 12 GAS Science', 'Grade 12', 'GAS', 'Academic Track', 1, 1, '2026-08-15 08:45:13', '2026-08-18 10:25:25'),
('GAS12-TLE', 'Computer Systems Servicing', 'Grade 12 GAS TLE', 'Grade 12', 'GAS', 'Academic Track', 1, 1, '2026-08-15 08:45:13', '2026-08-18 10:25:25'),
('HUMSS11-AP', 'Understanding Culture, Society and Politics', 'Grade 11 HUMSS AP', 'Grade 11', 'HUMSS', 'Academic Track', 1, 1, '2026-08-15 08:45:13', '2026-08-18 10:25:25'),
('HUMSS11-ENG', 'Creative Writing', 'Grade 11 HUMSS English', 'Grade 11', 'HUMSS', 'Academic Track', 1, 1, '2026-08-15 08:45:13', '2026-08-18 10:25:25'),
('HUMSS11-ENG2', '21st Century Literature', 'Grade 11 HUMSS English', 'Grade 11', 'HUMSS', 'Academic Track', 1, 1, '2026-08-15 08:45:13', '2026-08-18 10:25:25'),
('HUMSS11-FIL', 'Pagbasa at Pagsusuri', 'Grade 11 HUMSS Filipino', 'Grade 11', 'HUMSS', 'Academic Track', 1, 1, '2026-08-15 08:45:13', '2026-08-18 10:25:25'),
('HUMSS11-FIL2', 'Filipino sa Piling Larang', 'Grade 11 HUMSS Filipino', 'Grade 11', 'HUMSS', 'Academic Track', 1, 1, '2026-08-15 08:45:13', '2026-08-18 10:25:25'),
('HUMSS11-MAPEH', 'Music and Arts', 'Grade 11 HUMSS MAPEH', 'Grade 11', 'HUMSS', 'Academic Track', 1, 1, '2026-08-15 08:45:13', '2026-08-18 10:25:25'),
('HUMSS11-PE', 'Physical Education and Health', 'Grade 11 HUMSS PE', 'Grade 11', 'HUMSS', 'Academic Track', 1, 1, '2026-08-15 08:45:13', '2026-08-18 10:25:25'),
('HUMSS11-POL', 'Philippine Politics and Governance', 'Grade 11 HUMSS Politics', 'Grade 11', 'HUMSS', 'Academic Track', 1, 1, '2026-08-15 08:45:13', '2026-08-18 10:25:25'),
('HUMSS12-AP', 'Trends and Issues', 'Grade 12 HUMSS AP', 'Grade 12', 'HUMSS', 'Academic Track', 1, 1, '2026-08-15 08:45:13', '2026-08-18 10:25:25'),
('HUMSS12-ENG', 'Creative Non-Fiction', 'Grade 12 HUMSS English', 'Grade 12', 'HUMSS', 'Academic Track', 1, 1, '2026-08-15 08:45:13', '2026-08-18 10:25:25'),
('HUMSS12-ENG2', 'Reading and Writing', 'Grade 12 HUMSS English', 'Grade 12', 'HUMSS', 'Academic Track', 1, 1, '2026-08-15 08:45:13', '2026-08-18 10:25:25'),
('HUMSS12-FIL', 'Pananaliksik sa Filipino', 'Grade 12 HUMSS Filipino', 'Grade 12', 'HUMSS', 'Academic Track', 1, 1, '2026-08-15 08:45:13', '2026-08-18 10:25:25'),
('HUMSS12-MAPEH', 'Music and Arts', 'Grade 12 HUMSS MAPEH', 'Grade 12', 'HUMSS', 'Academic Track', 1, 1, '2026-08-15 08:45:13', '2026-08-18 10:25:25'),
('HUMSS12-PE', 'Physical Education and Health', 'Grade 12 HUMSS PE', 'Grade 12', 'HUMSS', 'Academic Track', 1, 1, '2026-08-15 08:45:13', '2026-08-18 10:25:25'),
('HUMSS12-SOC', 'Social Sciences', 'Grade 12 HUMSS Social Sciences', 'Grade 12', 'HUMSS', 'Academic Track', 1, 1, '2026-08-15 08:45:13', '2026-08-18 10:25:25'),
('MAPEH10', 'MAPEH 10', 'Grade 10 MAPEH', 'Grade 10', NULL, 'MAPEH', 1, 1, '2026-08-15 08:44:15', '2026-08-18 10:25:25'),
('MAPEH101', 'Music and Arts', NULL, 'Grade 11', 'GAS', 'Academic Track', 1, 1, '2026-07-29 06:31:25', '2026-08-18 10:25:25'),
('MAPEH7', 'MAPEH 7', 'Grade 7 MAPEH', 'Grade 7', NULL, 'MAPEH', 1, 1, '2026-08-15 08:44:15', '2026-08-18 10:25:25'),
('MAPEH8', 'MAPEH 8', 'Grade 8 MAPEH', 'Grade 8', NULL, 'MAPEH', 1, 1, '2026-08-15 08:44:15', '2026-08-18 10:25:25'),
('MAPEH9', 'MAPEH 9', 'Grade 9 MAPEH', 'Grade 9', NULL, 'MAPEH', 1, 1, '2026-08-15 08:44:15', '2026-08-18 10:25:25'),
('MATH10', 'Mathematics 10', 'Grade 10 Mathematics', 'Grade 10', NULL, 'Math', 1, 1, '2026-08-15 08:44:15', '2026-08-18 10:25:25'),
('MATH101', 'General Mathematics', NULL, 'Grade 11', 'GAS', 'Academic Track', 1, 1, '2026-07-29 06:31:25', '2026-08-18 10:25:25'),
('MATH102', 'Statistics and Probability', NULL, 'Grade 11', 'GAS', 'Academic Track', 1, 1, '2026-07-29 06:31:25', '2026-08-18 10:25:25'),
('MATH7', 'Mathematics 7', 'Grade 7 Mathematics', 'Grade 7', NULL, 'Math', 1, 1, '2026-08-15 08:44:15', '2026-08-18 10:25:25'),
('MATH8', 'Mathematics 8', 'Grade 8 Mathematics', 'Grade 8', NULL, 'Math', 1, 1, '2026-08-15 08:44:15', '2026-08-18 10:25:25'),
('MATH9', 'Mathematics 9', 'Grade 9 Mathematics', 'Grade 9', NULL, 'Math', 1, 1, '2026-08-15 08:44:15', '2026-08-18 10:25:25'),
('PE101', 'Physical Education and Health', NULL, 'Grade 11', 'GAS', 'Academic Track', 1, 1, '2026-07-29 06:31:25', '2026-08-18 10:25:25'),
('PRACTICAL-RESEARCH-1', 'Practical Research 1', 'Grade 11 Research', 'Grade 11', 'GAS', 'Academic Track', 1, 1, '2026-08-15 08:44:15', '2026-08-18 10:25:25'),
('RESEARCH11', 'Research', 'sad', 'Grade 11', 'GAS', 'Academic Track', 1, 1, '2026-08-14 11:52:06', '2026-08-18 10:25:25'),
('SCI10', 'Science 10', 'Grade 10 Science', 'Grade 10', NULL, 'Science', 1, 1, '2026-08-15 08:44:15', '2026-08-18 10:25:25'),
('SCI101', 'General Biology', NULL, 'Grade 11', 'GAS', 'Academic Track', 1, 1, '2026-07-29 06:31:25', '2026-08-18 10:25:25'),
('SCI102', 'General Chemistry', NULL, 'Grade 11', 'GAS', 'Academic Track', 1, 1, '2026-07-29 06:31:25', '2026-08-18 10:25:25'),
('SCI7', 'Science 7', 'Grade 7 Science', 'Grade 7', NULL, 'Science', 1, 1, '2026-08-15 08:44:15', '2026-08-18 10:25:25'),
('SCI8', 'Science 8', 'Grade 8 Science', 'Grade 8', NULL, 'Science', 1, 1, '2026-08-15 08:44:15', '2026-08-18 10:25:25'),
('SCI9', 'Science 9', 'Grade 9 Science', 'Grade 9', NULL, 'Science', 1, 1, '2026-08-15 08:44:15', '2026-08-18 10:25:25'),
('TLE10', 'TLE 10', 'Grade 10 TLE', 'Grade 10', NULL, 'TLE', 1, 1, '2026-08-15 08:44:15', '2026-08-18 10:25:25'),
('TLE101', 'Computer Systems Servicing', NULL, 'Grade 11', 'GAS', 'Academic Track', 1, 1, '2026-07-29 06:31:25', '2026-08-18 10:25:25'),
('TLE7', 'TLE 7', 'Grade 7 TLE', 'Grade 7', NULL, 'TLE', 1, 1, '2026-08-15 08:44:15', '2026-08-18 10:25:25'),
('TLE8', 'TLE 8', 'Grade 8 TLE', 'Grade 8', NULL, 'TLE', 1, 1, '2026-08-15 08:44:15', '2026-08-18 10:25:25'),
('TLE9', 'TLE 9', 'Grade 9 TLE', 'Grade 9', NULL, 'TLE', 1, 1, '2026-08-15 08:44:15', '2026-08-18 10:25:25');

-- --------------------------------------------------------

--
-- Table structure for table `system_settings`
--

CREATE TABLE `system_settings` (
  `setting_id` int(11) NOT NULL,
  `setting_key` varchar(100) NOT NULL,
  `setting_value` text DEFAULT NULL,
  `setting_group` varchar(50) DEFAULT 'general',
  `description` text DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `system_settings`
--

INSERT INTO `system_settings` (`setting_id`, `setting_key`, `setting_value`, `setting_group`, `description`, `created_at`, `updated_at`) VALUES
(1, 'school_name', 'Imelda Integrated Secondary School', 'general', 'School Name', '2026-07-21 05:47:44', '2026-07-21 05:47:44'),
(2, 'school_address', 'Imelda, Philippines', 'general', 'School Address', '2026-07-21 05:47:44', '2026-07-21 05:47:44'),
(3, 'school_contact', '123-456-7890', 'general', 'School Contact Number', '2026-07-21 05:47:44', '2026-07-21 05:47:44'),
(4, 'school_email', 'imelda.iss@deped.gov.ph', 'general', 'School Email', '2026-07-21 05:47:44', '2026-07-21 05:47:44'),
(5, 'grading_pass_mark', '75', 'grading', 'Passing Grade', '2026-07-21 05:47:44', '2026-07-21 05:47:44'),
(6, 'grading_ww_weight', '30', 'grading', 'Written Works Weight Percentage', '2026-07-21 05:47:44', '2026-07-21 05:47:44'),
(7, 'grading_pt_weight', '50', 'grading', 'Performance Tasks Weight Percentage', '2026-07-21 05:47:44', '2026-07-21 05:47:44'),
(8, 'grading_qa_weight', '20', 'grading', 'Quarterly Assessment Weight Percentage', '2026-07-21 05:47:44', '2026-07-21 05:47:44'),
(9, 'grading', 'group', 'grading', NULL, '2026-07-21 06:52:26', '2026-07-21 06:52:26'),
(10, 'smtp_host', 'smtp.gmail.com', 'email', NULL, '2026-07-23 08:23:40', '2026-07-23 08:23:40'),
(11, 'smtp_port', '587', 'email', NULL, '2026-07-23 08:23:40', '2026-07-23 08:23:40'),
(12, 'smtp_username', 'jaynunez017@gmail.com', 'email', NULL, '2026-07-23 08:23:40', '2026-07-23 08:24:02'),
(13, 'smtp_password', 'qgoxxekzwhnxvajo', 'email', NULL, '2026-07-23 08:23:40', '2026-08-01 13:38:26'),
(14, 'smtp_from', 'jaynunez017@gmail.com', 'email', NULL, '2026-07-23 08:23:40', '2026-07-23 08:24:02'),
(15, 'smtp_from_name', 'EGRADEPRO System', 'email', NULL, '2026-07-23 08:23:40', '2026-07-23 08:23:40');

-- --------------------------------------------------------

--
-- Table structure for table `teacher_subjects`
--

CREATE TABLE `teacher_subjects` (
  `ts_id` int(11) NOT NULL,
  `teacher_id` int(11) NOT NULL,
  `subject_code` varchar(20) NOT NULL,
  `section_id` int(11) NOT NULL,
  `school_year_id` int(11) NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `teacher_subjects`
--

INSERT INTO `teacher_subjects` (`ts_id`, `teacher_id`, `subject_code`, `section_id`, `school_year_id`, `created_at`, `updated_at`) VALUES
(18, 18, 'AP7', 44, 2, '2026-08-15 11:14:58', '2026-08-15 11:14:58'),
(19, 19, 'MAPEH7', 44, 2, '2026-08-15 11:52:45', '2026-08-15 11:52:45'),
(20, 20, 'AP10', 52, 2, '2026-08-16 09:00:20', '2026-08-16 09:00:20'),
(21, 19, 'AP7', 45, 2, '2026-08-16 09:01:50', '2026-08-16 09:01:50'),
(22, 19, 'ESP7', 45, 2, '2026-08-16 09:03:07', '2026-08-16 09:03:07'),
(23, 20, 'ENG7', 45, 2, '2026-08-18 10:26:12', '2026-08-18 10:26:12'),
(24, 20, 'FIL7', 45, 2, '2026-08-18 10:26:15', '2026-08-18 10:26:15'),
(25, 20, 'AP9', 49, 2, '2026-08-18 10:26:22', '2026-08-18 10:26:22'),
(26, 20, 'ESP9', 49, 2, '2026-08-18 10:26:25', '2026-08-18 10:26:25'),
(27, 20, 'MAPEH7', 45, 2, '2026-08-19 06:58:56', '2026-08-19 06:58:56'),
(28, 20, 'MATH7', 45, 2, '2026-08-19 07:47:27', '2026-08-19 07:47:27'),
(29, 20, 'SCI7', 45, 2, '2026-08-19 07:47:35', '2026-08-19 07:47:35'),
(30, 20, 'AP8', 102, 2, '2026-08-19 08:24:25', '2026-08-19 08:24:25');

-- --------------------------------------------------------

--
-- Table structure for table `teacher_subject_assignments`
--

CREATE TABLE `teacher_subject_assignments` (
  `assignment_id` int(11) NOT NULL,
  `teacher_id` bigint(20) NOT NULL,
  `subject_id` bigint(20) NOT NULL,
  `grade_level` varchar(20) DEFAULT NULL,
  `section` varchar(50) DEFAULT NULL,
  `school_year` varchar(20) DEFAULT NULL,
  `is_primary` tinyint(1) DEFAULT 1,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `user_id` int(11) NOT NULL,
  `username` varchar(100) NOT NULL,
  `password_hash` varchar(255) NOT NULL,
  `email` varchar(100) NOT NULL,
  `profile_image` varchar(255) DEFAULT NULL,
  `first_name` varchar(100) NOT NULL,
  `last_name` varchar(100) NOT NULL,
  `middle_name` varchar(100) DEFAULT NULL,
  `role_id` int(11) NOT NULL,
  `is_active` tinyint(1) DEFAULT 1,
  `last_login` datetime DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `prc_license_number` varchar(50) DEFAULT NULL,
  `specialization` varchar(100) DEFAULT NULL,
  `years_experience` int(11) DEFAULT 0,
  `qualification_status` enum('Pending','Qualified','Not Qualified') DEFAULT 'Pending',
  `can_handle_shs` tinyint(1) NOT NULL DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`user_id`, `username`, `password_hash`, `email`, `profile_image`, `first_name`, `last_name`, `middle_name`, `role_id`, `is_active`, `last_login`, `created_at`, `updated_at`, `prc_license_number`, `specialization`, `years_experience`, `qualification_status`, `can_handle_shs`) VALUES
(5, 'student', '$2y$10$fi2oWPQZXeoW4uE0X2rciuioiKHx5uAy0hdZYltTTb53T9c/jDuHi', 'yajiimnida@gmail.com', NULL, 'Jay', 'Nuñez', NULL, 4, 1, '2026-07-29 12:39:09', '2026-07-21 06:18:19', '2026-07-29 04:39:09', NULL, NULL, 0, 'Pending', 0),
(7, 'teacher1', '$2y$10$QFGOz5sEfqtzrqv.VOOnU.YWfE/WlHCOcDlX6N1bI4GR3QRtdr3uC', 'ASD@GMAIL.COM', NULL, 'ASD', 'ASD', 'ASD', 3, 0, '2026-07-23 16:39:14', '2026-07-22 03:46:19', '2026-07-26 10:13:25', NULL, NULL, 0, 'Pending', 0),
(9, 'admin', '$2y$10$XFfjQBFUro0h.HWyFDNOweVoCJighddN3NNSB8yaOb.Zjnm0Vb97S', 'admin@egradepro.com', 'admin_9_1785390821.png', 'System', 'Administrator', '', 1, 1, '2026-08-19 19:39:32', '2026-07-23 05:55:27', '2026-08-19 11:39:32', NULL, NULL, 0, 'Pending', 0),
(11, 'teacher2', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', 'teacher1@school.com', NULL, 'Maria', 'Santos', NULL, 3, 0, NULL, '2026-07-23 08:27:27', '2026-07-26 10:13:34', NULL, NULL, 0, 'Pending', 0),
(18, 'teacher65', '$2y$10$REuxshHzq1wegfECO8rsauXNGmwTnHUil3Noo83ME7tnkuoOlQ/qG', 'asdasdad@gmail.com', NULL, 'Francis', 'Tejada', 'T.', 3, 1, NULL, '2026-08-15 09:16:40', '2026-08-15 09:16:40', '123123', 'Filipino', 1, 'Qualified', 0),
(19, 'yohei', '$2y$10$JTWpZTnY6qu1TcZZtqkGMe/ewm5G9GJ/ci/onJRikMlbjrUw0GJ.m', 'mark.evang22@gmail.com', NULL, 'Yisoo', 'Evangelista', 'Mendoza', 3, 1, '2026-08-16 18:09:12', '2026-08-15 11:40:53', '2026-08-16 10:09:12', '654687', 'English', 3, 'Qualified', 1),
(20, 'teacherjay', '$2y$10$YnpKjkRVl7t/JqMZaqEpzOOF6/VF09fzh1bgSqxZeL.mfVHtL5BrS', 'jaynunez017@gmail.com', NULL, 'Jay', 'Nunez', 'Mendoza', 3, 1, '2026-08-19 17:54:55', '2026-08-16 08:59:32', '2026-08-19 09:54:55', '123123', 'Music', 1, 'Qualified', 0);

-- --------------------------------------------------------

--
-- Stand-in structure for view `vw_active_enrollments`
-- (See below for the actual view)
--
CREATE TABLE `vw_active_enrollments` (
`enrollment_id` int(11)
,`student_id` int(11)
,`lrn` varchar(12)
,`student_name` varchar(202)
,`grade_level` varchar(20)
,`section_name` varchar(50)
,`sy_name` varchar(50)
,`enrollment_status` enum('Pending','Approved','Rejected','Transferred','Graduated')
,`enrollment_date` date
);

-- --------------------------------------------------------

--
-- Stand-in structure for view `vw_student_grades`
-- (See below for the actual view)
--
CREATE TABLE `vw_student_grades` (
`student_id` int(11)
,`lrn` varchar(12)
,`student_name` varchar(202)
,`subject_code` varchar(20)
,`subject_name` varchar(100)
,`term` varchar(20)
,`written_work` decimal(5,2)
,`performance_task` decimal(5,2)
,`quarterly_assessment` decimal(5,2)
,`initial_grade` decimal(5,2)
,`transmuted_grade` decimal(5,2)
,`final_grade` decimal(5,2)
,`remarks` varchar(50)
,`sy_name` varchar(50)
);

-- --------------------------------------------------------

--
-- Structure for view `vw_active_enrollments`
--
DROP TABLE IF EXISTS `vw_active_enrollments`;

CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY DEFINER VIEW `vw_active_enrollments`  AS SELECT `e`.`enrollment_id` AS `enrollment_id`, `s`.`student_id` AS `student_id`, `s`.`lrn` AS `lrn`, concat(`s`.`last_name`,', ',`s`.`first_name`) AS `student_name`, `s`.`grade_level` AS `grade_level`, `sec`.`section_name` AS `section_name`, `sy`.`sy_name` AS `sy_name`, `e`.`enrollment_status` AS `enrollment_status`, `e`.`enrollment_date` AS `enrollment_date` FROM (((`enrollments` `e` join `students` `s` on(`e`.`student_id` = `s`.`student_id`)) left join `sections` `sec` on(`e`.`section_id` = `sec`.`section_id`)) join `school_years` `sy` on(`e`.`school_year_id` = `sy`.`sy_id`)) WHERE `e`.`enrollment_status` = 'Approved' AND `s`.`is_active` = 1 ;

-- --------------------------------------------------------

--
-- Structure for view `vw_student_grades`
--
DROP TABLE IF EXISTS `vw_student_grades`;

CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY DEFINER VIEW `vw_student_grades`  AS SELECT `s`.`student_id` AS `student_id`, `s`.`lrn` AS `lrn`, concat(`s`.`last_name`,', ',`s`.`first_name`) AS `student_name`, `sub`.`subject_code` AS `subject_code`, `sub`.`subject_name` AS `subject_name`, `g`.`term` AS `term`, `g`.`written_work` AS `written_work`, `g`.`performance_task` AS `performance_task`, `g`.`quarterly_assessment` AS `quarterly_assessment`, `g`.`initial_grade` AS `initial_grade`, `g`.`transmuted_grade` AS `transmuted_grade`, `g`.`final_grade` AS `final_grade`, `g`.`remarks` AS `remarks`, `sy`.`sy_name` AS `sy_name` FROM (((`grades` `g` join `students` `s` on(`g`.`student_id` = `s`.`student_id`)) join `subjects` `sub` on(`g`.`subject_code` = `sub`.`subject_code`)) join `school_years` `sy` on(`g`.`school_year_id` = `sy`.`sy_id`)) ;

--
-- Indexes for dumped tables
--

--
-- Indexes for table `activity_logs`
--
ALTER TABLE `activity_logs`
  ADD PRIMARY KEY (`log_id`),
  ADD KEY `idx_user` (`user_id`),
  ADD KEY `idx_module` (`module`),
  ADD KEY `idx_created` (`created_at`);

--
-- Indexes for table `ai_analysis`
--
ALTER TABLE `ai_analysis`
  ADD PRIMARY KEY (`analysis_id`),
  ADD KEY `school_year_id` (`school_year_id`),
  ADD KEY `idx_student` (`student_id`),
  ADD KEY `idx_risk` (`risk_level`);

--
-- Indexes for table `attendance`
--
ALTER TABLE `attendance`
  ADD PRIMARY KEY (`attendance_id`),
  ADD KEY `section_id` (`section_id`),
  ADD KEY `idx_student` (`student_id`),
  ADD KEY `idx_subject` (`subject_code`),
  ADD KEY `idx_date` (`date`);

--
-- Indexes for table `enrollments`
--
ALTER TABLE `enrollments`
  ADD PRIMARY KEY (`enrollment_id`),
  ADD UNIQUE KEY `unique_enrollment` (`student_id`,`school_year_id`),
  ADD KEY `section_id` (`section_id`),
  ADD KEY `processed_by` (`processed_by`),
  ADD KEY `idx_student` (`student_id`),
  ADD KEY `idx_sy` (`school_year_id`),
  ADD KEY `idx_status` (`enrollment_status`),
  ADD KEY `idx_enrollments_date` (`enrollment_date`);

--
-- Indexes for table `grades`
--
ALTER TABLE `grades`
  ADD PRIMARY KEY (`grade_id`),
  ADD UNIQUE KEY `unique_grade` (`student_id`,`subject_code`,`section_id`,`school_year_id`,`term`),
  ADD KEY `encoded_by` (`encoded_by`),
  ADD KEY `idx_student` (`student_id`),
  ADD KEY `idx_subject` (`subject_code`),
  ADD KEY `idx_teacher` (`teacher_id`),
  ADD KEY `idx_section` (`section_id`),
  ADD KEY `idx_sy` (`school_year_id`),
  ADD KEY `idx_grades_final` (`final_grade`),
  ADD KEY `idx_grades_remarks` (`remarks`);

--
-- Indexes for table `notifications`
--
ALTER TABLE `notifications`
  ADD PRIMARY KEY (`notification_id`),
  ADD KEY `idx_user` (`user_id`),
  ADD KEY `idx_read` (`is_read`);

--
-- Indexes for table `reports`
--
ALTER TABLE `reports`
  ADD PRIMARY KEY (`report_id`),
  ADD KEY `generated_by` (`generated_by`),
  ADD KEY `idx_type` (`report_type`),
  ADD KEY `idx_sy` (`school_year_id`);

--
-- Indexes for table `roles`
--
ALTER TABLE `roles`
  ADD PRIMARY KEY (`role_id`),
  ADD UNIQUE KEY `role_name` (`role_name`);

--
-- Indexes for table `school_years`
--
ALTER TABLE `school_years`
  ADD PRIMARY KEY (`sy_id`),
  ADD UNIQUE KEY `sy_name` (`sy_name`),
  ADD KEY `idx_active` (`is_active`);

--
-- Indexes for table `sections`
--
ALTER TABLE `sections`
  ADD PRIMARY KEY (`section_id`),
  ADD UNIQUE KEY `unique_section` (`section_name`,`academic_year`),
  ADD KEY `adviser_id` (`adviser_id`),
  ADD KEY `idx_grade` (`grade_level`),
  ADD KEY `idx_active` (`is_active`);

--
-- Indexes for table `students`
--
ALTER TABLE `students`
  ADD PRIMARY KEY (`student_id`),
  ADD UNIQUE KEY `lrn` (`lrn`),
  ADD UNIQUE KEY `unique_lrn` (`lrn`),
  ADD KEY `school_year_id` (`school_year_id`),
  ADD KEY `user_id` (`user_id`),
  ADD KEY `idx_grade` (`grade_level`),
  ADD KEY `idx_status` (`enrollment_status`),
  ADD KEY `idx_section` (`section_id`),
  ADD KEY `idx_students_grade` (`grade_level`),
  ADD KEY `idx_students_name` (`last_name`,`first_name`);

--
-- Indexes for table `subjects`
--
ALTER TABLE `subjects`
  ADD PRIMARY KEY (`subject_code`),
  ADD KEY `idx_grade` (`grade_level`),
  ADD KEY `idx_active` (`is_active`);

--
-- Indexes for table `system_settings`
--
ALTER TABLE `system_settings`
  ADD PRIMARY KEY (`setting_id`),
  ADD UNIQUE KEY `setting_key` (`setting_key`);

--
-- Indexes for table `teacher_subjects`
--
ALTER TABLE `teacher_subjects`
  ADD PRIMARY KEY (`ts_id`),
  ADD UNIQUE KEY `unique_teacher_subject` (`teacher_id`,`subject_code`,`section_id`,`school_year_id`),
  ADD KEY `subject_code` (`subject_code`),
  ADD KEY `section_id` (`section_id`),
  ADD KEY `school_year_id` (`school_year_id`);

--
-- Indexes for table `teacher_subject_assignments`
--
ALTER TABLE `teacher_subject_assignments`
  ADD PRIMARY KEY (`assignment_id`),
  ADD UNIQUE KEY `unique_teacher_subject` (`teacher_id`,`subject_id`,`school_year`,`section`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`user_id`),
  ADD UNIQUE KEY `username` (`username`),
  ADD UNIQUE KEY `email` (`email`),
  ADD KEY `idx_role` (`role_id`),
  ADD KEY `idx_active` (`is_active`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `activity_logs`
--
ALTER TABLE `activity_logs`
  MODIFY `log_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=56;

--
-- AUTO_INCREMENT for table `ai_analysis`
--
ALTER TABLE `ai_analysis`
  MODIFY `analysis_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `attendance`
--
ALTER TABLE `attendance`
  MODIFY `attendance_id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `enrollments`
--
ALTER TABLE `enrollments`
  MODIFY `enrollment_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=20;

--
-- AUTO_INCREMENT for table `grades`
--
ALTER TABLE `grades`
  MODIFY `grade_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `notifications`
--
ALTER TABLE `notifications`
  MODIFY `notification_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=21;

--
-- AUTO_INCREMENT for table `reports`
--
ALTER TABLE `reports`
  MODIFY `report_id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `roles`
--
ALTER TABLE `roles`
  MODIFY `role_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT for table `school_years`
--
ALTER TABLE `school_years`
  MODIFY `sy_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `sections`
--
ALTER TABLE `sections`
  MODIFY `section_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=103;

--
-- AUTO_INCREMENT for table `students`
--
ALTER TABLE `students`
  MODIFY `student_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=22;

--
-- AUTO_INCREMENT for table `system_settings`
--
ALTER TABLE `system_settings`
  MODIFY `setting_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=16;

--
-- AUTO_INCREMENT for table `teacher_subjects`
--
ALTER TABLE `teacher_subjects`
  MODIFY `ts_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=31;

--
-- AUTO_INCREMENT for table `teacher_subject_assignments`
--
ALTER TABLE `teacher_subject_assignments`
  MODIFY `assignment_id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `user_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=21;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `activity_logs`
--
ALTER TABLE `activity_logs`
  ADD CONSTRAINT `activity_logs_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`user_id`) ON DELETE SET NULL;

--
-- Constraints for table `ai_analysis`
--
ALTER TABLE `ai_analysis`
  ADD CONSTRAINT `ai_analysis_ibfk_1` FOREIGN KEY (`student_id`) REFERENCES `students` (`student_id`) ON DELETE CASCADE,
  ADD CONSTRAINT `ai_analysis_ibfk_2` FOREIGN KEY (`school_year_id`) REFERENCES `school_years` (`sy_id`) ON DELETE CASCADE;

--
-- Constraints for table `attendance`
--
ALTER TABLE `attendance`
  ADD CONSTRAINT `attendance_ibfk_1` FOREIGN KEY (`student_id`) REFERENCES `students` (`student_id`) ON DELETE CASCADE,
  ADD CONSTRAINT `attendance_ibfk_2` FOREIGN KEY (`subject_code`) REFERENCES `subjects` (`subject_code`) ON DELETE CASCADE,
  ADD CONSTRAINT `attendance_ibfk_3` FOREIGN KEY (`section_id`) REFERENCES `sections` (`section_id`) ON DELETE CASCADE;

--
-- Constraints for table `enrollments`
--
ALTER TABLE `enrollments`
  ADD CONSTRAINT `enrollments_ibfk_1` FOREIGN KEY (`student_id`) REFERENCES `students` (`student_id`) ON DELETE CASCADE,
  ADD CONSTRAINT `enrollments_ibfk_2` FOREIGN KEY (`school_year_id`) REFERENCES `school_years` (`sy_id`) ON DELETE CASCADE,
  ADD CONSTRAINT `enrollments_ibfk_3` FOREIGN KEY (`section_id`) REFERENCES `sections` (`section_id`) ON DELETE SET NULL,
  ADD CONSTRAINT `enrollments_ibfk_4` FOREIGN KEY (`processed_by`) REFERENCES `users` (`user_id`) ON DELETE SET NULL;

--
-- Constraints for table `grades`
--
ALTER TABLE `grades`
  ADD CONSTRAINT `grades_ibfk_1` FOREIGN KEY (`student_id`) REFERENCES `students` (`student_id`) ON DELETE CASCADE,
  ADD CONSTRAINT `grades_ibfk_2` FOREIGN KEY (`subject_code`) REFERENCES `subjects` (`subject_code`) ON DELETE CASCADE,
  ADD CONSTRAINT `grades_ibfk_3` FOREIGN KEY (`teacher_id`) REFERENCES `users` (`user_id`) ON DELETE CASCADE,
  ADD CONSTRAINT `grades_ibfk_4` FOREIGN KEY (`section_id`) REFERENCES `sections` (`section_id`) ON DELETE CASCADE,
  ADD CONSTRAINT `grades_ibfk_5` FOREIGN KEY (`school_year_id`) REFERENCES `school_years` (`sy_id`) ON DELETE CASCADE,
  ADD CONSTRAINT `grades_ibfk_6` FOREIGN KEY (`encoded_by`) REFERENCES `users` (`user_id`) ON DELETE SET NULL;

--
-- Constraints for table `notifications`
--
ALTER TABLE `notifications`
  ADD CONSTRAINT `notifications_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`user_id`) ON DELETE CASCADE;

--
-- Constraints for table `reports`
--
ALTER TABLE `reports`
  ADD CONSTRAINT `reports_ibfk_1` FOREIGN KEY (`school_year_id`) REFERENCES `school_years` (`sy_id`) ON DELETE CASCADE,
  ADD CONSTRAINT `reports_ibfk_2` FOREIGN KEY (`generated_by`) REFERENCES `users` (`user_id`) ON DELETE CASCADE;

--
-- Constraints for table `sections`
--
ALTER TABLE `sections`
  ADD CONSTRAINT `sections_ibfk_1` FOREIGN KEY (`adviser_id`) REFERENCES `users` (`user_id`) ON DELETE SET NULL;

--
-- Constraints for table `students`
--
ALTER TABLE `students`
  ADD CONSTRAINT `students_ibfk_1` FOREIGN KEY (`section_id`) REFERENCES `sections` (`section_id`) ON DELETE SET NULL,
  ADD CONSTRAINT `students_ibfk_2` FOREIGN KEY (`school_year_id`) REFERENCES `school_years` (`sy_id`) ON DELETE SET NULL,
  ADD CONSTRAINT `students_ibfk_3` FOREIGN KEY (`user_id`) REFERENCES `users` (`user_id`) ON DELETE SET NULL;

--
-- Constraints for table `teacher_subjects`
--
ALTER TABLE `teacher_subjects`
  ADD CONSTRAINT `teacher_subjects_ibfk_1` FOREIGN KEY (`teacher_id`) REFERENCES `users` (`user_id`) ON DELETE CASCADE,
  ADD CONSTRAINT `teacher_subjects_ibfk_2` FOREIGN KEY (`subject_code`) REFERENCES `subjects` (`subject_code`) ON DELETE CASCADE,
  ADD CONSTRAINT `teacher_subjects_ibfk_3` FOREIGN KEY (`section_id`) REFERENCES `sections` (`section_id`) ON DELETE CASCADE,
  ADD CONSTRAINT `teacher_subjects_ibfk_4` FOREIGN KEY (`school_year_id`) REFERENCES `school_years` (`sy_id`) ON DELETE CASCADE;

--
-- Constraints for table `users`
--
ALTER TABLE `users`
  ADD CONSTRAINT `users_ibfk_1` FOREIGN KEY (`role_id`) REFERENCES `roles` (`role_id`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
