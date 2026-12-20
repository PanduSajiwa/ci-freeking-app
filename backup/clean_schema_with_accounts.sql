-- ================================================================
-- Portable schema + seed accounts for kp_system_parking
-- Generated: 2026-11-11
--
-- Target: fresh MySQL/MariaDB on another machine.
-- Usage:
--   mysql -u root -e "CREATE DATABASE IF NOT EXISTS kp_system_parking CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci;"
--   mysql -u root kp_system_parking < clean_schema_with_accounts.sql
-- ================================================================

SET NAMES utf8mb4;
SET FOREIGN_KEY_CHECKS = 0;
SET UNIQUE_CHECKS = 0;
SET SQL_MODE = 'NO_AUTO_VALUE_ON_ZERO';

-- ---------------- Schema ----------------

DROP TABLE IF EXISTS `parking_usage`;
DROP TABLE IF EXISTS `parking_submissions`;
DROP TABLE IF EXISTS `parking_quota_management`;
DROP TABLE IF EXISTS `vehicles`;
DROP TABLE IF EXISTS `customers`;
DROP TABLE IF EXISTS `migrations`;
DROP TABLE IF EXISTS `settings`;
DROP TABLE IF EXISTS `users`;

CREATE TABLE `users` (
  `id` int NOT NULL AUTO_INCREMENT,
  `username` varchar(50) NOT NULL,
  `password` varchar(255) NOT NULL,
  `full_name` varchar(100) NOT NULL,
  `email` varchar(100) DEFAULT NULL,
  `role` enum('admin','employee','operation_manager','parking_dept') NOT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `is_active` tinyint(1) DEFAULT '1',
  `updated_at` datetime DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `username` (`username`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

CREATE TABLE `customers` (
  `id` int NOT NULL AUTO_INCREMENT,
  `nik` varchar(20) DEFAULT NULL,
  `full_name` varchar(100) NOT NULL,
  `phone` varchar(20) DEFAULT NULL,
  `email` varchar(100) DEFAULT NULL,
  `address` text,
  `company` varchar(100) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` datetime DEFAULT NULL,
  `created_by` int DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

CREATE TABLE `vehicles` (
  `id` int NOT NULL AUTO_INCREMENT,
  `license_plate` varchar(20) NOT NULL,
  `vehicle_type` enum('car','motorcycle','truck') NOT NULL,
  `brand` varchar(50) DEFAULT NULL,
  `model` varchar(50) DEFAULT NULL,
  `color` varchar(30) DEFAULT NULL,
  `created_by` int DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `unique_plate_per_user` (`license_plate`,`created_by`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

CREATE TABLE `migrations` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `version` varchar(255) NOT NULL,
  `class` varchar(255) NOT NULL,
  `group` varchar(255) NOT NULL,
  `namespace` varchar(255) NOT NULL,
  `time` int NOT NULL,
  `batch` int unsigned NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

CREATE TABLE `parking_quota_management` (
  `id` int NOT NULL AUTO_INCREMENT,
  `month_year` varchar(7) NOT NULL,
  `total_quota` int NOT NULL,
  `used_quota` int DEFAULT '0',
  `created_by` int NOT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  KEY `created_by` (`created_by`),
  CONSTRAINT `parking_quota_management_ibfk_1` FOREIGN KEY (`created_by`) REFERENCES `users` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

CREATE TABLE `parking_submissions` (
  `id` int NOT NULL AUTO_INCREMENT,
  `submission_code` varchar(20) NOT NULL,
  `customer_id` int NOT NULL,
  `vehicle_id` int NOT NULL,
  `submitted_by` int NOT NULL,
  `submission_date` date NOT NULL,
  `duration_days` int NOT NULL,
  `purpose` text NOT NULL,
  `id_card_image` varchar(255) DEFAULT NULL,
  `vehicle_image` varchar(255) DEFAULT NULL,
  `supporting_doc_image` varchar(255) DEFAULT NULL,
  `operation_manager_approval` enum('pending','approved','rejected') DEFAULT 'pending',
  `operation_manager_id` int DEFAULT NULL,
  `operation_manager_notes` text,
  `operation_manager_approval_date` datetime DEFAULT NULL,
  `parking_dept_approval` enum('pending','approved','rejected') DEFAULT 'pending',
  `parking_dept_id` int DEFAULT NULL,
  `parking_dept_notes` text,
  `parking_dept_approval_date` datetime DEFAULT NULL,
  `quota_given` int DEFAULT NULL,
  `status` enum('draft','submitted','under_review','approved','rejected','completed') DEFAULT 'draft',
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `submission_code` (`submission_code`),
  KEY `customer_id` (`customer_id`),
  KEY `vehicle_id` (`vehicle_id`),
  KEY `submitted_by` (`submitted_by`),
  KEY `operation_manager_id` (`operation_manager_id`),
  KEY `parking_dept_id` (`parking_dept_id`),
  CONSTRAINT `parking_submissions_ibfk_4` FOREIGN KEY (`operation_manager_id`) REFERENCES `users` (`id`),
  CONSTRAINT `parking_submissions_ibfk_5` FOREIGN KEY (`parking_dept_id`) REFERENCES `users` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

CREATE TABLE `parking_usage` (
  `id` int NOT NULL AUTO_INCREMENT,
  `submission_id` int NOT NULL,
  `usage_date` date NOT NULL,
  `notes` text,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` datetime DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `submission_id` (`submission_id`),
  CONSTRAINT `parking_usage_ibfk_1` FOREIGN KEY (`submission_id`) REFERENCES `parking_submissions` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

CREATE TABLE `settings` (
  `key` varchar(100) NOT NULL,
  `value` varchar(255) NOT NULL,
  `updated_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`key`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

INSERT INTO `settings` (`key`, `value`) VALUES
('employee_monthly_quota', '3');

-- ---------------- Seed accounts ----------------
-- Plaintext credentials for reference:
--   admin_system   / admin123
--   pandukaryawan  / password
--   pandukaryawan1 / password
--   pandumanager   / password

INSERT INTO `users` (`id`, `username`, `password`, `full_name`, `email`, `role`, `is_active`, `created_at`, `updated_at`) VALUES
(5,  'pandukaryawan',  '$2y$12$127jqCxSV8KddktzVNFuLuP/wLF4dmxe7ZUT7XRumxftgztEQ.5By', 'Sajiwa P.',            'pandukaryawan@gmail.com',  'employee',          1, NOW(), NOW()),
(6,  'pandumanager',   '$2y$12$127jqCxSV8KddktzVNFuLuP/wLF4dmxe7ZUT7XRumxftgztEQ.5By', 'Manager',              'pandumanager@gmail.co',    'operation_manager', 1, NOW(), NOW()),
(9,  'pandukaryawan1', '$2y$12$127jqCxSV8KddktzVNFuLuP/wLF4dmxe7ZUT7XRumxftgztEQ.5By', 'pandukaryawan1',       'pandukaryawan1@gmail.com', 'employee',          1, NOW(), NOW()),
(17, 'admin_system',   '$2y$12$tEalA0T9176HtNn6R2pbMeSOydW00l9L0bpJbE1XzwmgOd2rCIvAy', 'System Administrator', 'admin@parkingsystem.com',  'admin',             1, NOW(), NOW());

SET FOREIGN_KEY_CHECKS = 1;
SET UNIQUE_CHECKS = 1;
