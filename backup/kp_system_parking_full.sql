-- MySQL dump 10.13  Distrib 8.4.13, for macos26.6 (arm64)
--
-- Host: localhost    Database: kp_system_parking
-- ------------------------------------------------------
-- Server version	26.10.0
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;

--
-- Current Database: `kp_system_parking`
--

/*!40000 DROP DATABASE IF EXISTS `kp_system_parking`*/;

CREATE DATABASE /*!32312 IF NOT EXISTS*/ `kp_system_parking` /*!40100 DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci */ /*!80016 DEFAULT ENCRYPTION='N' */;

USE `kp_system_parking`;

--
-- Table structure for table `customers`
--

DROP TABLE IF EXISTS `customers`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `customers` (
  `id` int NOT NULL AUTO_INCREMENT,
  `nik` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL,
  `full_name` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `phone` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL,
  `email` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL,
  `address` text CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci,
  `company` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` datetime DEFAULT NULL,
  `created_by` int DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=13 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `customers`
--

INSERT INTO `customers` VALUES (5,'1111111111111111','Pandu sajiwa karyawan','111111111111','pandukaryawan@gmail.com','PT Cinta dia','PT Cinta dia','2025-12-01 17:39:11','2025-12-02 07:39:11',5);
INSERT INTO `customers` VALUES (10,'1234567891011121','Sajiwa P.',NULL,NULL,NULL,'Unknown','2026-12-20 04:33:39','2026-12-20 11:33:39',5);
INSERT INTO `customers` VALUES (12,'1234567891011122','Erfan Fathoni',NULL,NULL,NULL,'Unknown','2026-12-20 04:46:36','2026-12-20 11:46:36',23);

--
-- Table structure for table `migrations`
--

DROP TABLE IF EXISTS `migrations`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `migrations` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `version` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `class` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `group` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `namespace` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `time` int NOT NULL,
  `batch` int unsigned NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `migrations`
--


--
-- Table structure for table `parking_quota_management`
--

DROP TABLE IF EXISTS `parking_quota_management`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `parking_quota_management` (
  `id` int NOT NULL AUTO_INCREMENT,
  `month_year` varchar(7) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `total_quota` int NOT NULL,
  `used_quota` int DEFAULT '0',
  `created_by` int NOT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  KEY `created_by` (`created_by`),
  CONSTRAINT `parking_quota_management_ibfk_1` FOREIGN KEY (`created_by`) REFERENCES `users` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `parking_quota_management`
--

INSERT INTO `parking_quota_management` VALUES (5,'2026-06',999999,23,7,'2026-06-27 16:13:26','2026-06-27 22:10:16');
INSERT INTO `parking_quota_management` VALUES (6,'2026-12',999999,2,17,'2026-12-20 12:25:05','2026-12-20 12:53:07');

--
-- Table structure for table `parking_submissions`
--

DROP TABLE IF EXISTS `parking_submissions`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `parking_submissions` (
  `id` int NOT NULL AUTO_INCREMENT,
  `submission_code` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `customer_id` int NOT NULL,
  `vehicle_id` int NOT NULL,
  `submitted_by` int NOT NULL,
  `submission_date` date NOT NULL,
  `duration_days` int NOT NULL,
  `purpose` text CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `id_card_image` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL,
  `vehicle_image` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL,
  `supporting_doc_image` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL,
  `operation_manager_approval` enum('pending','approved','rejected') CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT 'pending',
  `operation_manager_id` int DEFAULT NULL,
  `operation_manager_notes` text CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci,
  `operation_manager_approval_date` datetime DEFAULT NULL,
  `parking_dept_approval` enum('pending','approved','rejected') CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT 'pending',
  `parking_dept_id` int DEFAULT NULL,
  `parking_dept_notes` text CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci,
  `parking_dept_approval_date` datetime DEFAULT NULL,
  `quota_given` int DEFAULT NULL,
  `status` enum('draft','submitted','under_review','approved','rejected','completed') CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT 'draft',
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
) ENGINE=InnoDB AUTO_INCREMENT=19 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `parking_submissions`
--

INSERT INTO `parking_submissions` VALUES (8,'FP202512028263',5,6,5,'2025-12-02',1,'untuk ngeroom','1764661620_3550a9e14d6b4d61bbcb.jpg','1764661620_0a56cb179d02ee468092.png','1764661620_86b5c7c979075d05899f.png','rejected',6,'Kurang Tiket','2026-06-27 13:25:59','pending',NULL,NULL,NULL,NULL,'rejected','2025-12-01 17:47:00','2026-06-26 23:25:59');
INSERT INTO `parking_submissions` VALUES (14,'FP202612204025',10,12,5,'2026-12-20',4,'Outing / Gathering',NULL,NULL,'1797766419_4fe7eb0bf3fa91425188.png','approved',14,NULL,'2026-12-20 11:35:43','approved',17,'tidak sesuai','2026-12-20 12:25:05',1,'approved','2026-12-20 04:33:39','2026-12-20 05:25:05');
INSERT INTO `parking_submissions` VALUES (15,'FP202612205046',12,13,23,'2026-12-20',1,'Meeting',NULL,NULL,'1797767196_f7e17bf21a28e000b3e0.png','approved',14,NULL,'2026-12-20 11:47:06','rejected',17,'TEST','2026-12-20 12:25:22',NULL,'rejected','2026-12-20 04:46:36','2026-12-20 05:25:22');
INSERT INTO `parking_submissions` VALUES (16,'FP202612209509',10,12,5,'2026-12-20',5,'test',NULL,NULL,'1797769603_c42e48e56e6de49047f9.png','rejected',14,'TOLAK','2026-12-20 12:37:10','pending',NULL,NULL,NULL,NULL,'rejected','2026-12-20 05:26:43','2026-12-20 05:37:10');
INSERT INTO `parking_submissions` VALUES (17,'FP202612205737',10,14,5,'2026-12-20',10,'TESTING',NULL,NULL,'1797769761_9a129d723e2deed27ef3.png','approved',14,NULL,'2026-12-20 12:37:03','approved',17,NULL,'2026-12-20 19:53:07',1,'approved','2026-12-20 05:29:21','2026-12-20 12:53:07');
INSERT INTO `parking_submissions` VALUES (18,'FP202612203949',10,15,5,'2026-12-20',11,'testing',NULL,NULL,'1797771096_d86525d6a0189341f024.png','rejected',14,'SCAM','2026-12-20 19:53:57','pending',NULL,NULL,NULL,NULL,'rejected','2026-12-20 12:51:36','2026-12-20 12:53:57');

--
-- Table structure for table `parking_usage`
--

DROP TABLE IF EXISTS `parking_usage`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `parking_usage` (
  `id` int NOT NULL AUTO_INCREMENT,
  `submission_id` int NOT NULL,
  `usage_date` date NOT NULL,
  `notes` text CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` datetime DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `submission_id` (`submission_id`),
  CONSTRAINT `parking_usage_ibfk_1` FOREIGN KEY (`submission_id`) REFERENCES `parking_submissions` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `parking_usage`
--


--
-- Table structure for table `settings`
--

DROP TABLE IF EXISTS `settings`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `settings` (
  `key` varchar(100) NOT NULL,
  `value` varchar(255) NOT NULL,
  `updated_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`key`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `settings`
--

INSERT INTO `settings` VALUES ('employee_monthly_quota','3','2026-12-20 11:39:32');

--
-- Table structure for table `users`
--

DROP TABLE IF EXISTS `users`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `users` (
  `id` int NOT NULL AUTO_INCREMENT,
  `username` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `password` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `full_name` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `email` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL,
  `role` enum('admin','employee','operation_manager') COLLATE utf8mb4_general_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `is_active` tinyint(1) DEFAULT '1',
  `updated_at` datetime DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `username` (`username`)
) ENGINE=InnoDB AUTO_INCREMENT=24 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `users`
--

INSERT INTO `users` VALUES (5,'pandukaryawan','$2y$12$127jqCxSV8KddktzVNFuLuP/wLF4dmxe7ZUT7XRumxftgztEQ.5By','Sajiwa P.','pandukaryawan@gmail.com','employee','2025-11-30 09:15:05',1,'2025-11-30 16:15:05');
INSERT INTO `users` VALUES (6,'pandumanager','$2y$12$127jqCxSV8KddktzVNFuLuP/wLF4dmxe7ZUT7XRumxftgztEQ.5By','Manager','pandumanager@gmail.co','operation_manager','2025-11-30 09:15:39',1,'2025-11-30 16:15:39');
INSERT INTO `users` VALUES (7,'dept_parking','$2y$12$ofBKYgO1dVzqf7L7UGSEjuAxAYZKQxSlBVOIf59QIg3Z8hme8apLm','Pandu Sajiwa','departementparking@freeking.com','admin','2025-11-30 09:15:56',1,'2026-11-11 15:06:05');
INSERT INTO `users` VALUES (14,'pandu_mgr','$2y$12$127jqCxSV8KddktzVNFuLuP/wLF4dmxe7ZUT7XRumxftgztEQ.5By','Manager Full Name','manager@example.com','operation_manager','2026-06-27 04:42:36',1,NULL);
INSERT INTO `users` VALUES (17,'admin_system','$2y$12$tEalA0T9176HtNn6R2pbMeSOydW00l9L0bpJbE1XzwmgOd2rCIvAy','System Administrator','admin@parkingsystem.com','admin','2026-11-11 14:42:00',1,'2026-11-11 21:42:00');
INSERT INTO `users` VALUES (23,'erfanfathoni','$2y$12$A6R7LNN..FgI5oNUMfc9ge4LdHnqXy.AGFMfgObmtKgzbbzCDXIva','Erfan Fathoni','','employee','2026-12-20 04:44:55',1,'2026-12-20 11:44:55');

--
-- Table structure for table `vehicles`
--

DROP TABLE IF EXISTS `vehicles`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `vehicles` (
  `id` int NOT NULL AUTO_INCREMENT,
  `license_plate` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `vehicle_type` enum('car','motorcycle','truck') CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `brand` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL,
  `model` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL,
  `color` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL,
  `created_by` int DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `unique_plate_per_user` (`license_plate`,`created_by`)
) ENGINE=InnoDB AUTO_INCREMENT=16 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `vehicles`
--

INSERT INTO `vehicles` VALUES (6,'AE69EK','car','Mercedes Bens 69 Keren','Jeep','Pink',5);
INSERT INTO `vehicles` VALUES (12,'E 6606 ZG','motorcycle','Honda','Vario 125','Grey',5);
INSERT INTO `vehicles` VALUES (13,'E 12 FAN','motorcycle','Honda','Vario 125','Red Black',23);
INSERT INTO `vehicles` VALUES (14,'B 7123 PP','car','Toyota','Avanza','Blue',5);
INSERT INTO `vehicles` VALUES (15,'B 1 RU','car','Lamborghini','Aventador','Red',5);

--
-- Dumping events for database 'kp_system_parking'
--

--
-- Dumping routines for database 'kp_system_parking'
--
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-12-20 21:29:16
