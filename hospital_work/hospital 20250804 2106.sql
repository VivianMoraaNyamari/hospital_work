-- MySQL Administrator dump 1.4
--
-- ------------------------------------------------------
-- Server version	5.7.44-log


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8 */;

/*!40014 SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;


--
-- Create schema hospital
--

CREATE DATABASE /*!32312 IF NOT EXISTS*/ hospital;
USE hospital;

--
-- Table structure for table `hospital`.`admissions`
--

DROP TABLE IF EXISTS `admissions`;
CREATE TABLE `admissions` (
  `admission_id` bigint(20) NOT NULL AUTO_INCREMENT,
  `patient_id` bigint(20) NOT NULL,
  `doctor_id` bigint(20) DEFAULT NULL,
  `admission_date_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `discharge_date_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `bed_id` bigint(20) DEFAULT NULL,
  `reason_for_admission` text,
  `diagnosis` text,
  `admission_status` varchar(50) NOT NULL,
  `blockchain_hash` varchar(64) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `created_by` bigint(20) DEFAULT NULL,
  `updated_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  `updated_by` bigint(20) DEFAULT NULL,
  PRIMARY KEY (`admission_id`),
  UNIQUE KEY `blockchain_hash` (`blockchain_hash`),
  KEY `patient_id` (`patient_id`),
  KEY `doctor_id` (`doctor_id`),
  KEY `bed_id` (`bed_id`),
  CONSTRAINT `admissions_ibfk_1` FOREIGN KEY (`patient_id`) REFERENCES `patients` (`patient_id`),
  CONSTRAINT `admissions_ibfk_2` FOREIGN KEY (`doctor_id`) REFERENCES `users` (`user_id`),
  CONSTRAINT `admissions_ibfk_3` FOREIGN KEY (`bed_id`) REFERENCES `beds` (`bed_id`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `hospital`.`admissions`
--

/*!40000 ALTER TABLE `admissions` DISABLE KEYS */;
/*!40000 ALTER TABLE `admissions` ENABLE KEYS */;


--
-- Table structure for table `hospital`.`appointments`
--

DROP TABLE IF EXISTS `appointments`;
CREATE TABLE `appointments` (
  `appointment_id` bigint(20) NOT NULL AUTO_INCREMENT,
  `patient_id` bigint(20) NOT NULL,
  `doctor_id` bigint(20) NOT NULL,
  `department_id` bigint(20) DEFAULT NULL,
  `appointment_date_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  `appointment_status_id` bigint(20) NOT NULL,
  `reason_for_visit` text,
  `notes` text,
  `blockchain_hash` varchar(64) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `created_by` bigint(20) DEFAULT NULL,
  `updated_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  `updated_by` bigint(20) DEFAULT NULL,
  PRIMARY KEY (`appointment_id`),
  UNIQUE KEY `blockchain_hash` (`blockchain_hash`),
  KEY `patient_id` (`patient_id`),
  KEY `doctor_id` (`doctor_id`),
  KEY `department_id` (`department_id`),
  KEY `appointment_status_id` (`appointment_status_id`),
  CONSTRAINT `appointments_ibfk_1` FOREIGN KEY (`patient_id`) REFERENCES `patients` (`patient_id`),
  CONSTRAINT `appointments_ibfk_2` FOREIGN KEY (`doctor_id`) REFERENCES `users` (`user_id`),
  CONSTRAINT `appointments_ibfk_3` FOREIGN KEY (`department_id`) REFERENCES `departments` (`department_id`),
  CONSTRAINT `appointments_ibfk_4` FOREIGN KEY (`appointment_status_id`) REFERENCES `enum_lookups` (`lookup_id`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `hospital`.`appointments`
--

/*!40000 ALTER TABLE `appointments` DISABLE KEYS */;
/*!40000 ALTER TABLE `appointments` ENABLE KEYS */;


--
-- Table structure for table `hospital`.`audit_logs`
--

DROP TABLE IF EXISTS `audit_logs`;
CREATE TABLE `audit_logs` (
  `log_id` bigint(20) NOT NULL AUTO_INCREMENT,
  `user_id` bigint(20) DEFAULT NULL,
  `action_type` varchar(100) NOT NULL,
  `module` varchar(100) NOT NULL,
  `table_name` varchar(100) DEFAULT NULL,
  `record_id_affected` bigint(20) DEFAULT NULL,
  `old_value` json DEFAULT NULL,
  `new_value` json DEFAULT NULL,
  `ip_address` varchar(45) DEFAULT NULL,
  `user_agent` text,
  `login_method_id` bigint(20) DEFAULT NULL,
  `action_timestamp` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `is_success` tinyint(1) NOT NULL DEFAULT '1',
  `error_message` text,
  `blockchain_hash` varchar(64) DEFAULT NULL,
  `transaction_id` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`log_id`),
  UNIQUE KEY `blockchain_hash` (`blockchain_hash`),
  KEY `user_id` (`user_id`),
  KEY `login_method_id` (`login_method_id`),
  CONSTRAINT `audit_logs_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`user_id`),
  CONSTRAINT `audit_logs_ibfk_2` FOREIGN KEY (`login_method_id`) REFERENCES `enum_lookups` (`lookup_id`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `hospital`.`audit_logs`
--

/*!40000 ALTER TABLE `audit_logs` DISABLE KEYS */;
/*!40000 ALTER TABLE `audit_logs` ENABLE KEYS */;


--
-- Table structure for table `hospital`.`beds`
--

DROP TABLE IF EXISTS `beds`;
CREATE TABLE `beds` (
  `bed_id` bigint(20) NOT NULL AUTO_INCREMENT,
  `room_id` bigint(20) NOT NULL,
  `bed_number` varchar(50) NOT NULL,
  `is_occupied` tinyint(1) DEFAULT '0',
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `created_by` bigint(20) DEFAULT NULL,
  `updated_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  `updated_by` bigint(20) DEFAULT NULL,
  PRIMARY KEY (`bed_id`),
  UNIQUE KEY `room_id` (`room_id`,`bed_number`),
  CONSTRAINT `beds_ibfk_1` FOREIGN KEY (`room_id`) REFERENCES `rooms` (`room_id`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `hospital`.`beds`
--

/*!40000 ALTER TABLE `beds` DISABLE KEYS */;
/*!40000 ALTER TABLE `beds` ENABLE KEYS */;


--
-- Table structure for table `hospital`.`billing_invoices`
--

DROP TABLE IF EXISTS `billing_invoices`;
CREATE TABLE `billing_invoices` (
  `invoice_id` bigint(20) NOT NULL AUTO_INCREMENT,
  `patient_id` bigint(20) NOT NULL,
  `admission_id` bigint(20) DEFAULT NULL,
  `invoice_date` date NOT NULL,
  `due_date` date DEFAULT NULL,
  `total_amount` decimal(10,2) NOT NULL,
  `amount_paid` decimal(10,2) DEFAULT '0.00',
  `balance_due` decimal(10,2) NOT NULL,
  `billing_status_id` bigint(20) NOT NULL,
  `insurance_claim_id` bigint(20) DEFAULT NULL,
  `notes` text,
  `blockchain_hash` varchar(64) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `created_by` bigint(20) DEFAULT NULL,
  `updated_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  `updated_by` bigint(20) DEFAULT NULL,
  PRIMARY KEY (`invoice_id`),
  UNIQUE KEY `blockchain_hash` (`blockchain_hash`),
  KEY `patient_id` (`patient_id`),
  KEY `admission_id` (`admission_id`),
  KEY `billing_status_id` (`billing_status_id`),
  CONSTRAINT `billing_invoices_ibfk_1` FOREIGN KEY (`patient_id`) REFERENCES `patients` (`patient_id`),
  CONSTRAINT `billing_invoices_ibfk_2` FOREIGN KEY (`admission_id`) REFERENCES `admissions` (`admission_id`),
  CONSTRAINT `billing_invoices_ibfk_3` FOREIGN KEY (`billing_status_id`) REFERENCES `enum_lookups` (`lookup_id`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `hospital`.`billing_invoices`
--

/*!40000 ALTER TABLE `billing_invoices` DISABLE KEYS */;
/*!40000 ALTER TABLE `billing_invoices` ENABLE KEYS */;


--
-- Table structure for table `hospital`.`clinical_alerts`
--

DROP TABLE IF EXISTS `clinical_alerts`;
CREATE TABLE `clinical_alerts` (
  `alert_id` bigint(20) NOT NULL AUTO_INCREMENT,
  `patient_id` bigint(20) DEFAULT NULL,
  `user_id` bigint(20) DEFAULT NULL,
  `alert_type` varchar(100) NOT NULL,
  `alert_message` text NOT NULL,
  `generated_by` varchar(100) DEFAULT NULL,
  `is_active` tinyint(1) DEFAULT '1',
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `created_by` bigint(20) DEFAULT NULL,
  `updated_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  `updated_by` bigint(20) DEFAULT NULL,
  PRIMARY KEY (`alert_id`),
  KEY `patient_id` (`patient_id`),
  KEY `user_id` (`user_id`),
  CONSTRAINT `clinical_alerts_ibfk_1` FOREIGN KEY (`patient_id`) REFERENCES `patients` (`patient_id`),
  CONSTRAINT `clinical_alerts_ibfk_2` FOREIGN KEY (`user_id`) REFERENCES `users` (`user_id`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `hospital`.`clinical_alerts`
--

/*!40000 ALTER TABLE `clinical_alerts` DISABLE KEYS */;
/*!40000 ALTER TABLE `clinical_alerts` ENABLE KEYS */;


--
-- Table structure for table `hospital`.`departments`
--

DROP TABLE IF EXISTS `departments`;
CREATE TABLE `departments` (
  `department_id` bigint(20) NOT NULL AUTO_INCREMENT,
  `hospital_id` bigint(20) NOT NULL,
  `name` varchar(255) NOT NULL,
  `description` text,
  `is_active` tinyint(1) DEFAULT '1',
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `created_by` bigint(20) DEFAULT NULL,
  `updated_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  `updated_by` bigint(20) DEFAULT NULL,
  PRIMARY KEY (`department_id`),
  UNIQUE KEY `name` (`name`),
  KEY `hospital_id` (`hospital_id`),
  CONSTRAINT `departments_ibfk_1` FOREIGN KEY (`hospital_id`) REFERENCES `hospitals` (`hospital_id`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `hospital`.`departments`
--

/*!40000 ALTER TABLE `departments` DISABLE KEYS */;
/*!40000 ALTER TABLE `departments` ENABLE KEYS */;


--
-- Table structure for table `hospital`.`enum_lookups`
--

DROP TABLE IF EXISTS `enum_lookups`;
CREATE TABLE `enum_lookups` (
  `lookup_id` bigint(20) NOT NULL AUTO_INCREMENT,
  `category` varchar(50) NOT NULL,
  `value` varchar(100) NOT NULL,
  `description` text,
  `is_active` tinyint(1) DEFAULT '1',
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `created_by` bigint(20) DEFAULT NULL,
  `updated_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  `updated_by` bigint(20) DEFAULT NULL,
  PRIMARY KEY (`lookup_id`),
  UNIQUE KEY `category` (`category`,`value`)
) ENGINE=InnoDB AUTO_INCREMENT=43 DEFAULT CHARSET=latin1;

--
-- Dumping data for table `hospital`.`enum_lookups`
--

/*!40000 ALTER TABLE `enum_lookups` DISABLE KEYS */;
INSERT INTO `enum_lookups` (`lookup_id`,`category`,`value`,`description`,`is_active`,`created_at`,`created_by`,`updated_at`,`updated_by`) VALUES 
 (1,'GENDER','Male','Biological male',1,'2025-07-27 23:20:30',NULL,'2025-07-27 23:20:30',NULL),
 (2,'GENDER','Female','Biological female',1,'2025-07-27 23:20:30',NULL,'2025-07-27 23:20:30',NULL),
 (3,'GENDER','Other','Other gender identity',1,'2025-07-27 23:20:30',NULL,'2025-07-27 23:20:30',NULL),
 (4,'APPOINTMENT_STATUS','Scheduled','Appointment is booked',1,'2025-07-27 23:20:30',NULL,'2025-07-27 23:20:30',NULL),
 (5,'APPOINTMENT_STATUS','Confirmed','Appointment confirmed by patient/system',1,'2025-07-27 23:20:30',NULL,'2025-07-27 23:20:30',NULL),
 (6,'APPOINTMENT_STATUS','Completed','Appointment has taken place',1,'2025-07-27 23:20:30',NULL,'2025-07-27 23:20:30',NULL),
 (7,'APPOINTMENT_STATUS','Cancelled','Appointment cancelled by patient/hospital',1,'2025-07-27 23:20:30',NULL,'2025-07-27 23:20:30',NULL),
 (8,'APPOINTMENT_STATUS','No-Show','Patient did not attend appointment',1,'2025-07-27 23:20:30',NULL,'2025-07-27 23:20:30',NULL),
 (9,'BILLING_STATUS','Pending','Invoice generated, awaiting payment',1,'2025-07-27 23:20:30',NULL,'2025-07-27 23:20:30',NULL);
INSERT INTO `enum_lookups` (`lookup_id`,`category`,`value`,`description`,`is_active`,`created_at`,`created_by`,`updated_at`,`updated_by`) VALUES 
 (10,'BILLING_STATUS','Paid','Invoice fully paid',1,'2025-07-27 23:20:30',NULL,'2025-07-27 23:20:30',NULL),
 (11,'BILLING_STATUS','Partially Paid','Partial payment received',1,'2025-07-27 23:20:30',NULL,'2025-07-27 23:20:30',NULL),
 (12,'BILLING_STATUS','Overdue','Payment past due date',1,'2025-07-27 23:20:30',NULL,'2025-07-27 23:20:30',NULL),
 (13,'ORDER_TYPE','Medication','Order for medication',1,'2025-07-27 23:20:30',NULL,'2025-07-27 23:20:30',NULL),
 (14,'ORDER_TYPE','Lab','Order for laboratory test',1,'2025-07-27 23:20:30',NULL,'2025-07-27 23:20:30',NULL),
 (15,'ORDER_TYPE','Radiology','Order for radiology procedure',1,'2025-07-27 23:20:30',NULL,'2025-07-27 23:20:30',NULL),
 (16,'TEST_STATUS','Pending','Test ordered, awaiting sample collection',1,'2025-07-27 23:20:30',NULL,'2025-07-27 23:20:30',NULL),
 (17,'TEST_STATUS','In Progress','Sample collected, test being processed',1,'2025-07-27 23:20:30',NULL,'2025-07-27 23:20:30',NULL),
 (18,'TEST_STATUS','Completed','Test results are available',1,'2025-07-27 23:20:30',NULL,'2025-07-27 23:20:30',NULL);
INSERT INTO `enum_lookups` (`lookup_id`,`category`,`value`,`description`,`is_active`,`created_at`,`created_by`,`updated_at`,`updated_by`) VALUES 
 (19,'TEST_STATUS','Cancelled','Test order cancelled',1,'2025-07-27 23:20:30',NULL,'2025-07-27 23:20:30',NULL),
 (41,'LOGIN_METHOD','Password','Login via username and password',1,'2025-07-27 23:34:32',NULL,'2025-07-27 23:34:32',NULL),
 (42,'LOGIN_METHOD','Thumbprint','Login via biometric thumbprint authentication',1,'2025-07-27 23:34:32',NULL,'2025-07-27 23:34:32',NULL);
/*!40000 ALTER TABLE `enum_lookups` ENABLE KEYS */;


--
-- Table structure for table `hospital`.`hospitals`
--

DROP TABLE IF EXISTS `hospitals`;
CREATE TABLE `hospitals` (
  `hospital_id` bigint(20) NOT NULL AUTO_INCREMENT,
  `name` varchar(255) NOT NULL,
  `address` varchar(255) DEFAULT NULL,
  `city` varchar(100) DEFAULT NULL,
  `state` varchar(100) DEFAULT NULL,
  `zip_code` varchar(20) DEFAULT NULL,
  `phone_number` varchar(20) DEFAULT NULL,
  `email` varchar(100) DEFAULT NULL,
  `website` varchar(255) DEFAULT NULL,
  `is_active` tinyint(1) DEFAULT '1',
  `blockchain_hash` varchar(64) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `created_by` bigint(20) DEFAULT NULL,
  `updated_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  `updated_by` bigint(20) DEFAULT NULL,
  PRIMARY KEY (`hospital_id`),
  UNIQUE KEY `blockchain_hash` (`blockchain_hash`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `hospital`.`hospitals`
--

/*!40000 ALTER TABLE `hospitals` DISABLE KEYS */;
/*!40000 ALTER TABLE `hospitals` ENABLE KEYS */;


--
-- Table structure for table `hospital`.`insurance_claims`
--

DROP TABLE IF EXISTS `insurance_claims`;
CREATE TABLE `insurance_claims` (
  `claim_id` bigint(20) NOT NULL AUTO_INCREMENT,
  `invoice_id` bigint(20) NOT NULL,
  `policy_id` bigint(20) NOT NULL,
  `claim_amount` decimal(10,2) NOT NULL,
  `approved_amount` decimal(10,2) DEFAULT NULL,
  `claim_status` varchar(50) NOT NULL,
  `submission_date` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `response_date` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `notes` text,
  `blockchain_hash` varchar(64) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `created_by` bigint(20) DEFAULT NULL,
  `updated_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  `updated_by` bigint(20) DEFAULT NULL,
  PRIMARY KEY (`claim_id`),
  UNIQUE KEY `blockchain_hash` (`blockchain_hash`),
  KEY `invoice_id` (`invoice_id`),
  KEY `policy_id` (`policy_id`),
  CONSTRAINT `insurance_claims_ibfk_1` FOREIGN KEY (`invoice_id`) REFERENCES `billing_invoices` (`invoice_id`),
  CONSTRAINT `insurance_claims_ibfk_2` FOREIGN KEY (`policy_id`) REFERENCES `patient_insurance_policies` (`policy_id`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `hospital`.`insurance_claims`
--

/*!40000 ALTER TABLE `insurance_claims` DISABLE KEYS */;
/*!40000 ALTER TABLE `insurance_claims` ENABLE KEYS */;


--
-- Table structure for table `hospital`.`insurances`
--

DROP TABLE IF EXISTS `insurances`;
CREATE TABLE `insurances` (
  `insurance_id` bigint(20) NOT NULL AUTO_INCREMENT,
  `name` varchar(255) NOT NULL,
  `contact_person` varchar(255) DEFAULT NULL,
  `phone_number` varchar(20) DEFAULT NULL,
  `email` varchar(100) DEFAULT NULL,
  `address` text,
  `is_active` tinyint(1) DEFAULT '1',
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `created_by` bigint(20) DEFAULT NULL,
  `updated_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  `updated_by` bigint(20) DEFAULT NULL,
  PRIMARY KEY (`insurance_id`),
  UNIQUE KEY `name` (`name`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `hospital`.`insurances`
--

/*!40000 ALTER TABLE `insurances` DISABLE KEYS */;
/*!40000 ALTER TABLE `insurances` ENABLE KEYS */;


--
-- Table structure for table `hospital`.`inventory_items`
--

DROP TABLE IF EXISTS `inventory_items`;
CREATE TABLE `inventory_items` (
  `item_id` bigint(20) NOT NULL AUTO_INCREMENT,
  `hospital_id` bigint(20) NOT NULL,
  `item_name` varchar(255) NOT NULL,
  `item_type` varchar(100) NOT NULL,
  `description` text,
  `unit_of_measure` varchar(50) DEFAULT NULL,
  `reorder_point` int(11) DEFAULT NULL,
  `current_stock` int(11) NOT NULL DEFAULT '0',
  `unit_cost` decimal(10,2) DEFAULT NULL,
  `supplier_id` bigint(20) DEFAULT NULL,
  `is_active` tinyint(1) DEFAULT '1',
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `created_by` bigint(20) DEFAULT NULL,
  `updated_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  `updated_by` bigint(20) DEFAULT NULL,
  PRIMARY KEY (`item_id`),
  KEY `hospital_id` (`hospital_id`),
  KEY `supplier_id` (`supplier_id`),
  CONSTRAINT `inventory_items_ibfk_1` FOREIGN KEY (`hospital_id`) REFERENCES `hospitals` (`hospital_id`),
  CONSTRAINT `inventory_items_ibfk_2` FOREIGN KEY (`supplier_id`) REFERENCES `suppliers` (`supplier_id`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `hospital`.`inventory_items`
--

/*!40000 ALTER TABLE `inventory_items` DISABLE KEYS */;
/*!40000 ALTER TABLE `inventory_items` ENABLE KEYS */;


--
-- Table structure for table `hospital`.`invoice_details`
--

DROP TABLE IF EXISTS `invoice_details`;
CREATE TABLE `invoice_details` (
  `invoice_detail_id` bigint(20) NOT NULL AUTO_INCREMENT,
  `invoice_id` bigint(20) NOT NULL,
  `service_id` bigint(20) NOT NULL,
  `quantity` int(11) NOT NULL,
  `unit_price` decimal(10,2) NOT NULL,
  `line_total` decimal(10,2) NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `created_by` bigint(20) DEFAULT NULL,
  PRIMARY KEY (`invoice_detail_id`),
  UNIQUE KEY `invoice_id` (`invoice_id`,`service_id`),
  KEY `service_id` (`service_id`),
  CONSTRAINT `invoice_details_ibfk_1` FOREIGN KEY (`invoice_id`) REFERENCES `billing_invoices` (`invoice_id`),
  CONSTRAINT `invoice_details_ibfk_2` FOREIGN KEY (`service_id`) REFERENCES `services_rendered` (`service_id`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `hospital`.`invoice_details`
--

/*!40000 ALTER TABLE `invoice_details` DISABLE KEYS */;
/*!40000 ALTER TABLE `invoice_details` ENABLE KEYS */;


--
-- Table structure for table `hospital`.`item_batches`
--

DROP TABLE IF EXISTS `item_batches`;
CREATE TABLE `item_batches` (
  `batch_id` bigint(20) NOT NULL AUTO_INCREMENT,
  `item_id` bigint(20) NOT NULL,
  `batch_number` varchar(100) NOT NULL,
  `manufacturing_date` date DEFAULT NULL,
  `expiration_date` date DEFAULT NULL,
  `initial_quantity` int(11) NOT NULL,
  `current_quantity` int(11) NOT NULL,
  `location` varchar(100) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `created_by` bigint(20) DEFAULT NULL,
  `updated_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  `updated_by` bigint(20) DEFAULT NULL,
  PRIMARY KEY (`batch_id`),
  UNIQUE KEY `item_id` (`item_id`,`batch_number`),
  CONSTRAINT `item_batches_ibfk_1` FOREIGN KEY (`item_id`) REFERENCES `inventory_items` (`item_id`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `hospital`.`item_batches`
--

/*!40000 ALTER TABLE `item_batches` DISABLE KEYS */;
/*!40000 ALTER TABLE `item_batches` ENABLE KEYS */;


--
-- Table structure for table `hospital`.`lab_orders`
--

DROP TABLE IF EXISTS `lab_orders`;
CREATE TABLE `lab_orders` (
  `lab_order_id` bigint(20) NOT NULL AUTO_INCREMENT,
  `order_id` bigint(20) NOT NULL,
  `lab_test_id` bigint(20) NOT NULL,
  `sample_type` varchar(100) DEFAULT NULL,
  `collection_date_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  `test_status_id` bigint(20) NOT NULL,
  `result_date_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `result_notes` text,
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `created_by` bigint(20) DEFAULT NULL,
  `updated_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  `updated_by` bigint(20) DEFAULT NULL,
  PRIMARY KEY (`lab_order_id`),
  UNIQUE KEY `order_id` (`order_id`),
  KEY `lab_test_id` (`lab_test_id`),
  KEY `test_status_id` (`test_status_id`),
  CONSTRAINT `lab_orders_ibfk_1` FOREIGN KEY (`order_id`) REFERENCES `orders` (`order_id`),
  CONSTRAINT `lab_orders_ibfk_2` FOREIGN KEY (`lab_test_id`) REFERENCES `lab_tests` (`lab_test_id`),
  CONSTRAINT `lab_orders_ibfk_3` FOREIGN KEY (`test_status_id`) REFERENCES `enum_lookups` (`lookup_id`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `hospital`.`lab_orders`
--

/*!40000 ALTER TABLE `lab_orders` DISABLE KEYS */;
/*!40000 ALTER TABLE `lab_orders` ENABLE KEYS */;


--
-- Table structure for table `hospital`.`lab_results`
--

DROP TABLE IF EXISTS `lab_results`;
CREATE TABLE `lab_results` (
  `result_id` bigint(20) NOT NULL AUTO_INCREMENT,
  `lab_order_id` bigint(20) NOT NULL,
  `lab_test_id` bigint(20) NOT NULL,
  `patient_id` bigint(20) NOT NULL,
  `result_name` varchar(255) DEFAULT NULL,
  `result_value` varchar(255) DEFAULT NULL,
  `result_unit` varchar(50) DEFAULT NULL,
  `reference_range` varchar(255) DEFAULT NULL,
  `is_abnormal` tinyint(1) DEFAULT NULL,
  `technician_id` bigint(20) DEFAULT NULL,
  `result_date_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `blockchain_hash` varchar(64) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `created_by` bigint(20) DEFAULT NULL,
  `updated_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  `updated_by` bigint(20) DEFAULT NULL,
  PRIMARY KEY (`result_id`),
  UNIQUE KEY `blockchain_hash` (`blockchain_hash`),
  KEY `lab_order_id` (`lab_order_id`),
  KEY `lab_test_id` (`lab_test_id`),
  KEY `patient_id` (`patient_id`),
  KEY `technician_id` (`technician_id`),
  CONSTRAINT `lab_results_ibfk_1` FOREIGN KEY (`lab_order_id`) REFERENCES `lab_orders` (`lab_order_id`),
  CONSTRAINT `lab_results_ibfk_2` FOREIGN KEY (`lab_test_id`) REFERENCES `lab_tests` (`lab_test_id`),
  CONSTRAINT `lab_results_ibfk_3` FOREIGN KEY (`patient_id`) REFERENCES `patients` (`patient_id`),
  CONSTRAINT `lab_results_ibfk_4` FOREIGN KEY (`technician_id`) REFERENCES `users` (`user_id`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `hospital`.`lab_results`
--

/*!40000 ALTER TABLE `lab_results` DISABLE KEYS */;
/*!40000 ALTER TABLE `lab_results` ENABLE KEYS */;


--
-- Table structure for table `hospital`.`lab_tests`
--

DROP TABLE IF EXISTS `lab_tests`;
CREATE TABLE `lab_tests` (
  `lab_test_id` bigint(20) NOT NULL AUTO_INCREMENT,
  `test_name` varchar(255) NOT NULL,
  `description` text,
  `normal_range` varchar(255) DEFAULT NULL,
  `unit` varchar(50) DEFAULT NULL,
  `is_active` tinyint(1) DEFAULT '1',
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `created_by` bigint(20) DEFAULT NULL,
  `updated_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  `updated_by` bigint(20) DEFAULT NULL,
  PRIMARY KEY (`lab_test_id`),
  UNIQUE KEY `test_name` (`test_name`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `hospital`.`lab_tests`
--

/*!40000 ALTER TABLE `lab_tests` DISABLE KEYS */;
/*!40000 ALTER TABLE `lab_tests` ENABLE KEYS */;


--
-- Table structure for table `hospital`.`medical_records`
--

DROP TABLE IF EXISTS `medical_records`;
CREATE TABLE `medical_records` (
  `record_id` bigint(20) NOT NULL AUTO_INCREMENT,
  `patient_id` bigint(20) NOT NULL,
  `first_admission_id` bigint(20) DEFAULT NULL,
  `last_admission_id` bigint(20) DEFAULT NULL,
  `blockchain_hash` varchar(64) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `created_by` bigint(20) DEFAULT NULL,
  `updated_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  `updated_by` bigint(20) DEFAULT NULL,
  PRIMARY KEY (`record_id`),
  UNIQUE KEY `patient_id` (`patient_id`),
  UNIQUE KEY `blockchain_hash` (`blockchain_hash`),
  KEY `first_admission_id` (`first_admission_id`),
  KEY `last_admission_id` (`last_admission_id`),
  CONSTRAINT `medical_records_ibfk_1` FOREIGN KEY (`patient_id`) REFERENCES `patients` (`patient_id`),
  CONSTRAINT `medical_records_ibfk_2` FOREIGN KEY (`first_admission_id`) REFERENCES `admissions` (`admission_id`),
  CONSTRAINT `medical_records_ibfk_3` FOREIGN KEY (`last_admission_id`) REFERENCES `admissions` (`admission_id`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `hospital`.`medical_records`
--

/*!40000 ALTER TABLE `medical_records` DISABLE KEYS */;
/*!40000 ALTER TABLE `medical_records` ENABLE KEYS */;


--
-- Table structure for table `hospital`.`medication_orders`
--

DROP TABLE IF EXISTS `medication_orders`;
CREATE TABLE `medication_orders` (
  `med_order_id` bigint(20) NOT NULL AUTO_INCREMENT,
  `order_id` bigint(20) NOT NULL,
  `medication_id` bigint(20) NOT NULL,
  `dosage` varchar(100) DEFAULT NULL,
  `frequency` varchar(100) DEFAULT NULL,
  `route` varchar(100) DEFAULT NULL,
  `duration` varchar(100) DEFAULT NULL,
  `quantity` int(11) DEFAULT NULL,
  `dispensed_quantity` int(11) DEFAULT NULL,
  `instructions` text,
  `is_prn` tinyint(1) DEFAULT '0',
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `created_by` bigint(20) DEFAULT NULL,
  `updated_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  `updated_by` bigint(20) DEFAULT NULL,
  PRIMARY KEY (`med_order_id`),
  UNIQUE KEY `order_id` (`order_id`),
  KEY `medication_id` (`medication_id`),
  CONSTRAINT `medication_orders_ibfk_1` FOREIGN KEY (`order_id`) REFERENCES `orders` (`order_id`),
  CONSTRAINT `medication_orders_ibfk_2` FOREIGN KEY (`medication_id`) REFERENCES `medications` (`medication_id`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `hospital`.`medication_orders`
--

/*!40000 ALTER TABLE `medication_orders` DISABLE KEYS */;
/*!40000 ALTER TABLE `medication_orders` ENABLE KEYS */;


--
-- Table structure for table `hospital`.`medications`
--

DROP TABLE IF EXISTS `medications`;
CREATE TABLE `medications` (
  `medication_id` bigint(20) NOT NULL AUTO_INCREMENT,
  `name` varchar(255) NOT NULL,
  `generic_name` varchar(255) DEFAULT NULL,
  `dosage_form` varchar(100) DEFAULT NULL,
  `strength` varchar(100) DEFAULT NULL,
  `unit` varchar(50) DEFAULT NULL,
  `manufacturer` varchar(255) DEFAULT NULL,
  `is_active` tinyint(1) DEFAULT '1',
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `created_by` bigint(20) DEFAULT NULL,
  `updated_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  `updated_by` bigint(20) DEFAULT NULL,
  PRIMARY KEY (`medication_id`),
  UNIQUE KEY `name` (`name`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `hospital`.`medications`
--

/*!40000 ALTER TABLE `medications` DISABLE KEYS */;
/*!40000 ALTER TABLE `medications` ENABLE KEYS */;


--
-- Table structure for table `hospital`.`orders`
--

DROP TABLE IF EXISTS `orders`;
CREATE TABLE `orders` (
  `order_id` bigint(20) NOT NULL AUTO_INCREMENT,
  `encounter_id` bigint(20) NOT NULL,
  `patient_id` bigint(20) NOT NULL,
  `doctor_id` bigint(20) NOT NULL,
  `order_type_id` bigint(20) NOT NULL,
  `order_date_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `order_status` varchar(50) NOT NULL,
  `notes` text,
  `blockchain_hash` varchar(64) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `created_by` bigint(20) DEFAULT NULL,
  `updated_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  `updated_by` bigint(20) DEFAULT NULL,
  PRIMARY KEY (`order_id`),
  UNIQUE KEY `blockchain_hash` (`blockchain_hash`),
  KEY `encounter_id` (`encounter_id`),
  KEY `patient_id` (`patient_id`),
  KEY `doctor_id` (`doctor_id`),
  KEY `order_type_id` (`order_type_id`),
  CONSTRAINT `orders_ibfk_1` FOREIGN KEY (`encounter_id`) REFERENCES `patient_encounters` (`encounter_id`),
  CONSTRAINT `orders_ibfk_2` FOREIGN KEY (`patient_id`) REFERENCES `patients` (`patient_id`),
  CONSTRAINT `orders_ibfk_3` FOREIGN KEY (`doctor_id`) REFERENCES `users` (`user_id`),
  CONSTRAINT `orders_ibfk_4` FOREIGN KEY (`order_type_id`) REFERENCES `enum_lookups` (`lookup_id`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `hospital`.`orders`
--

/*!40000 ALTER TABLE `orders` DISABLE KEYS */;
/*!40000 ALTER TABLE `orders` ENABLE KEYS */;


--
-- Table structure for table `hospital`.`patient_encounters`
--

DROP TABLE IF EXISTS `patient_encounters`;
CREATE TABLE `patient_encounters` (
  `encounter_id` bigint(20) NOT NULL AUTO_INCREMENT,
  `record_id` bigint(20) NOT NULL,
  `patient_id` bigint(20) NOT NULL,
  `doctor_id` bigint(20) NOT NULL,
  `appointment_id` bigint(20) DEFAULT NULL,
  `encounter_date_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `chief_complaint` text,
  `history_of_present_illness` text,
  `physical_examination` text,
  `diagnosis_code` varchar(50) DEFAULT NULL,
  `diagnosis_description` text,
  `treatment_plan` text,
  `notes` text,
  `blockchain_hash` varchar(64) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `created_by` bigint(20) DEFAULT NULL,
  `updated_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  `updated_by` bigint(20) DEFAULT NULL,
  PRIMARY KEY (`encounter_id`),
  UNIQUE KEY `blockchain_hash` (`blockchain_hash`),
  KEY `record_id` (`record_id`),
  KEY `patient_id` (`patient_id`),
  KEY `doctor_id` (`doctor_id`),
  KEY `appointment_id` (`appointment_id`),
  CONSTRAINT `patient_encounters_ibfk_1` FOREIGN KEY (`record_id`) REFERENCES `medical_records` (`record_id`),
  CONSTRAINT `patient_encounters_ibfk_2` FOREIGN KEY (`patient_id`) REFERENCES `patients` (`patient_id`),
  CONSTRAINT `patient_encounters_ibfk_3` FOREIGN KEY (`doctor_id`) REFERENCES `users` (`user_id`),
  CONSTRAINT `patient_encounters_ibfk_4` FOREIGN KEY (`appointment_id`) REFERENCES `appointments` (`appointment_id`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `hospital`.`patient_encounters`
--

/*!40000 ALTER TABLE `patient_encounters` DISABLE KEYS */;
/*!40000 ALTER TABLE `patient_encounters` ENABLE KEYS */;


--
-- Table structure for table `hospital`.`patient_insurance_policies`
--

DROP TABLE IF EXISTS `patient_insurance_policies`;
CREATE TABLE `patient_insurance_policies` (
  `policy_id` bigint(20) NOT NULL AUTO_INCREMENT,
  `patient_id` bigint(20) NOT NULL,
  `insurance_id` bigint(20) NOT NULL,
  `policy_number` varchar(100) NOT NULL,
  `group_number` varchar(100) DEFAULT NULL,
  `effective_date` date DEFAULT NULL,
  `expiration_date` date DEFAULT NULL,
  `is_primary` tinyint(1) DEFAULT '1',
  `is_active` tinyint(1) DEFAULT '1',
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `created_by` bigint(20) DEFAULT NULL,
  `updated_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  `updated_by` bigint(20) DEFAULT NULL,
  PRIMARY KEY (`policy_id`),
  UNIQUE KEY `patient_id` (`patient_id`,`policy_number`),
  KEY `insurance_id` (`insurance_id`),
  CONSTRAINT `patient_insurance_policies_ibfk_1` FOREIGN KEY (`patient_id`) REFERENCES `patients` (`patient_id`),
  CONSTRAINT `patient_insurance_policies_ibfk_2` FOREIGN KEY (`insurance_id`) REFERENCES `insurances` (`insurance_id`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `hospital`.`patient_insurance_policies`
--

/*!40000 ALTER TABLE `patient_insurance_policies` DISABLE KEYS */;
/*!40000 ALTER TABLE `patient_insurance_policies` ENABLE KEYS */;


--
-- Table structure for table `hospital`.`patients`
--

DROP TABLE IF EXISTS `patients`;
CREATE TABLE `patients` (
  `patient_id` bigint(20) NOT NULL AUTO_INCREMENT,
  `hospital_id` bigint(20) NOT NULL,
  `first_name` varchar(100) NOT NULL,
  `last_name` varchar(100) NOT NULL,
  `date_of_birth` date NOT NULL,
  `gender_id` bigint(20) NOT NULL,
  `address` varchar(255) DEFAULT NULL,
  `city` varchar(100) DEFAULT NULL,
  `state` varchar(100) DEFAULT NULL,
  `zip_code` varchar(20) DEFAULT NULL,
  `phone_number` varchar(20) NOT NULL,
  `email` varchar(100) DEFAULT NULL,
  `emergency_contact_name` varchar(255) DEFAULT NULL,
  `emergency_contact_phone` varchar(20) DEFAULT NULL,
  `national_id_number` varchar(50) DEFAULT NULL,
  `blockchain_hash` varchar(64) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `created_by` bigint(20) DEFAULT NULL,
  `updated_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  `updated_by` bigint(20) DEFAULT NULL,
  `is_active` tinyint(1) DEFAULT '1',
  PRIMARY KEY (`patient_id`),
  UNIQUE KEY `national_id_number` (`national_id_number`),
  UNIQUE KEY `blockchain_hash` (`blockchain_hash`),
  KEY `hospital_id` (`hospital_id`),
  KEY `gender_id` (`gender_id`),
  CONSTRAINT `patients_ibfk_1` FOREIGN KEY (`hospital_id`) REFERENCES `hospitals` (`hospital_id`),
  CONSTRAINT `patients_ibfk_2` FOREIGN KEY (`gender_id`) REFERENCES `enum_lookups` (`lookup_id`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `hospital`.`patients`
--

/*!40000 ALTER TABLE `patients` DISABLE KEYS */;
/*!40000 ALTER TABLE `patients` ENABLE KEYS */;


--
-- Table structure for table `hospital`.`payments`
--

DROP TABLE IF EXISTS `payments`;
CREATE TABLE `payments` (
  `payment_id` bigint(20) NOT NULL AUTO_INCREMENT,
  `invoice_id` bigint(20) NOT NULL,
  `patient_id` bigint(20) NOT NULL,
  `payment_date` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `amount` decimal(10,2) NOT NULL,
  `payment_method` varchar(50) DEFAULT NULL,
  `transaction_reference` varchar(100) DEFAULT NULL,
  `blockchain_hash` varchar(64) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `created_by` bigint(20) DEFAULT NULL,
  PRIMARY KEY (`payment_id`),
  UNIQUE KEY `blockchain_hash` (`blockchain_hash`),
  KEY `invoice_id` (`invoice_id`),
  KEY `patient_id` (`patient_id`),
  CONSTRAINT `payments_ibfk_1` FOREIGN KEY (`invoice_id`) REFERENCES `billing_invoices` (`invoice_id`),
  CONSTRAINT `payments_ibfk_2` FOREIGN KEY (`patient_id`) REFERENCES `patients` (`patient_id`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `hospital`.`payments`
--

/*!40000 ALTER TABLE `payments` DISABLE KEYS */;
/*!40000 ALTER TABLE `payments` ENABLE KEYS */;


--
-- Table structure for table `hospital`.`purchase_order_items`
--

DROP TABLE IF EXISTS `purchase_order_items`;
CREATE TABLE `purchase_order_items` (
  `po_item_id` bigint(20) NOT NULL AUTO_INCREMENT,
  `po_id` bigint(20) NOT NULL,
  `item_id` bigint(20) NOT NULL,
  `ordered_quantity` int(11) NOT NULL,
  `received_quantity` int(11) DEFAULT '0',
  `unit_price` decimal(10,2) NOT NULL,
  `line_total` decimal(10,2) NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`po_item_id`),
  UNIQUE KEY `po_id` (`po_id`,`item_id`),
  KEY `item_id` (`item_id`),
  CONSTRAINT `purchase_order_items_ibfk_1` FOREIGN KEY (`po_id`) REFERENCES `purchase_orders` (`po_id`),
  CONSTRAINT `purchase_order_items_ibfk_2` FOREIGN KEY (`item_id`) REFERENCES `inventory_items` (`item_id`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `hospital`.`purchase_order_items`
--

/*!40000 ALTER TABLE `purchase_order_items` DISABLE KEYS */;
/*!40000 ALTER TABLE `purchase_order_items` ENABLE KEYS */;


--
-- Table structure for table `hospital`.`purchase_orders`
--

DROP TABLE IF EXISTS `purchase_orders`;
CREATE TABLE `purchase_orders` (
  `po_id` bigint(20) NOT NULL AUTO_INCREMENT,
  `hospital_id` bigint(20) NOT NULL,
  `supplier_id` bigint(20) NOT NULL,
  `order_date` date NOT NULL,
  `delivery_date` date DEFAULT NULL,
  `total_amount` decimal(10,2) NOT NULL,
  `status` varchar(50) NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `created_by` bigint(20) DEFAULT NULL,
  `updated_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  `updated_by` bigint(20) DEFAULT NULL,
  PRIMARY KEY (`po_id`),
  KEY `hospital_id` (`hospital_id`),
  KEY `supplier_id` (`supplier_id`),
  CONSTRAINT `purchase_orders_ibfk_1` FOREIGN KEY (`hospital_id`) REFERENCES `hospitals` (`hospital_id`),
  CONSTRAINT `purchase_orders_ibfk_2` FOREIGN KEY (`supplier_id`) REFERENCES `suppliers` (`supplier_id`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `hospital`.`purchase_orders`
--

/*!40000 ALTER TABLE `purchase_orders` DISABLE KEYS */;
/*!40000 ALTER TABLE `purchase_orders` ENABLE KEYS */;


--
-- Table structure for table `hospital`.`radiology_orders`
--

DROP TABLE IF EXISTS `radiology_orders`;
CREATE TABLE `radiology_orders` (
  `radio_order_id` bigint(20) NOT NULL AUTO_INCREMENT,
  `order_id` bigint(20) NOT NULL,
  `procedure_id` bigint(20) NOT NULL,
  `study_date_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  `radiologist_id` bigint(20) DEFAULT NULL,
  `status` varchar(50) NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `created_by` bigint(20) DEFAULT NULL,
  `updated_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  `updated_by` bigint(20) DEFAULT NULL,
  PRIMARY KEY (`radio_order_id`),
  UNIQUE KEY `order_id` (`order_id`),
  KEY `procedure_id` (`procedure_id`),
  KEY `radiologist_id` (`radiologist_id`),
  CONSTRAINT `radiology_orders_ibfk_1` FOREIGN KEY (`order_id`) REFERENCES `orders` (`order_id`),
  CONSTRAINT `radiology_orders_ibfk_2` FOREIGN KEY (`procedure_id`) REFERENCES `radiology_procedures` (`procedure_id`),
  CONSTRAINT `radiology_orders_ibfk_3` FOREIGN KEY (`radiologist_id`) REFERENCES `users` (`user_id`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `hospital`.`radiology_orders`
--

/*!40000 ALTER TABLE `radiology_orders` DISABLE KEYS */;
/*!40000 ALTER TABLE `radiology_orders` ENABLE KEYS */;


--
-- Table structure for table `hospital`.`radiology_procedures`
--

DROP TABLE IF EXISTS `radiology_procedures`;
CREATE TABLE `radiology_procedures` (
  `procedure_id` bigint(20) NOT NULL AUTO_INCREMENT,
  `name` varchar(255) NOT NULL,
  `description` text,
  `body_part` varchar(100) DEFAULT NULL,
  `is_active` tinyint(1) DEFAULT '1',
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `created_by` bigint(20) DEFAULT NULL,
  `updated_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  `updated_by` bigint(20) DEFAULT NULL,
  PRIMARY KEY (`procedure_id`),
  UNIQUE KEY `name` (`name`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `hospital`.`radiology_procedures`
--

/*!40000 ALTER TABLE `radiology_procedures` DISABLE KEYS */;
/*!40000 ALTER TABLE `radiology_procedures` ENABLE KEYS */;


--
-- Table structure for table `hospital`.`radiology_reports`
--

DROP TABLE IF EXISTS `radiology_reports`;
CREATE TABLE `radiology_reports` (
  `report_id` bigint(20) NOT NULL AUTO_INCREMENT,
  `radio_order_id` bigint(20) NOT NULL,
  `radiologist_id` bigint(20) NOT NULL,
  `report_date_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `findings` text,
  `impressions` text,
  `recommendations` text,
  `image_storage_path` varchar(255) DEFAULT NULL,
  `blockchain_hash` varchar(64) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `created_by` bigint(20) DEFAULT NULL,
  `updated_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  `updated_by` bigint(20) DEFAULT NULL,
  PRIMARY KEY (`report_id`),
  UNIQUE KEY `radio_order_id` (`radio_order_id`),
  UNIQUE KEY `blockchain_hash` (`blockchain_hash`),
  KEY `radiologist_id` (`radiologist_id`),
  CONSTRAINT `radiology_reports_ibfk_1` FOREIGN KEY (`radio_order_id`) REFERENCES `radiology_orders` (`radio_order_id`),
  CONSTRAINT `radiology_reports_ibfk_2` FOREIGN KEY (`radiologist_id`) REFERENCES `users` (`user_id`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `hospital`.`radiology_reports`
--

/*!40000 ALTER TABLE `radiology_reports` DISABLE KEYS */;
/*!40000 ALTER TABLE `radiology_reports` ENABLE KEYS */;


--
-- Table structure for table `hospital`.`roles`
--

DROP TABLE IF EXISTS `roles`;
CREATE TABLE `roles` (
  `role_id` bigint(20) NOT NULL AUTO_INCREMENT,
  `role_name` varchar(50) NOT NULL,
  `description` text,
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `created_by` bigint(20) DEFAULT NULL,
  `updated_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  `updated_by` bigint(20) DEFAULT NULL,
  PRIMARY KEY (`role_id`),
  UNIQUE KEY `role_name` (`role_name`)
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=latin1;

--
-- Dumping data for table `hospital`.`roles`
--

/*!40000 ALTER TABLE `roles` DISABLE KEYS */;
INSERT INTO `roles` (`role_id`,`role_name`,`description`,`created_at`,`created_by`,`updated_at`,`updated_by`) VALUES 
 (1,'Admin','System Administrator with full control','2025-07-27 23:20:11',NULL,'2025-07-27 23:20:11',NULL),
 (2,'Doctor','Healthcare provider who diagnoses and treats patients','2025-07-27 23:20:11',NULL,'2025-07-27 23:20:11',NULL),
 (3,'Nurse','Provides direct patient care','2025-07-27 23:20:11',NULL,'2025-07-27 23:20:11',NULL),
 (4,'Receptionist','Manages patient appointments and registration','2025-07-27 23:20:11',NULL,'2025-07-27 23:20:11',NULL),
 (5,'Lab Technician','Performs laboratory tests','2025-07-27 23:20:11',NULL,'2025-07-27 23:20:11',NULL),
 (6,'Pharmacist','Dispenses medications','2025-07-27 23:20:11',NULL,'2025-07-27 23:20:11',NULL),
 (7,'Radiologist','Interprets medical images','2025-07-27 23:20:11',NULL,'2025-07-27 23:20:11',NULL),
 (8,'Billing Officer','Manages billing and invoicing','2025-07-27 23:20:11',NULL,'2025-07-27 23:20:11',NULL),
 (9,'Inventory Manager','Manages hospital inventory','2025-07-27 23:20:11',NULL,'2025-07-27 23:20:11',NULL),
 (10,'Patient','Patient portal user','2025-07-27 23:20:11',NULL,'2025-07-27 23:20:11',NULL);
/*!40000 ALTER TABLE `roles` ENABLE KEYS */;


--
-- Table structure for table `hospital`.`rooms`
--

DROP TABLE IF EXISTS `rooms`;
CREATE TABLE `rooms` (
  `room_id` bigint(20) NOT NULL AUTO_INCREMENT,
  `hospital_id` bigint(20) NOT NULL,
  `room_number` varchar(50) NOT NULL,
  `room_type` varchar(50) DEFAULT NULL,
  `capacity` int(11) DEFAULT NULL,
  `is_available` tinyint(1) DEFAULT '1',
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `created_by` bigint(20) DEFAULT NULL,
  `updated_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  `updated_by` bigint(20) DEFAULT NULL,
  PRIMARY KEY (`room_id`),
  KEY `hospital_id` (`hospital_id`),
  CONSTRAINT `rooms_ibfk_1` FOREIGN KEY (`hospital_id`) REFERENCES `hospitals` (`hospital_id`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `hospital`.`rooms`
--

/*!40000 ALTER TABLE `rooms` DISABLE KEYS */;
/*!40000 ALTER TABLE `rooms` ENABLE KEYS */;


--
-- Table structure for table `hospital`.`services_rendered`
--

DROP TABLE IF EXISTS `services_rendered`;
CREATE TABLE `services_rendered` (
  `service_id` bigint(20) NOT NULL AUTO_INCREMENT,
  `encounter_id` bigint(20) NOT NULL,
  `patient_id` bigint(20) NOT NULL,
  `service_type` varchar(100) NOT NULL,
  `service_description` text,
  `service_code` varchar(50) DEFAULT NULL,
  `quantity` int(11) DEFAULT '1',
  `unit_price` decimal(10,2) NOT NULL,
  `total_amount` decimal(10,2) NOT NULL,
  `service_date_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `created_by` bigint(20) DEFAULT NULL,
  `updated_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  `updated_by` bigint(20) DEFAULT NULL,
  PRIMARY KEY (`service_id`),
  KEY `encounter_id` (`encounter_id`),
  KEY `patient_id` (`patient_id`),
  CONSTRAINT `services_rendered_ibfk_1` FOREIGN KEY (`encounter_id`) REFERENCES `patient_encounters` (`encounter_id`),
  CONSTRAINT `services_rendered_ibfk_2` FOREIGN KEY (`patient_id`) REFERENCES `patients` (`patient_id`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `hospital`.`services_rendered`
--

/*!40000 ALTER TABLE `services_rendered` DISABLE KEYS */;
/*!40000 ALTER TABLE `services_rendered` ENABLE KEYS */;


--
-- Table structure for table `hospital`.`stock_transactions`
--

DROP TABLE IF EXISTS `stock_transactions`;
CREATE TABLE `stock_transactions` (
  `transaction_id` bigint(20) NOT NULL AUTO_INCREMENT,
  `item_id` bigint(20) NOT NULL,
  `transaction_type` varchar(50) NOT NULL,
  `quantity_change` int(11) NOT NULL,
  `new_stock_level` int(11) NOT NULL,
  `transaction_date_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `reason` text,
  `source_reference` varchar(255) DEFAULT NULL,
  `blockchain_hash` varchar(64) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `created_by` bigint(20) DEFAULT NULL,
  PRIMARY KEY (`transaction_id`),
  UNIQUE KEY `blockchain_hash` (`blockchain_hash`),
  KEY `item_id` (`item_id`),
  CONSTRAINT `stock_transactions_ibfk_1` FOREIGN KEY (`item_id`) REFERENCES `inventory_items` (`item_id`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `hospital`.`stock_transactions`
--

/*!40000 ALTER TABLE `stock_transactions` DISABLE KEYS */;
/*!40000 ALTER TABLE `stock_transactions` ENABLE KEYS */;


--
-- Table structure for table `hospital`.`suppliers`
--

DROP TABLE IF EXISTS `suppliers`;
CREATE TABLE `suppliers` (
  `supplier_id` bigint(20) NOT NULL AUTO_INCREMENT,
  `name` varchar(255) NOT NULL,
  `contact_person` varchar(255) DEFAULT NULL,
  `phone_number` varchar(20) DEFAULT NULL,
  `email` varchar(100) DEFAULT NULL,
  `address` text,
  `is_active` tinyint(1) DEFAULT '1',
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `created_by` bigint(20) DEFAULT NULL,
  `updated_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  `updated_by` bigint(20) DEFAULT NULL,
  PRIMARY KEY (`supplier_id`),
  UNIQUE KEY `name` (`name`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `hospital`.`suppliers`
--

/*!40000 ALTER TABLE `suppliers` DISABLE KEYS */;
/*!40000 ALTER TABLE `suppliers` ENABLE KEYS */;


--
-- Table structure for table `hospital`.`treatment_protocols`
--

DROP TABLE IF EXISTS `treatment_protocols`;
CREATE TABLE `treatment_protocols` (
  `protocol_id` bigint(20) NOT NULL AUTO_INCREMENT,
  `name` varchar(255) NOT NULL,
  `description` text,
  `medical_condition` varchar(255) DEFAULT NULL,
  `guidelines` text,
  `is_active` tinyint(1) DEFAULT '1',
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `created_by` bigint(20) DEFAULT NULL,
  `updated_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  `updated_by` bigint(20) DEFAULT NULL,
  PRIMARY KEY (`protocol_id`),
  UNIQUE KEY `name` (`name`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `hospital`.`treatment_protocols`
--

/*!40000 ALTER TABLE `treatment_protocols` DISABLE KEYS */;
/*!40000 ALTER TABLE `treatment_protocols` ENABLE KEYS */;


--
-- Table structure for table `hospital`.`user_biometrics`
--

DROP TABLE IF EXISTS `user_biometrics`;
CREATE TABLE `user_biometrics` (
  `biometric_id` bigint(20) NOT NULL AUTO_INCREMENT,
  `user_id` bigint(20) NOT NULL,
  `biometric_type` varchar(50) NOT NULL,
  `biometric_template_hash` varchar(255) NOT NULL,
  `enrollment_date` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `is_active` tinyint(1) DEFAULT '1',
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `created_by` bigint(20) DEFAULT NULL,
  `updated_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  `updated_by` bigint(20) DEFAULT NULL,
  PRIMARY KEY (`biometric_id`),
  UNIQUE KEY `user_id` (`user_id`),
  CONSTRAINT `user_biometrics_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`user_id`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `hospital`.`user_biometrics`
--

/*!40000 ALTER TABLE `user_biometrics` DISABLE KEYS */;
/*!40000 ALTER TABLE `user_biometrics` ENABLE KEYS */;


--
-- Table structure for table `hospital`.`user_roles`
--

DROP TABLE IF EXISTS `user_roles`;
CREATE TABLE `user_roles` (
  `user_id` bigint(20) NOT NULL,
  `role_id` bigint(20) NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `created_by` bigint(20) DEFAULT NULL,
  PRIMARY KEY (`user_id`,`role_id`),
  KEY `role_id` (`role_id`),
  CONSTRAINT `user_roles_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`user_id`),
  CONSTRAINT `user_roles_ibfk_2` FOREIGN KEY (`role_id`) REFERENCES `roles` (`role_id`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `hospital`.`user_roles`
--

/*!40000 ALTER TABLE `user_roles` DISABLE KEYS */;
/*!40000 ALTER TABLE `user_roles` ENABLE KEYS */;


--
-- Table structure for table `hospital`.`users`
--

DROP TABLE IF EXISTS `users`;
CREATE TABLE `users` (
  `user_id` bigint(20) NOT NULL AUTO_INCREMENT,
  `username` varchar(100) NOT NULL,
  `password_hash` varchar(255) NOT NULL,
  `email` varchar(100) DEFAULT NULL,
  `phone_number` varchar(20) DEFAULT NULL,
  `first_name` varchar(100) DEFAULT NULL,
  `last_name` varchar(100) DEFAULT NULL,
  `hospital_id` bigint(20) DEFAULT NULL,
  `department_id` bigint(20) DEFAULT NULL,
  `is_active` tinyint(1) DEFAULT '1',
  `last_login_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  `blockchain_hash` varchar(64) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `created_by` bigint(20) DEFAULT NULL,
  `updated_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  `updated_by` bigint(20) DEFAULT NULL,
  PRIMARY KEY (`user_id`),
  UNIQUE KEY `username` (`username`),
  UNIQUE KEY `email` (`email`),
  UNIQUE KEY `blockchain_hash` (`blockchain_hash`),
  KEY `hospital_id` (`hospital_id`),
  KEY `department_id` (`department_id`),
  KEY `fk_users_created_by` (`created_by`),
  KEY `fk_users_updated_by` (`updated_by`),
  CONSTRAINT `fk_users_created_by` FOREIGN KEY (`created_by`) REFERENCES `users` (`user_id`),
  CONSTRAINT `fk_users_updated_by` FOREIGN KEY (`updated_by`) REFERENCES `users` (`user_id`),
  CONSTRAINT `users_ibfk_1` FOREIGN KEY (`hospital_id`) REFERENCES `hospitals` (`hospital_id`),
  CONSTRAINT `users_ibfk_2` FOREIGN KEY (`department_id`) REFERENCES `departments` (`department_id`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `hospital`.`users`
--

/*!40000 ALTER TABLE `users` DISABLE KEYS */;
/*!40000 ALTER TABLE `users` ENABLE KEYS */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
