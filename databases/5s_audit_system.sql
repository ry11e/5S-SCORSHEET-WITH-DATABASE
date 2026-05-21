-- --------------------------------------------------------
-- Host:                         localhost
-- Server version:               10.4.32-MariaDB - mariadb.org binary distribution
-- Server OS:                    Win64
-- HeidiSQL Version:             12.17.0.7270
-- --------------------------------------------------------

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET NAMES utf8 */;
/*!50503 SET NAMES utf8mb4 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;


-- Dumping database structure for 5s_audit_system 05-19-26
CREATE DATABASE IF NOT EXISTS `5s_audit_system 05-19-26` /*!40100 DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci */;
USE `5s_audit_system 05-19-26`;

-- Dumping structure for table 5s_audit_system 05-19-26.action_plan_items
CREATE TABLE IF NOT EXISTS `action_plan_items` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `audit_session_id` int(11) NOT NULL,
  `quarter` varchar(50) DEFAULT NULL,
  `ref_criteria` varchar(50) DEFAULT NULL,
  `description` text DEFAULT NULL,
  `findings` int(11) DEFAULT 0,
  `target_date` date DEFAULT NULL,
  `status` enum('open','closed') DEFAULT 'open',
  `for_action` varchar(100) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `deleted_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table 5s_audit_system 05-19-26.action_plan_items: ~0 rows (approximately)

-- Dumping structure for table 5s_audit_system 05-19-26.audit_photos
CREATE TABLE IF NOT EXISTS `audit_photos` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `audit_session_id` int(11) NOT NULL,
  `quarter` int(11) NOT NULL,
  `question_id` varchar(20) NOT NULL,
  `file_name` varchar(255) NOT NULL,
  `file_path` varchar(500) NOT NULL,
  `file_size` int(11) DEFAULT NULL,
  `uploaded_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `deleted_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table 5s_audit_system 05-19-26.audit_photos: ~0 rows (approximately)

-- Dumping structure for table 5s_audit_system 05-19-26.audit_remarks
CREATE TABLE IF NOT EXISTS `audit_remarks` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `audit_session_id` int(11) NOT NULL,
  `remarks` text DEFAULT NULL,
  `signature` varchar(255) DEFAULT NULL,
  `signature_date` date DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `deleted_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table 5s_audit_system 05-19-26.audit_remarks: ~0 rows (approximately)

-- Dumping structure for table 5s_audit_system 05-19-26.audit_scores
CREATE TABLE IF NOT EXISTS `audit_scores` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `audit_session_id` int(11) NOT NULL,
  `quarter` int(11) NOT NULL,
  `question_id` varchar(20) NOT NULL,
  `score` int(11) DEFAULT 0,
  `findings` int(11) DEFAULT 0,
  `comment` text DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `deleted_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table 5s_audit_system 05-19-26.audit_scores: ~0 rows (approximately)

-- Dumping structure for table 5s_audit_system 05-19-26.audit_sessions
CREATE TABLE IF NOT EXISTS `audit_sessions` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `year` int(11) DEFAULT NULL,
  `quarter` int(11) DEFAULT NULL,
  `office_id` int(11) DEFAULT NULL,
  `auditor_id` int(11) DEFAULT NULL,
  `observer_id` int(11) DEFAULT NULL,
  `user_id` int(11) DEFAULT NULL,
  `site_name` varchar(255) DEFAULT NULL,
  `auditor_name` varchar(255) DEFAULT NULL,
  `observer_name` varchar(255) DEFAULT NULL,
  `audit_date` date DEFAULT NULL,
  `status` enum('draft','in_progress','completed') DEFAULT 'draft',
  `completed_at` timestamp NULL DEFAULT NULL,
  `started_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `deleted_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table 5s_audit_system 05-19-26.audit_sessions: ~0 rows (approximately)

-- Dumping structure for table 5s_audit_system 05-19-26.observers
CREATE TABLE IF NOT EXISTS `observers` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `name` varchar(50) NOT NULL DEFAULT '',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `deleted_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- Dumping data for table 5s_audit_system 05-19-26.observers: ~0 rows (approximately)

-- Dumping structure for table 5s_audit_system 05-19-26.offices
CREATE TABLE IF NOT EXISTS `offices` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `office_code` int(20) NOT NULL,
  `office_name` varchar(100) NOT NULL DEFAULT '',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `deleted_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- Dumping data for table 5s_audit_system 05-19-26.offices: ~0 rows (approximately)

-- Dumping structure for table 5s_audit_system 05-19-26.session_auditor
CREATE TABLE IF NOT EXISTS `session_auditor` (
  `id` int(10) NOT NULL AUTO_INCREMENT,
  `session_id` int(100) NOT NULL,
  `user_id` int(255) NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `deleted_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- Dumping data for table 5s_audit_system 05-19-26.session_auditor: ~0 rows (approximately)

-- Dumping structure for table 5s_audit_system 05-19-26.session_observer
CREATE TABLE IF NOT EXISTS `session_observer` (
  `id` int(10) NOT NULL AUTO_INCREMENT,
  `session_id` int(100) NOT NULL,
  `observer_id` int(255) NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `deleted_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- Dumping data for table 5s_audit_system 05-19-26.session_observer: ~0 rows (approximately)

-- Dumping structure for table 5s_audit_system 05-19-26.users
CREATE TABLE IF NOT EXISTS `users` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `first_name` varchar(100) DEFAULT NULL,
  `last_name` varchar(100) DEFAULT NULL,
  `middle_name` varchar(100) DEFAULT NULL,
  `username` varchar(100) NOT NULL,
  `email` varchar(255) NOT NULL,
  `password` varchar(255) NOT NULL,
  `full_name` varchar(255) DEFAULT NULL,
  `role` enum('admin','auditor','viewer') DEFAULT 'auditor',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `deleted_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `username_unique` (`username`),
  UNIQUE KEY `email_unique` (`email`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table 5s_audit_system 05-19-26.users: ~0 rows (approximately)
INSERT INTO `users` (`id`, `first_name`, `last_name`, `middle_name`, `username`, `email`, `password`, `full_name`, `role`, `created_at`, `updated_at`, `deleted_at`) VALUES
	(1, NULL, NULL, NULL, 'admin', 'admin@example.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', 'Administrator', 'admin', '2026-04-30 11:13:23', '2026-04-30 11:13:23', NULL);

/*!40103 SET TIME_ZONE=IFNULL(@OLD_TIME_ZONE, 'system') */;
/*!40101 SET SQL_MODE=IFNULL(@OLD_SQL_MODE, '') */;
/*!40014 SET FOREIGN_KEY_CHECKS=IFNULL(@OLD_FOREIGN_KEY_CHECKS, 1) */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40111 SET SQL_NOTES=IFNULL(@OLD_SQL_NOTES, 1) */;
