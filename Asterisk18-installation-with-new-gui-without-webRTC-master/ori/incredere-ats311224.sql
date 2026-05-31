-- MariaDB dump 10.19  Distrib 10.5.22-MariaDB, for Linux (x86_64)
--
-- Host: localhost    Database: incredere
-- ------------------------------------------------------
-- Server version	10.5.22-MariaDB

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;

--
-- Table structure for table `alghanim_users`
--

DROP TABLE IF EXISTS `alghanim_users`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `alghanim_users` (
  `id_user` int(11) NOT NULL AUTO_INCREMENT,
  `name` varchar(60) NOT NULL,
  `email` varchar(250) NOT NULL,
  `password` varchar(128) NOT NULL,
  `user_type` enum('admin','agent','resercher','Doctor Covid 19','Doctor Consulting','Supervisor') NOT NULL,
  `campaignid` varchar(255) DEFAULT NULL,
  `usergroups` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`id_user`)
) ENGINE=MyISAM AUTO_INCREMENT=10 DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `alghanim_users`
--

LOCK TABLES `alghanim_users` WRITE;
/*!40000 ALTER TABLE `alghanim_users` DISABLE KEYS */;
INSERT INTO `alghanim_users` VALUES (2,'admin','admin','21232f297a57a5a743894a0e4a801fc3','admin',NULL,NULL),(8,'Nader Ahmad','Nader','d522ea698fcbb2ab39e848625d4d60f5','agent','INBOUT,serrem','ADMIN'),(9,'bushra','bushra','d4c087374202502b79118d9b7779a8fd','admin','',''),(7,'nesrin','nesrin','7e59e9acfdcbf30550a21dd44ee082ad','agent','INBOUT,serrem,testingT','ADMIN');
/*!40000 ALTER TABLE `alghanim_users` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `appointments`
--

DROP TABLE IF EXISTS `appointments`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `appointments` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `id_account` int(11) NOT NULL,
  `opp_id` int(11) DEFAULT NULL,
  `campaign_id` varchar(255) DEFAULT NULL,
  `mobile_number` varchar(55) NOT NULL,
  `source_name` varchar(100) DEFAULT NULL,
  `appbooked` varchar(55) DEFAULT NULL,
  `appointment_datetime` datetime DEFAULT NULL,
  `appointment_date` date DEFAULT NULL,
  `appointment_time` time DEFAULT NULL,
  `salesman` varchar(55) DEFAULT NULL,
  `agentname` varchar(55) DEFAULT NULL,
  `showroom` varchar(55) DEFAULT NULL,
  `servicecenter` varchar(100) DEFAULT NULL,
  `advisorname` varchar(55) DEFAULT NULL,
  `description` text DEFAULT NULL,
  `brand` varchar(55) DEFAULT NULL,
  `interest` varchar(55) DEFAULT NULL,
  `appointmenttype` varchar(55) DEFAULT NULL,
  `appointmentcode` varchar(55) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `delete_status` int(11) NOT NULL DEFAULT 0,
  PRIMARY KEY (`id`)
) ENGINE=MyISAM DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `appointments`
--

LOCK TABLES `appointments` WRITE;
/*!40000 ALTER TABLE `appointments` DISABLE KEYS */;
/*!40000 ALTER TABLE `appointments` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `callbackstatuslog`
--

DROP TABLE IF EXISTS `callbackstatuslog`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `callbackstatuslog` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `serialno` varchar(50) DEFAULT NULL,
  `phone` varchar(20) DEFAULT NULL,
  `starttime` varchar(30) DEFAULT NULL,
  `endtime` varchar(30) DEFAULT NULL,
  `status` varchar(20) DEFAULT NULL,
  `code` varchar(5) DEFAULT NULL,
  `listid` varchar(6) DEFAULT NULL,
  `date_added` timestamp NULL DEFAULT NULL,
  `talktime` varchar(30) DEFAULT NULL,
  `astaus` varchar(50) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `callbackstatuslog`
--

LOCK TABLES `callbackstatuslog` WRITE;
/*!40000 ALTER TABLE `callbackstatuslog` DISABLE KEYS */;
/*!40000 ALTER TABLE `callbackstatuslog` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `cec_leads`
--

DROP TABLE IF EXISTS `cec_leads`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `cec_leads` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `vin` varchar(55) DEFAULT NULL,
  `listid` int(11) DEFAULT NULL,
  `date_add` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`id`)
) ENGINE=MyISAM AUTO_INCREMENT=121193 DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `cec_leads`
--

LOCK TABLES `cec_leads` WRITE;
/*!40000 ALTER TABLE `cec_leads` DISABLE KEYS */;
/*!40000 ALTER TABLE `cec_leads` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `clear_leads`
--

DROP TABLE IF EXISTS `clear_leads`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `clear_leads` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `lead_id` varchar(10) DEFAULT NULL,
  `entry_date` varchar(20) DEFAULT NULL,
  `modify_date` varchar(20) DEFAULT NULL,
  `list_id` varchar(10) DEFAULT NULL,
  `status` varchar(15) DEFAULT NULL,
  `phone_number` varchar(15) DEFAULT NULL,
  `user` varchar(20) DEFAULT NULL,
  `called_count` varchar(10) DEFAULT NULL,
  `vin` varchar(25) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `batchno` varchar(30) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `clear_leads`
--

LOCK TABLES `clear_leads` WRITE;
/*!40000 ALTER TABLE `clear_leads` DISABLE KEYS */;
/*!40000 ALTER TABLE `clear_leads` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `dispo_status`
--

DROP TABLE IF EXISTS `dispo_status`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `dispo_status` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `mobile` varchar(30) DEFAULT NULL,
  `status` varchar(30) DEFAULT NULL,
  `record` text DEFAULT NULL,
  `response` text DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `dispo_status`
--

LOCK TABLES `dispo_status` WRITE;
/*!40000 ALTER TABLE `dispo_status` DISABLE KEYS */;
/*!40000 ALTER TABLE `dispo_status` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `enquiry_categories`
--

DROP TABLE IF EXISTS `enquiry_categories`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `enquiry_categories` (
  `id_enquiry_category` int(11) NOT NULL AUTO_INCREMENT,
  `category_name` varchar(255) CHARACTER SET latin1 COLLATE latin1_swedish_ci NOT NULL,
  `parent_id` int(11) NOT NULL,
  `category_type` int(11) NOT NULL,
  `leadid` varchar(55) DEFAULT NULL,
  `order_by` int(11) DEFAULT NULL,
  `mainid` int(11) DEFAULT NULL,
  PRIMARY KEY (`id_enquiry_category`)
) ENGINE=MyISAM DEFAULT CHARSET=utf16 COLLATE=utf16_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `enquiry_categories`
--

LOCK TABLES `enquiry_categories` WRITE;
/*!40000 ALTER TABLE `enquiry_categories` DISABLE KEYS */;
/*!40000 ALTER TABLE `enquiry_categories` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `leads_genreral`
--

DROP TABLE IF EXISTS `leads_genreral`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `leads_genreral` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `shipper_name` varchar(200) DEFAULT NULL,
  `phone_number` varchar(200) DEFAULT NULL,
  `awb_no` varchar(200) DEFAULT NULL,
  `consignee_name` varchar(200) DEFAULT NULL,
  `lead_id` varchar(30) DEFAULT NULL,
  `list_id` varchar(30) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `leads_genreral`
--

LOCK TABLES `leads_genreral` WRITE;
/*!40000 ALTER TABLE `leads_genreral` DISABLE KEYS */;
/*!40000 ALTER TABLE `leads_genreral` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `lists_log`
--

DROP TABLE IF EXISTS `lists_log`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `lists_log` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `log` text DEFAULT NULL,
  `listid` varchar(20) DEFAULT NULL,
  `userid` int(11) DEFAULT NULL,
  `ccreated_at` timestamp NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `lists_log`
--

LOCK TABLES `lists_log` WRITE;
/*!40000 ALTER TABLE `lists_log` DISABLE KEYS */;
/*!40000 ALTER TABLE `lists_log` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `migrations`
--

DROP TABLE IF EXISTS `migrations`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `migrations` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `migration` varchar(255) NOT NULL,
  `batch` int(11) NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `migrations`
--

LOCK TABLES `migrations` WRITE;
/*!40000 ALTER TABLE `migrations` DISABLE KEYS */;
/*!40000 ALTER TABLE `migrations` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `opportunity`
--

DROP TABLE IF EXISTS `opportunity`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `opportunity` (
  `id_opp` int(10) NOT NULL AUTO_INCREMENT,
  `id_account` int(10) NOT NULL,
  `id_vehicle` varchar(11) DEFAULT NULL,
  `id_process_lead` varchar(20) DEFAULT NULL,
  `ingroup` varchar(20) DEFAULT NULL,
  `campaign_id` varchar(255) NOT NULL,
  `appointment_booked` varchar(55) DEFAULT NULL,
  `appointment_date` date NOT NULL,
  `appointment_time` time NOT NULL,
  `call_status` varchar(50) NOT NULL,
  `transffered_name` varchar(255) NOT NULL,
  `id_no` varchar(100) DEFAULT NULL,
  `user_city` varchar(100) NOT NULL,
  `city_of_delivery` varchar(25) NOT NULL,
  `lead_city` varchar(45) DEFAULT NULL,
  `description` text NOT NULL,
  `id_agent` varchar(20) NOT NULL,
  `id_list` int(11) NOT NULL,
  `first_name` varchar(255) NOT NULL,
  `last_name` varchar(255) NOT NULL,
  `mobile_number` varchar(11) NOT NULL,
  `alternate_number` varchar(11) NOT NULL,
  `email_id` varchar(255) DEFAULT NULL,
  `email_alternate` varchar(100) NOT NULL,
  `address` varchar(65) NOT NULL,
  `category` varchar(100) NOT NULL,
  `date_add` datetime NOT NULL,
  `date_update` timestamp NOT NULL DEFAULT '0000-00-00 00:00:00',
  `source_process` varchar(25) DEFAULT NULL,
  `target_process` varchar(25) DEFAULT NULL,
  `status` varchar(100) DEFAULT NULL,
  `organization_name` varchar(255) NOT NULL,
  `fax` varchar(255) NOT NULL,
  `checked` int(2) NOT NULL,
  `wrong_number` int(11) NOT NULL,
  `contract_no` bigint(25) NOT NULL,
  `deactivation_date` date NOT NULL,
  `bs_type` varchar(255) NOT NULL,
  `past_due` decimal(11,5) NOT NULL,
  `age` int(11) NOT NULL,
  `collected_amount` decimal(11,5) NOT NULL,
  `activation_date` date NOT NULL,
  `deactivation_date1` date NOT NULL,
  `nationality` varchar(25) NOT NULL,
  `allocation_date` date NOT NULL,
  `collected_date` date NOT NULL,
  `current_outstanding` decimal(11,5) NOT NULL,
  `payment_type` varchar(100) NOT NULL,
  `type_of_profession` varchar(255) DEFAULT NULL,
  `occupation` enum('Doctor','Engineer','IT Professional','Lawyer','Teacher/Educationalist','Others','Not Informed') DEFAULT NULL,
  `reason_for_loan` varchar(255) DEFAULT NULL,
  `enquiry_category` int(11) DEFAULT NULL,
  `enquiry_subcategory` int(11) DEFAULT NULL,
  `enquiry_subcategory2` int(11) DEFAULT NULL,
  `enquiry_subcategory3` int(11) DEFAULT NULL,
  `recycif` int(11) NOT NULL DEFAULT 0,
  `recreason` varchar(100) DEFAULT NULL,
  `feedback` varchar(200) DEFAULT NULL,
  `feedback1` varchar(200) DEFAULT NULL,
  `feedback2` varchar(200) DEFAULT NULL,
  `feedback3` varchar(200) DEFAULT NULL,
  `next_expectation` timestamp NULL DEFAULT NULL,
  `next_calling_date` date NOT NULL,
  `ticket_id` varchar(100) NOT NULL,
  `wipno` varchar(50) DEFAULT NULL,
  `chassis` varchar(20) DEFAULT NULL,
  PRIMARY KEY (`id_opp`),
  KEY `index_status_call_status` (`status`,`call_status`),
  KEY `index_id_account` (`id_account`),
  KEY `index_id_process_lead` (`id_process_lead`),
  KEY `index_id_agent_call_status` (`id_agent`,`call_status`),
  KEY `idx_call_status` (`call_status`),
  KEY `idx_target_process` (`target_process`),
  KEY `idx_opp_mobile` (`mobile_number`),
  KEY `campaign_id` (`campaign_id`),
  KEY `id_company` (`wrong_number`),
  KEY `next_calling_date` (`next_calling_date`)
) ENGINE=MyISAM DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `opportunity`
--

LOCK TABLES `opportunity` WRITE;
/*!40000 ALTER TABLE `opportunity` DISABLE KEYS */;
/*!40000 ALTER TABLE `opportunity` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `users`
--

DROP TABLE IF EXISTS `users`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `users` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(255) NOT NULL,
  `email` varchar(255) NOT NULL,
  `password` varchar(255) NOT NULL,
  `remember_token` varchar(100) DEFAULT NULL,
  `campaign` varchar(50) DEFAULT NULL,
  `listids` varchar(200) DEFAULT NULL,
  `ingroups` varchar(150) DEFAULT NULL,
  `user_type` varchar(30) DEFAULT 'Agent',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `users_email_unique` (`email`)
) ENGINE=InnoDB AUTO_INCREMENT=29 DEFAULT CHARSET=utf8 COLLATE=utf8_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `users`
--

LOCK TABLES `users` WRITE;
/*!40000 ALTER TABLE `users` DISABLE KEYS */;
INSERT INTO `users` VALUES (1,'Administrator','admin','$2y$10$HiovudeqtxLT56BZHBNlG.7EDHAERllOnFN5frrokfXQXhqUHYmBq','wrxU3xv810uGLZtUDJDUZ6hlyUCIGK5dCTMKArkTJx2DXWwISJ6r1mKvwFJz','All','','All','Admin','2021-11-11 21:37:37','2024-02-21 03:50:38'),(14,'Admin','admin@gmail','$2y$10$dpu/nKBn0LgUGLFnHS.sxuuaRdJtM85n/7WC2VZGH2YGKkIyFWVvG','xf0y9KXtz6HMfaBwtsKw8K7AHmbclIDjKDMuq6NRZ45Vw07CstsZI2o2ID94',NULL,'',NULL,'Admin','2024-06-05 04:58:08','2024-12-30 15:18:18');
/*!40000 ALTER TABLE `users` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2024-12-31 12:12:58
