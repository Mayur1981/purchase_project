CREATE DATABASE  IF NOT EXISTS `purchase_enquiry_db` /*!40100 DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci */ /*!80016 DEFAULT ENCRYPTION='N' */;
USE `purchase_enquiry_db`;
-- MySQL dump 10.13  Distrib 8.4.11, for Win64 (x86_64)
--
-- Host: localhost    Database: purchase_enquiry_db
-- ------------------------------------------------------
-- Server version	8.4.11

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!50503 SET NAMES utf8 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;

--
-- Table structure for table `chairman_final_rates`
--

DROP TABLE IF EXISTS `chairman_final_rates`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `chairman_final_rates` (
  `final_rate_id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `meeting_id` bigint unsigned NOT NULL,
  `enquiry_id` bigint unsigned NOT NULL,
  `supplier_id` bigint unsigned NOT NULL,
  `enquiry_item_id` bigint unsigned NOT NULL,
  `final_rate` decimal(18,6) NOT NULL,
  `final_quantity` decimal(18,3) NOT NULL,
  `final_amount` decimal(65,3) GENERATED ALWAYS AS ((`final_rate` * `final_quantity`)) STORED,
  `difference_amount` decimal(65,3) DEFAULT NULL,
  `discount_level` enum('RATE_WISE','ITEM_AMOUNT_WISE','TOTAL_AMOUNT_WISE') COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `item_discount_type` enum('FIXED','PERCENTAGE') COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `item_discount_value` decimal(18,3) DEFAULT NULL,
  `created_by` bigint unsigned NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`final_rate_id`),
  UNIQUE KEY `uq_chairman_final_rate` (`meeting_id`,`enquiry_id`,`supplier_id`,`enquiry_item_id`),
  KEY `idx_cfr_meeting` (`meeting_id`),
  KEY `idx_cfr_enquiry` (`enquiry_id`),
  KEY `idx_cfr_supplier` (`supplier_id`),
  KEY `idx_cfr_item` (`enquiry_item_id`),
  KEY `fk_cfr_created_by` (`created_by`),
  CONSTRAINT `fk_cfr_created_by` FOREIGN KEY (`created_by`) REFERENCES `users` (`user_id`) ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT `fk_cfr_enquiry` FOREIGN KEY (`enquiry_id`) REFERENCES `purchase_enquiries` (`enquiry_id`) ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT `fk_cfr_item` FOREIGN KEY (`enquiry_item_id`) REFERENCES `enquiry_items` (`enquiry_item_id`) ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT `fk_cfr_meeting` FOREIGN KEY (`meeting_id`) REFERENCES `purchase_meetings` (`meeting_id`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `fk_cfr_supplier` FOREIGN KEY (`supplier_id`) REFERENCES `suppliers` (`supplier_id`) ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=9 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `chairman_final_rates`
--

LOCK TABLES `chairman_final_rates` WRITE;
/*!40000 ALTER TABLE `chairman_final_rates` DISABLE KEYS */;
INSERT INTO `chairman_final_rates` (`final_rate_id`, `meeting_id`, `enquiry_id`, `supplier_id`, `enquiry_item_id`, `final_rate`, `final_quantity`, `difference_amount`, `discount_level`, `item_discount_type`, `item_discount_value`, `created_by`, `created_at`, `updated_at`) VALUES (1,1,1,1,1,47.500000,6.000,15.000,'ITEM_AMOUNT_WISE','PERCENTAGE',5.000,2,'2026-10-26 11:12:44','2026-10-26 11:12:44'),(2,1,1,1,2,19.000000,4.000,4.000,'ITEM_AMOUNT_WISE','PERCENTAGE',5.000,2,'2026-10-26 11:13:10','2026-10-26 11:13:10'),(3,1,1,1,3,95.000000,4.000,20.000,'ITEM_AMOUNT_WISE','PERCENTAGE',5.000,2,'2026-10-26 11:13:19','2026-10-26 11:13:19'),(4,1,1,1,4,54.000000,3.000,18.000,'ITEM_AMOUNT_WISE','PERCENTAGE',10.000,2,'2026-10-26 11:13:21','2026-10-26 11:13:21'),(5,1,1,3,1,15.000000,6.000,390.000,'RATE_WISE','FIXED',65.000,2,'2026-10-26 11:16:06','2026-10-26 11:16:06'),(6,1,1,3,2,5.000000,4.000,220.000,'RATE_WISE','FIXED',55.000,2,'2026-10-26 11:16:12','2026-10-26 11:16:12'),(7,1,1,3,3,50.000000,4.000,0.000,'RATE_WISE','FIXED',0.000,2,'2026-10-26 11:16:34','2026-10-26 11:16:34'),(8,1,1,3,4,150.000000,3.000,0.000,'RATE_WISE','FIXED',0.000,2,'2026-10-26 11:17:01','2026-10-26 11:17:01');
/*!40000 ALTER TABLE `chairman_final_rates` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `chairman_supplier_discounts`
--

DROP TABLE IF EXISTS `chairman_supplier_discounts`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `chairman_supplier_discounts` (
  `discount_id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `meeting_id` bigint unsigned NOT NULL,
  `enquiry_id` bigint unsigned NOT NULL,
  `supplier_id` bigint unsigned NOT NULL,
  `discount_level` enum('RATE_WISE','ITEM_AMOUNT_WISE','TOTAL_AMOUNT_WISE') COLLATE utf8mb4_unicode_ci NOT NULL,
  `discount_type` enum('FIXED','PERCENTAGE') COLLATE utf8mb4_unicode_ci NOT NULL,
  `discount_value` decimal(18,3) NOT NULL DEFAULT '0.000',
  `gross_total` decimal(18,3) DEFAULT NULL,
  `discount_amount` decimal(18,3) DEFAULT NULL,
  `net_total` decimal(18,3) DEFAULT NULL,
  `created_by` bigint unsigned NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`discount_id`),
  UNIQUE KEY `uq_supplier_discount` (`meeting_id`,`enquiry_id`,`supplier_id`),
  CONSTRAINT `chk_discount_percentage` CHECK (((`discount_type` <> _utf8mb4'PERCENTAGE') or (`discount_value` <= 100))),
  CONSTRAINT `chk_discount_value` CHECK ((`discount_value` >= 0))
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `chairman_supplier_discounts`
--

