-- ================================================================
-- Clean Database Backup - Only Accounts Created/Updated in This Session
-- Generated: 2026-11-11
-- Target DB: kp_system_parking
--
-- WARNING: This script TRUNCATES all data tables and inserts only
-- the 4 accounts that were created/password-reset during this session.
-- ================================================================

SET FOREIGN_KEY_CHECKS = 0;

-- Clean all data tables
TRUNCATE TABLE parking_usage;
TRUNCATE TABLE parking_submissions;
TRUNCATE TABLE parking_quota_management;
TRUNCATE TABLE vehicles;
TRUNCATE TABLE customers;
TRUNCATE TABLE users;

SET FOREIGN_KEY_CHECKS = 1;

-- ================================================================
-- Seed accounts (passwords in plaintext for reference):
--   admin_system   / admin123
--   pandukaryawan  / password
--   pandukaryawan1 / password
--   pandumanager   / password
-- ================================================================

INSERT INTO users (id, username, password, full_name, email, role, is_active, created_at, updated_at) VALUES
(5,  'pandukaryawan',  '$2y$12$127jqCxSV8KddktzVNFuLuP/wLF4dmxe7ZUT7XRumxftgztEQ.5By', 'Sajiwa P.',            'pandukaryawan@gmail.com',  'employee',          1, NOW(), NOW()),
(6,  'pandumanager',   '$2y$12$127jqCxSV8KddktzVNFuLuP/wLF4dmxe7ZUT7XRumxftgztEQ.5By', 'Manager',              'pandumanager@gmail.co',    'operation_manager', 1, NOW(), NOW()),
(9,  'pandukaryawan1', '$2y$12$127jqCxSV8KddktzVNFuLuP/wLF4dmxe7ZUT7XRumxftgztEQ.5By', 'pandukaryawan1',       'pandukaryawan1@gmail.com', 'employee',          1, NOW(), NOW()),
(17, 'admin_system',   '$2y$12$tEalA0T9176HtNn6R2pbMeSOydW00l9L0bpJbE1XzwmgOd2rCIvAy', 'System Administrator', 'admin@parkingsystem.com',  'admin',             1, NOW(), NOW());