LOCK TABLES `chairman_supplier_discounts` WRITE;
/*!40000 ALTER TABLE `chairman_supplier_discounts` DISABLE KEYS */;
/*!40000 ALTER TABLE `chairman_supplier_discounts` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `chairman_supplier_terms`
--

DROP TABLE IF EXISTS `chairman_supplier_terms`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `chairman_supplier_terms` (
  `id` int NOT NULL AUTO_INCREMENT,
  `meeting_id` int NOT NULL,
  `enquiry_id` int NOT NULL,
  `supplier_id` int NOT NULL,
  `terms_conditions` json NOT NULL,
  `created_by` int NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `uq_chairman_supplier_terms` (`meeting_id`,`enquiry_id`,`supplier_id`),
  KEY `idx_cst_meeting` (`meeting_id`),
  KEY `idx_cst_enquiry` (`enquiry_id`),
  KEY `idx_cst_supplier` (`supplier_id`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `chairman_supplier_terms`
--

LOCK TABLES `chairman_supplier_terms` WRITE;
/*!40000 ALTER TABLE `chairman_supplier_terms` DISABLE KEYS */;
INSERT INTO `chairman_supplier_terms` VALUES (1,1,1,1,'[{\"term\": \"Delivery\", \"value\": \"within 30 days\"}, {\"term\": \"Packing & Forwarding\", \"value\": \"extra 2%\"}, {\"term\": \"Payment\", \"value\": \"Against PI\"}, {\"term\": \"Taxes and Duties\", \"value\": \"Extra as applicable\"}, {\"term\": \"Transport\", \"value\": \"Extra\"}, {\"term\": \"Transit Insurance\", \"value\": \"Karkhana scope\"}]',2,'2026-10-26 11:15:17','2026-10-26 11:15:17'),(2,1,1,3,'[{\"term\": \"Delivery\", \"value\": \"25 days\"}, {\"term\": \"Packing & Forwarding\", \"value\": \"Nil\"}, {\"term\": \"Payment\", \"value\": \"After Delivery\"}, {\"term\": \"Taxes and Duties\", \"value\": \"Extra\"}, {\"term\": \"Transport\", \"value\": \"Our Scope\"}, {\"term\": \"Transit Insurance\", \"value\": \"Our Scope\"}]',2,'2026-10-26 11:18:02','2026-10-26 11:18:02');
/*!40000 ALTER TABLE `chairman_supplier_terms` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `decryption_audit_logs`
--

DROP TABLE IF EXISTS `decryption_audit_logs`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `decryption_audit_logs` (
  `log_id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `user_id` bigint unsigned NOT NULL,
  `response_id` bigint unsigned NOT NULL,
  `action` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'DECRYPT',
  `ip_address` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `user_agent` text COLLATE utf8mb4_unicode_ci,
  `decrypted_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`log_id`),
  KEY `idx_decryption_logs_user` (`user_id`),
  KEY `idx_decryption_logs_response` (`response_id`),
  KEY `idx_decryption_logs_date` (`decrypted_at`),
  CONSTRAINT `fk_decryption_logs_response` FOREIGN KEY (`response_id`) REFERENCES `supplier_responses` (`response_id`) ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT `fk_decryption_logs_user` FOREIGN KEY (`user_id`) REFERENCES `users` (`user_id`) ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `decryption_audit_logs`
--

LOCK TABLES `decryption_audit_logs` WRITE;
/*!40000 ALTER TABLE `decryption_audit_logs` DISABLE KEYS */;
/*!40000 ALTER TABLE `decryption_audit_logs` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `enquiry_items`
--

DROP TABLE IF EXISTS `enquiry_items`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `enquiry_items` (
  `enquiry_item_id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `enquiry_id` bigint unsigned NOT NULL,
  `serial_number` int NOT NULL,
  `item_code` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `item_name` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `unit` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `enquiry_quantity` decimal(18,3) NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`enquiry_item_id`),
  UNIQUE KEY `uq_enquiry_item_serial` (`enquiry_id`,`serial_number`),
  KEY `idx_enquiry_items_enquiry` (`enquiry_id`),
  CONSTRAINT `fk_enquiry_items_enquiry` FOREIGN KEY (`enquiry_id`) REFERENCES `purchase_enquiries` (`enquiry_id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `enquiry_items`
--

LOCK TABLES `enquiry_items` WRITE;
/*!40000 ALTER TABLE `enquiry_items` DISABLE KEYS */;
INSERT INTO `enquiry_items` VALUES (1,1,1,'0337216','ENCLOSURE FOR MK-1 DOL S.S. STARTER L&T','NOS',6.000,'2026-10-26 10:27:57'),(2,1,2,'0337200','STARTER DOL MK1,440V, (6 to10) AMP. SS 96210 L&T.','NOS',4.000,'2026-10-26 10:27:57'),(3,1,3,'0325700','RELAY : MK1/6 TO 10AMP,BIMETAL SS 90035.','NOS',4.000,'2026-10-26 10:27:57'),(4,1,4,'0326001','RELAY : MK-1/9-14,SS 90035,L&T MAKE.','NOS',3.000,'2026-10-26 10:27:57');
/*!40000 ALTER TABLE `enquiry_items` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `enquiry_suppliers`
--

DROP TABLE IF EXISTS `enquiry_suppliers`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `enquiry_suppliers` (
  `enquiry_supplier_id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `enquiry_id` bigint unsigned NOT NULL,
  `supplier_id` bigint unsigned NOT NULL,
  `shared_at` datetime DEFAULT NULL,
  `response_status` enum('PENDING','DRAFT','SUBMITTED','LOCKED') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'PENDING',
  `submitted_at` datetime DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`enquiry_supplier_id`),
  UNIQUE KEY `uq_enquiry_supplier` (`enquiry_id`,`supplier_id`),
  KEY `idx_enquiry_suppliers_enquiry` (`enquiry_id`),
  KEY `idx_enquiry_suppliers_supplier` (`supplier_id`),
  CONSTRAINT `fk_enquiry_suppliers_enquiry` FOREIGN KEY (`enquiry_id`) REFERENCES `purchase_enquiries` (`enquiry_id`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `fk_enquiry_suppliers_supplier` FOREIGN KEY (`supplier_id`) REFERENCES `suppliers` (`supplier_id`) ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `enquiry_suppliers`
--

LOCK TABLES `enquiry_suppliers` WRITE;
/*!40000 ALTER TABLE `enquiry_suppliers` DISABLE KEYS */;
INSERT INTO `enquiry_suppliers` VALUES (1,1,1,'2026-10-26 15:57:57','LOCKED','2026-10-26 16:10:59','2026-10-26 10:27:57'),(2,1,3,'2026-10-26 15:57:57','LOCKED','2026-10-26 16:18:03','2026-10-26 10:27:57');
/*!40000 ALTER TABLE `enquiry_suppliers` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `meeting_enquiries`
--

DROP TABLE IF EXISTS `meeting_enquiries`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `meeting_enquiries` (
  `meeting_enquiry_id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `meeting_id` bigint unsigned NOT NULL,
  `enquiry_id` bigint unsigned NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`meeting_enquiry_id`),
  UNIQUE KEY `uq_meeting_enquiry` (`meeting_id`,`enquiry_id`),
  KEY `idx_meeting_enquiries_meeting` (`meeting_id`),
  KEY `idx_meeting_enquiries_enquiry` (`enquiry_id`),
  CONSTRAINT `fk_meeting_enquiries_enquiry` FOREIGN KEY (`enquiry_id`) REFERENCES `purchase_enquiries` (`enquiry_id`) ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT `fk_meeting_enquiries_meeting` FOREIGN KEY (`meeting_id`) REFERENCES `purchase_meetings` (`meeting_id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `meeting_enquiries`
--

LOCK TABLES `meeting_enquiries` WRITE;
/*!40000 ALTER TABLE `meeting_enquiries` DISABLE KEYS */;
INSERT INTO `meeting_enquiries` VALUES (1,1,1,'2026-10-26 11:00:31');
/*!40000 ALTER TABLE `meeting_enquiries` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `meeting_work_enquiries`
--

DROP TABLE IF EXISTS `meeting_work_enquiries`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `meeting_work_enquiries` (
  `meeting_work_enquiry_id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `meeting_id` bigint unsigned NOT NULL,
  `work_enquiry_id` bigint unsigned NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`meeting_work_enquiry_id`),
  UNIQUE KEY `uq_meeting_work_enquiry` (`meeting_id`,`work_enquiry_id`),
  KEY `idx_mwe_meeting` (`meeting_id`),
  KEY `idx_mwe_enquiry` (`work_enquiry_id`),
  CONSTRAINT `fk_mwe_enquiry` FOREIGN KEY (`work_enquiry_id`) REFERENCES `work_enquiries` (`work_enquiry_id`) ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT `fk_mwe_meeting` FOREIGN KEY (`meeting_id`) REFERENCES `purchase_meetings` (`meeting_id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `meeting_work_enquiries`
--

LOCK TABLES `meeting_work_enquiries` WRITE;
/*!40000 ALTER TABLE `meeting_work_enquiries` DISABLE KEYS */;
/*!40000 ALTER TABLE `meeting_work_enquiries` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `purchase_enquiries`
--

DROP TABLE IF EXISTS `purchase_enquiries`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `purchase_enquiries` (
  `enquiry_id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `enquiry_number` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `division` varchar(150) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `enquiry_date` date DEFAULT NULL,
  `valid_up_to` date DEFAULT NULL,
  `pdf_file_name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `pdf_storage_path` varchar(500) COLLATE utf8mb4_unicode_ci NOT NULL,
  `pdf_uploaded_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `status` enum('DRAFT','PROCESSING','PENDING_REVIEW','READY_TO_SHARE','SHARED','RESPONSE_IN_PROGRESS','RESPONSE_CLOSED','UNDER_REVIEW','COMPLETED','CANCELLED') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'PROCESSING',
  `created_by` bigint unsigned NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`enquiry_id`),
  UNIQUE KEY `enquiry_number` (`enquiry_number`),
  KEY `idx_enquiries_status` (`status`),
  KEY `idx_enquiries_created_by` (`created_by`),
  CONSTRAINT `fk_enquiry_created_by` FOREIGN KEY (`created_by`) REFERENCES `users` (`user_id`) ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `purchase_enquiries`
--

LOCK TABLES `purchase_enquiries` WRITE;
/*!40000 ALTER TABLE `purchase_enquiries` DISABLE KEYS */;
INSERT INTO `purchase_enquiries` VALUES (1,'PE-101-2026-09-1115','Unit I Rajaramnagar','2026-09-18','2026-11-15','unique-PE-101-2026-09-1115.pdf','D:\\Projects\\chat_pdf project - Copy\\pdf-backend\\uploads\\enquiries\\1793010346386_unique-PE-101-2026-09-1115.pdf','2026-10-26 15:57:57','SHARED',1,'2026-10-26 10:27:57','2026-10-26 10:27:57');
/*!40000 ALTER TABLE `purchase_enquiries` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `purchase_meetings`
--

DROP TABLE IF EXISTS `purchase_meetings`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `purchase_meetings` (
  `meeting_id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `meeting_number` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `meeting_name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `meeting_date` date NOT NULL,
  `created_by` bigint unsigned NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`meeting_id`),
  UNIQUE KEY `uq_meeting_number` (`meeting_number`),
  KEY `idx_meeting_date` (`meeting_date`),
  KEY `idx_meeting_created_by` (`created_by`),
  CONSTRAINT `fk_meeting_created_by` FOREIGN KEY (`created_by`) REFERENCES `users` (`user_id`) ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `purchase_meetings`
--

LOCK TABLES `purchase_meetings` WRITE;
/*!40000 ALTER TABLE `purchase_meetings` DISABLE KEYS */;
INSERT INTO `purchase_meetings` VALUES (1,'PM-2026-001','first Meeting','2026-10-26',2,'2026-10-26 11:00:31');
/*!40000 ALTER TABLE `purchase_meetings` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `supplier_response_items`
--

DROP TABLE IF EXISTS `supplier_response_items`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `supplier_response_items` (
  `response_item_id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `response_id` bigint unsigned NOT NULL,
  `enquiry_item_id` bigint unsigned NOT NULL,
  `encrypted_response_quantity` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `encrypted_rate` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `remarks` text COLLATE utf8mb4_unicode_ci,
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`response_item_id`),
  UNIQUE KEY `uq_response_enquiry_item` (`response_id`,`enquiry_item_id`),
  KEY `fk_response_items_enquiry_item` (`enquiry_item_id`),
  KEY `idx_response_items_response` (`response_id`),
  CONSTRAINT `fk_response_items_enquiry_item` FOREIGN KEY (`enquiry_item_id`) REFERENCES `enquiry_items` (`enquiry_item_id`) ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT `fk_response_items_response` FOREIGN KEY (`response_id`) REFERENCES `supplier_responses` (`response_id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=9 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `supplier_response_items`
--

LOCK TABLES `supplier_response_items` WRITE;
/*!40000 ALTER TABLE `supplier_response_items` DISABLE KEYS */;
INSERT INTO `supplier_response_items` VALUES (1,1,1,'abd956a4ca931b473717b64a:c2a95584c2872c91aea746a248d4e479:ec','6695f02da4f6873febab8d3b:34b0a4431d3443f8c3a0ca54a4847a8f:9660',NULL,'2026-10-26 10:40:59','2026-10-26 10:40:59'),(2,1,2,'51c129793d43ba0c9cd41c33:e3c1badb401475460612c4bc29921a66:86','bc62471057407fa786bf4184:d462474d561d98c528a027fdcee6326a:a547',NULL,'2026-10-26 10:40:59','2026-10-26 10:40:59'),(3,1,3,'594505962fe413fd63eaa7f1:3c2f6ab68800e6c9b09d587158eb6eb0:90','5f1ec6508d899fe396815109:d7bbbb233e6acdafb89a5e2af7c6d898:2161f7','RELAY : MK2/6 TO 10AMP,BIMETAL SS 90035','2026-10-26 10:40:59','2026-10-26 10:40:59'),(4,1,4,'953968c582d2090f3fa85f9a:a19b32c6a352d14d5289b4471a223951:2b','de23bda03f4c25f8fb59cf4a:c8e114729f484221fe239fe8c6e9060d:5544',NULL,'2026-10-26 10:40:59','2026-10-26 10:40:59'),(5,2,1,'fccf307ba9c1fea3f279f605:f4e024972130661669ee3e4405d3c313:31','78a13de0ee97513af76fe326:eac0711864a9f89adc1e9e903dd73cd5:94b9',NULL,'2026-10-26 10:48:03','2026-10-26 10:48:03'),(6,2,2,'077b00d6b3391445d40dac90:eeee192f64c556c3e7be016824e2b093:e3','901d37efa3f046b35da91dd3:eb3fd39bfbf6af4cfab5a3345efd31aa:0817',NULL,'2026-10-26 10:48:03','2026-10-26 10:48:03'),(7,2,3,'72e7965f369f8cf4c77ad28b:9d612e182c02742d26352eb410b58374:35','d921fd23eab84475e0cbe2e3:3c5d749d95f1925bcd3d0c5264a9b949:05dc','MK4','2026-10-26 10:48:03','2026-10-26 10:48:03'),(8,2,4,'7e89809a736f64fbe1f86c32:2de12516dcb685b512ef366412f10d0a:0d','68b050f759e57d4f7a8092b7:8f1d8ada4ccdf3a3aef9e20fc74a1291:6eed70',NULL,'2026-10-26 10:48:03','2026-10-26 10:48:03');
/*!40000 ALTER TABLE `supplier_response_items` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `supplier_responses`
--

DROP TABLE IF EXISTS `supplier_responses`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `supplier_responses` (
  `response_id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `enquiry_supplier_id` bigint unsigned NOT NULL,
  `status` enum('DRAFT','SUBMITTED','LOCKED') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'DRAFT',
  `submitted_at` datetime DEFAULT NULL,
  `locked_at` datetime DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`response_id`),
  UNIQUE KEY `uq_supplier_response` (`enquiry_supplier_id`),
  KEY `idx_supplier_responses_status` (`status`),
  CONSTRAINT `fk_supplier_responses_enquiry_supplier` FOREIGN KEY (`enquiry_supplier_id`) REFERENCES `enquiry_suppliers` (`enquiry_supplier_id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `supplier_responses`
--

LOCK TABLES `supplier_responses` WRITE;
/*!40000 ALTER TABLE `supplier_responses` DISABLE KEYS */;
INSERT INTO `supplier_responses` VALUES (1,1,'LOCKED','2026-10-26 16:10:59','2026-10-26 16:10:59','2026-10-26 10:40:59','2026-10-26 10:40:59'),(2,2,'LOCKED','2026-10-26 16:18:03','2026-10-26 16:18:03','2026-10-26 10:48:03','2026-10-26 10:48:03');
/*!40000 ALTER TABLE `supplier_responses` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `suppliers`
--

DROP TABLE IF EXISTS `suppliers`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `suppliers` (
  `supplier_id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `supplier_code` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL,
  `supplier_name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `address` text COLLATE utf8mb4_unicode_ci,
  `city` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `state` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `pincode` varchar(20) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `contact_person` varchar(150) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `phone` varchar(30) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `email` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `gst_number` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `is_active` tinyint(1) NOT NULL DEFAULT '1',
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`supplier_id`),
  UNIQUE KEY `supplier_code` (`supplier_code`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `suppliers`
--

LOCK TABLES `suppliers` WRITE;
/*!40000 ALTER TABLE `suppliers` DISABLE KEYS */;
INSERT INTO `suppliers` VALUES (1,'SUP-001','ABC Industrial Suppliers Pvt Ltd','MIDC Industrial Area, Phase 2 Sangli','Sangli','Maharashtra','416416','Rajesh Patil','9876543211','abc@example.com','27ABCDE1234F1Z5',1,'2026-09-22 05:43:41','2026-10-28 05:01:01'),(3,'SUP-002','Mayur',NULL,'Takari','Maharashtra',NULL,'Mayur','7720872353','mayur@gmail.com','256555645522',1,'2026-09-29 09:43:22','2026-09-29 09:43:22');
/*!40000 ALTER TABLE `suppliers` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `users`
--

DROP TABLE IF EXISTS `users`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `users` (
  `user_id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `username` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `password_hash` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `role` enum('PURCHASE_ADMIN','SUPPLIER','PURCHASE_COMMITTEE_CHAIRMAN') COLLATE utf8mb4_unicode_ci NOT NULL,
  `supplier_id` bigint unsigned DEFAULT NULL,
  `full_name` varchar(150) COLLATE utf8mb4_unicode_ci NOT NULL,
  `email` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `is_active` tinyint(1) NOT NULL DEFAULT '1',
  `last_login_at` datetime DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`user_id`),
  UNIQUE KEY `username` (`username`),
  KEY `idx_users_role` (`role`),
  KEY `idx_users_supplier` (`supplier_id`),
  CONSTRAINT `fk_users_supplier` FOREIGN KEY (`supplier_id`) REFERENCES `suppliers` (`supplier_id`) ON DELETE SET NULL ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `users`
--

LOCK TABLES `users` WRITE;
/*!40000 ALTER TABLE `users` DISABLE KEYS */;
INSERT INTO `users` VALUES (1,'admin','$2b$12$slmIyU9PWVpAjaj8apFjwO7d0CFD8CXZvtb7Mn5DqXPgUDT036SPG','PURCHASE_ADMIN',NULL,'Purchase Admin','purchase.admin@rpssk.com',1,NULL,'2026-09-22 05:08:48','2026-09-25 03:58:38'),(2,'c','$2b$12$KHRrmFzN0qJ4V8YP5e5PWOP2tMR5mb0cpKYEE17WgCaZ3yvySJgEO','PURCHASE_COMMITTEE_CHAIRMAN',NULL,'Purchase Committee Chairman','chairman@rpssk.com',1,NULL,'2026-09-22 05:08:49','2026-09-25 04:03:06'),(3,'s','$2b$12$2LI0KujTE6BFiAkqIBM41u9p.S2rsVC.hRQVObls7ud2e61FXDVAS','SUPPLIER',1,'Rajesh Patil','abc@example.com',1,NULL,'2026-09-22 05:55:30','2026-09-25 04:06:06'),(4,'SUP-002','$2b$12$mivUessK4iLp3BhA.3XKr.aRR1gRE55sf6fh44p1r3o1/ljoXIssG','SUPPLIER',3,'Mayur','mayur@gmail.com',1,NULL,'2026-09-29 09:43:22','2026-09-29 09:43:22');
/*!40000 ALTER TABLE `users` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `work_decryption_audit_logs`
--

DROP TABLE IF EXISTS `work_decryption_audit_logs`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `work_decryption_audit_logs` (
  `log_id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `user_id` bigint unsigned NOT NULL,
  `work_response_id` bigint unsigned NOT NULL,
  `action` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'DECRYPT',
  `ip_address` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `user_agent` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `decrypted_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`log_id`),
  KEY `idx_wdal_user` (`user_id`),
  KEY `idx_wdal_response` (`work_response_id`),
  KEY `idx_wdal_date` (`decrypted_at`),
  CONSTRAINT `fk_wdal_response` FOREIGN KEY (`work_response_id`) REFERENCES `work_supplier_responses` (`work_response_id`) ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT `fk_wdal_user` FOREIGN KEY (`user_id`) REFERENCES `users` (`user_id`) ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `work_decryption_audit_logs`
--

LOCK TABLES `work_decryption_audit_logs` WRITE;
/*!40000 ALTER TABLE `work_decryption_audit_logs` DISABLE KEYS */;
/*!40000 ALTER TABLE `work_decryption_audit_logs` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `work_enquiries`
--

DROP TABLE IF EXISTS `work_enquiries`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `work_enquiries` (
  `work_enquiry_id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `enquiry_number` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `division` varchar(150) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `enquiry_date` date DEFAULT NULL,
  `valid_up_to` date DEFAULT NULL,
  `pdf_file_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `pdf_storage_path` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `pdf_uploaded_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `status` enum('DRAFT','PROCESSING','PENDING_REVIEW','READY_TO_SHARE','SHARED','RESPONSE_IN_PROGRESS','RESPONSE_CLOSED','UNDER_REVIEW','COMPLETED','CANCELLED') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'PROCESSING',
  `created_by` bigint unsigned NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`work_enquiry_id`),
  UNIQUE KEY `uq_work_enquiry_number` (`enquiry_number`),
  KEY `idx_work_enquiries_status` (`status`),
  KEY `idx_work_enquiries_created_by` (`created_by`),
  CONSTRAINT `fk_we_created_by` FOREIGN KEY (`created_by`) REFERENCES `users` (`user_id`) ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `work_enquiries`
--

LOCK TABLES `work_enquiries` WRITE;
/*!40000 ALTER TABLE `work_enquiries` DISABLE KEYS */;
INSERT INTO `work_enquiries` VALUES (1,'WE-101-2026-06-1012','Unit I Rajaramnagar','2026-06-10','2026-11-17','WE-101-2026-06-1012.pdf','D:\\Projects\\chat_pdf project - Copy\\pdf-backend\\uploads\\enquiries\\1793160074207_WE-101-2026-06-1012.pdf','2026-10-28 09:31:44','SHARED',1,'2026-10-28 04:01:44','2026-10-28 04:01:44');
/*!40000 ALTER TABLE `work_enquiries` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `work_enquiry_items`
--

DROP TABLE IF EXISTS `work_enquiry_items`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `work_enquiry_items` (
  `work_item_id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `work_enquiry_id` bigint unsigned NOT NULL,
  `serial_number` int NOT NULL,
  `work_description` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `unit` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `quantity` decimal(18,3) NOT NULL DEFAULT '1.000',
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`work_item_id`),
  UNIQUE KEY `uq_work_item_serial` (`work_enquiry_id`,`serial_number`),
  KEY `idx_work_items_enquiry` (`work_enquiry_id`),
  CONSTRAINT `fk_wei_enquiry` FOREIGN KEY (`work_enquiry_id`) REFERENCES `work_enquiries` (`work_enquiry_id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=10 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `work_enquiry_items`
--

LOCK TABLES `work_enquiry_items` WRITE;
/*!40000 ALTER TABLE `work_enquiry_items` DISABLE KEYS */;
INSERT INTO `work_enquiry_items` VALUES (1,1,1,'Servicing, overhauling and testing of DANFOSS MAKE VFD- 315 KW / 450HP, HIGH OVERLOAD P/N - 135N9851 S/N - 052404H122 ( ID FAN AND STANDBY )','NOS',2.000,'2026-10-28 04:01:44'),(2,1,2,'Servicing, overhauling and testing of DANFOSS MAKE VFD-90 KW / 125 HP, HIGH OVERLOAD P/N - 134F0292 S/N - 109609E272 ( FEED WATER PUMP )','NOS',3.000,'2026-10-28 04:01:44'),(3,1,3,'Servicing, overhauling and testing of DANFOSS MAKE VFD-90 KW / 125 HP, HIGH OVERLOAD P/N - 134F0292 S/N - 109409E272 ( SA FAN )','NOS',1.000,'2026-10-28 04:01:44'),(4,1,4,'Servicing, overhauling and testing of DANFOSS MAKE VFD-45 KW / 60 HP, NORMAL OVERLOAD P/N - 134F3033, S/N - 269902A272 ( FD FAN )','NOS',1.000,'2026-10-28 04:01:44'),(5,1,5,'Servicing, overhauling and testing of DANFOSS MAKE VFD- 5.5 KW / 7.5 HP , HIGH OVERLOAD P/N - 134F2978, S/N - 256002A112 ( SCREW FEEDER )','NOS',3.000,'2026-10-28 04:01:44'),(6,1,6,'Servicing, overhauling and testing of DANFOSS MAKE VFD- 4 KW / 5.5 HP , HIGH OVERLOAD P/N - 134F2977, S/N - 147302A102 (DRUM EXTRACTOR)','NOS',3.000,'2026-10-28 04:01:44'),(7,1,7,'Servicing, overhauling and testing of DANFOSS MAKE VFD-15 KW / 20 HP , HIGH OVERLOAD-P/N - 134F3028, S/N - 480702A122 (SLOP TRANSFER PUMP)','NOS',2.000,'2026-10-28 04:01:44'),(8,1,8,'-- 1 of 3 -- Servicing, overhauling and testing of DANFOSS MAKE VFD- 2.2 KW / 3 HP , HIGH OVERLOAD --- 03 NOS. P/N - 134F2975, S/N - 480702A132 ( DRAG CHAIN FEEDER)','NOS',3.000,'2026-10-28 04:01:44'),(9,1,9,'MAKE - YASKAWA AC DRIVE MODEL - CIPR-GA70D4075ABMA-AAAABA','NOS',1.000,'2026-10-28 04:01:44');
/*!40000 ALTER TABLE `work_enquiry_items` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `work_enquiry_suppliers`
--

DROP TABLE IF EXISTS `work_enquiry_suppliers`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `work_enquiry_suppliers` (
  `work_enquiry_supplier_id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `work_enquiry_id` bigint unsigned NOT NULL,
  `supplier_id` bigint unsigned NOT NULL,
  `shared_at` datetime DEFAULT NULL,
  `response_status` enum('PENDING','DRAFT','SUBMITTED','LOCKED') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'PENDING',
  `submitted_at` datetime DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`work_enquiry_supplier_id`),
  UNIQUE KEY `uq_work_enquiry_supplier` (`work_enquiry_id`,`supplier_id`),
  KEY `idx_wes_enquiry` (`work_enquiry_id`),
  KEY `idx_wes_supplier` (`supplier_id`),
  CONSTRAINT `fk_wes_enquiry` FOREIGN KEY (`work_enquiry_id`) REFERENCES `work_enquiries` (`work_enquiry_id`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `fk_wes_supplier` FOREIGN KEY (`supplier_id`) REFERENCES `suppliers` (`supplier_id`) ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `work_enquiry_suppliers`
--

LOCK TABLES `work_enquiry_suppliers` WRITE;
/*!40000 ALTER TABLE `work_enquiry_suppliers` DISABLE KEYS */;
INSERT INTO `work_enquiry_suppliers` VALUES (1,1,1,'2026-10-28 09:31:44','PENDING',NULL,'2026-10-28 04:01:44'),(2,1,3,'2026-10-28 09:31:44','PENDING',NULL,'2026-10-28 04:01:44');
/*!40000 ALTER TABLE `work_enquiry_suppliers` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `work_final_rates`
--

DROP TABLE IF EXISTS `work_final_rates`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `work_final_rates` (
  `final_rate_id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `meeting_id` bigint unsigned NOT NULL,
  `work_enquiry_id` bigint unsigned NOT NULL,
  `supplier_id` bigint unsigned NOT NULL,
  `final_rate` decimal(18,6) NOT NULL,
  `final_quantity` decimal(18,3) NOT NULL DEFAULT '1.000',
  `final_amount` decimal(65,3) GENERATED ALWAYS AS ((`final_rate` * `final_quantity`)) STORED,
  `difference_amount` decimal(65,3) DEFAULT NULL,
  `discount_level` enum('RATE_WISE','ITEM_AMOUNT_WISE','TOTAL_AMOUNT_WISE') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `item_discount_type` enum('FIXED','PERCENTAGE') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `item_discount_value` decimal(18,3) DEFAULT NULL,
  `created_by` bigint unsigned NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`final_rate_id`),
  UNIQUE KEY `uq_work_final_rate` (`meeting_id`,`work_enquiry_id`,`supplier_id`),
  KEY `idx_wfr_meeting` (`meeting_id`),
  KEY `idx_wfr_enquiry` (`work_enquiry_id`),
  KEY `idx_wfr_supplier` (`supplier_id`),
  KEY `idx_wfr_created_by` (`created_by`),
  CONSTRAINT `fk_wfr_created_by` FOREIGN KEY (`created_by`) REFERENCES `users` (`user_id`) ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT `fk_wfr_enquiry` FOREIGN KEY (`work_enquiry_id`) REFERENCES `work_enquiries` (`work_enquiry_id`) ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT `fk_wfr_meeting` FOREIGN KEY (`meeting_id`) REFERENCES `purchase_meetings` (`meeting_id`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `fk_wfr_supplier` FOREIGN KEY (`supplier_id`) REFERENCES `suppliers` (`supplier_id`) ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `work_final_rates`
--

LOCK TABLES `work_final_rates` WRITE;
/*!40000 ALTER TABLE `work_final_rates` DISABLE KEYS */;
/*!40000 ALTER TABLE `work_final_rates` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `work_supplier_discounts`
--

DROP TABLE IF EXISTS `work_supplier_discounts`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `work_supplier_discounts` (
  `discount_id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `meeting_id` bigint unsigned NOT NULL,
  `work_enquiry_id` bigint unsigned NOT NULL,
  `supplier_id` bigint unsigned NOT NULL,
  `discount_level` enum('RATE_WISE','ITEM_AMOUNT_WISE','TOTAL_AMOUNT_WISE') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `discount_type` enum('FIXED','PERCENTAGE') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `discount_value` decimal(18,3) NOT NULL DEFAULT '0.000',
  `gross_total` decimal(18,3) DEFAULT NULL,
  `discount_amount` decimal(18,3) DEFAULT NULL,
  `net_total` decimal(18,3) DEFAULT NULL,
  `created_by` bigint unsigned NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`discount_id`),
  UNIQUE KEY `uq_work_supplier_discount` (`meeting_id`,`work_enquiry_id`,`supplier_id`),
  KEY `idx_wsd_enquiry` (`work_enquiry_id`),
  KEY `idx_wsd_supplier` (`supplier_id`),
  KEY `idx_wsd_created_by` (`created_by`),
  CONSTRAINT `fk_wsd_created_by` FOREIGN KEY (`created_by`) REFERENCES `users` (`user_id`) ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT `fk_wsd_enquiry` FOREIGN KEY (`work_enquiry_id`) REFERENCES `work_enquiries` (`work_enquiry_id`) ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT `fk_wsd_meeting` FOREIGN KEY (`meeting_id`) REFERENCES `purchase_meetings` (`meeting_id`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `fk_wsd_supplier` FOREIGN KEY (`supplier_id`) REFERENCES `suppliers` (`supplier_id`) ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT `chk_work_discount_percentage` CHECK (((`discount_type` <> _utf8mb4'PERCENTAGE') or (`discount_value` <= 100))),
  CONSTRAINT `chk_work_discount_value` CHECK ((`discount_value` >= 0))
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `work_supplier_discounts`
--

LOCK TABLES `work_supplier_discounts` WRITE;
/*!40000 ALTER TABLE `work_supplier_discounts` DISABLE KEYS */;
/*!40000 ALTER TABLE `work_supplier_discounts` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `work_supplier_responses`
--

DROP TABLE IF EXISTS `work_supplier_responses`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `work_supplier_responses` (
  `work_response_id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `work_enquiry_supplier_id` bigint unsigned NOT NULL,
  `encrypted_total_amount` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `remarks` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `status` enum('DRAFT','SUBMITTED','LOCKED') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'DRAFT',
  `submitted_at` datetime DEFAULT NULL,
  `locked_at` datetime DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`work_response_id`),
  UNIQUE KEY `uq_work_supplier_response` (`work_enquiry_supplier_id`),
  KEY `idx_work_responses_status` (`status`),
  CONSTRAINT `fk_wsr_assignment` FOREIGN KEY (`work_enquiry_supplier_id`) REFERENCES `work_enquiry_suppliers` (`work_enquiry_supplier_id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `work_supplier_responses`
--

LOCK TABLES `work_supplier_responses` WRITE;
/*!40000 ALTER TABLE `work_supplier_responses` DISABLE KEYS */;
/*!40000 ALTER TABLE `work_supplier_responses` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `work_supplier_terms`
--

DROP TABLE IF EXISTS `work_supplier_terms`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `work_supplier_terms` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `meeting_id` bigint unsigned NOT NULL,
  `work_enquiry_id` bigint unsigned NOT NULL,
  `supplier_id` bigint unsigned NOT NULL,
  `terms_conditions` json NOT NULL,
  `created_by` bigint unsigned NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `uq_work_supplier_terms` (`meeting_id`,`work_enquiry_id`,`supplier_id`),
  KEY `idx_wst_meeting` (`meeting_id`),
  KEY `idx_wst_enquiry` (`work_enquiry_id`),
  KEY `idx_wst_supplier` (`supplier_id`),
  KEY `idx_wst_created_by` (`created_by`),
  CONSTRAINT `fk_wst_created_by` FOREIGN KEY (`created_by`) REFERENCES `users` (`user_id`) ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT `fk_wst_enquiry` FOREIGN KEY (`work_enquiry_id`) REFERENCES `work_enquiries` (`work_enquiry_id`) ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT `fk_wst_meeting` FOREIGN KEY (`meeting_id`) REFERENCES `purchase_meetings` (`meeting_id`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `fk_wst_supplier` FOREIGN KEY (`supplier_id`) REFERENCES `suppliers` (`supplier_id`) ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `work_supplier_terms`
--

LOCK TABLES `work_supplier_terms` WRITE;
/*!40000 ALTER TABLE `work_supplier_terms` DISABLE KEYS */;
/*!40000 ALTER TABLE `work_supplier_terms` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Dumping events for database 'purchase_enquiry_db'
--

--
-- Dumping routines for database 'purchase_enquiry_db'
--
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-11-17 15:53:21
