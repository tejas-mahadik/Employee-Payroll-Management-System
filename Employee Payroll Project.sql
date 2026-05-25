-- MySQL dump 10.13  Distrib 8.0.44, for Win64 (x86_64)
--
-- Host: localhost    Database: employee_payroll_system
-- ------------------------------------------------------
-- Server version	8.0.44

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
-- Table structure for table `allowance`
--

DROP TABLE IF EXISTS `allowance`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `allowance` (
  `allowance_id` varchar(6) NOT NULL,
  `employee_id` varchar(5) DEFAULT NULL,
  `hra` decimal(10,2) DEFAULT NULL,
  `other_allowance` decimal(10,2) DEFAULT NULL,
  `active` tinyint(1) DEFAULT NULL,
  PRIMARY KEY (`allowance_id`),
  KEY `employee_id` (`employee_id`),
  CONSTRAINT `allowance_ibfk_1` FOREIGN KEY (`employee_id`) REFERENCES `employee` (`employee_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `allowance`
--

LOCK TABLES `allowance` WRITE;
/*!40000 ALTER TABLE `allowance` DISABLE KEYS */;
INSERT INTO `allowance` VALUES ('AL01','E01',5000.00,2000.00,1),('AL02','E02',8000.00,3000.00,1),('AL03','E03',6000.00,2500.00,1),('AL04','E04',4000.00,1500.00,1),('AL05','E05',7000.00,2800.00,1),('AL06','E06',9000.00,3500.00,1),('AL07','E07',5000.00,2000.00,1),('AL08','E08',8500.00,3200.00,1),('AL09','E09',6000.00,2300.00,1),('AL10','E10',7500.00,3000.00,1),('AL11','E11',4500.00,1800.00,1),('AL12','E12',5000.00,2000.00,1),('AL13','E13',10000.00,4000.00,1),('AL14','E14',7000.00,2600.00,1),('AL15','E15',8500.00,3300.00,1),('AL16','E16',2000.00,1000.00,1),('AL17','E17',6500.00,2500.00,1),('AL18','E18',5000.00,2000.00,1),('AL19','E19',4800.00,1900.00,1),('AL20','E20',9000.00,3500.00,1);
/*!40000 ALTER TABLE `allowance` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `attendance`
--

DROP TABLE IF EXISTS `attendance`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `attendance` (
  `attendance_id` varchar(6) NOT NULL,
  `employee_id` varchar(5) DEFAULT NULL,
  `attendance_month` varchar(7) DEFAULT NULL,
  `present_days` int DEFAULT NULL,
  `total_working_days` int DEFAULT NULL,
  `active` tinyint(1) DEFAULT NULL,
  PRIMARY KEY (`attendance_id`),
  KEY `employee_id` (`employee_id`),
  CONSTRAINT `attendance_ibfk_1` FOREIGN KEY (`employee_id`) REFERENCES `employee` (`employee_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `attendance`
--

LOCK TABLES `attendance` WRITE;
/*!40000 ALTER TABLE `attendance` DISABLE KEYS */;
INSERT INTO `attendance` VALUES ('A01','E01','2026-01',22,26,1),('A02','E02','2026-01',24,26,1),('A03','E03','2026-01',23,26,1),('A04','E04','2026-01',21,26,1),('A05','E05','2026-01',25,26,1),('A06','E06','2026-01',26,26,1),('A07','E07','2026-01',22,26,1),('A08','E08','2026-01',24,26,1),('A09','E09','2026-01',23,26,1),('A10','E10','2026-01',25,26,1),('A11','E11','2026-01',21,26,1),('A12','E12','2026-01',22,26,1),('A13','E13','2026-01',26,26,1),('A14','E14','2026-01',24,26,1),('A15','E15','2026-01',25,26,1),('A16','E16','2026-01',20,26,1),('A17','E17','2026-01',23,26,1),('A18','E18','2026-01',22,26,1),('A19','E19','2026-01',21,26,1),('A20','E20','2026-01',25,26,1);
/*!40000 ALTER TABLE `attendance` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `deduction`
--

DROP TABLE IF EXISTS `deduction`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `deduction` (
  `deduction_id` varchar(6) NOT NULL,
  `employee_id` varchar(5) DEFAULT NULL,
  `tax` decimal(10,2) DEFAULT NULL,
  `pf` decimal(10,2) DEFAULT NULL,
  `active` tinyint(1) DEFAULT NULL,
  PRIMARY KEY (`deduction_id`),
  KEY `employee_id` (`employee_id`),
  CONSTRAINT `deduction_ibfk_1` FOREIGN KEY (`employee_id`) REFERENCES `employee` (`employee_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `deduction`
--

LOCK TABLES `deduction` WRITE;
/*!40000 ALTER TABLE `deduction` DISABLE KEYS */;
INSERT INTO `deduction` VALUES ('D01','E01',3000.00,2000.00,1),('D02','E02',4500.00,2500.00,1),('D03','E03',4000.00,2200.00,1),('D04','E04',3500.00,1800.00,1),('D05','E05',4200.00,2300.00,1),('D06','E06',4800.00,2600.00,1),('D07','E07',3200.00,2000.00,1),('D08','E08',5000.00,2700.00,1),('D09','E09',3800.00,2200.00,1),('D10','E10',4600.00,2500.00,1),('D11','E11',3000.00,1800.00,1),('D12','E12',3400.00,2000.00,1),('D13','E13',6000.00,3000.00,1),('D14','E14',4200.00,2300.00,1),('D15','E15',4700.00,2600.00,1),('D16','E16',1500.00,1000.00,1),('D17','E17',3900.00,2200.00,1),('D18','E18',3400.00,2000.00,1),('D19','E19',3100.00,1800.00,1),('D20','E20',5200.00,2800.00,1);
/*!40000 ALTER TABLE `deduction` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `department`
--

DROP TABLE IF EXISTS `department`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `department` (
  `department_id` varchar(5) NOT NULL,
  `department_name` varchar(50) DEFAULT NULL,
  `active` tinyint(1) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`department_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `department`
--

LOCK TABLES `department` WRITE;
/*!40000 ALTER TABLE `department` DISABLE KEYS */;
INSERT INTO `department` VALUES ('D01','HR',1,'2026-01-01 03:30:00'),('D02','IT',1,'2026-01-01 03:30:00'),('D03','Finance',1,'2026-01-01 03:30:00'),('D04','Sales',1,'2026-01-01 03:30:00'),('D07','Marketing',1,'2026-01-01 03:30:00'),('D09','Operations',1,'2026-01-01 03:30:00');
/*!40000 ALTER TABLE `department` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `employee`
--

DROP TABLE IF EXISTS `employee`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `employee` (
  `employee_id` varchar(5) NOT NULL,
  `employee_name` varchar(100) DEFAULT NULL,
  `department_id` varchar(5) DEFAULT NULL,
  `designation` varchar(50) DEFAULT NULL,
  `base_salary` decimal(10,2) DEFAULT NULL,
  `hire_date` date DEFAULT NULL,
  `active` tinyint(1) DEFAULT NULL,
  PRIMARY KEY (`employee_id`),
  KEY `department_id` (`department_id`),
  CONSTRAINT `employee_ibfk_1` FOREIGN KEY (`department_id`) REFERENCES `department` (`department_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `employee`
--

LOCK TABLES `employee` WRITE;
/*!40000 ALTER TABLE `employee` DISABLE KEYS */;
INSERT INTO `employee` VALUES ('E01','Amit Sharma','D01','HR Executive',30000.00,'2024-01-10',1),('E02','Rohit Verma','D02','Software Engg',45000.00,'2023-05-12',1),('E03','Neha Patil','D03','Accountant',40000.00,'2022-07-01',1),('E04','Sneha Iyer','D04','Sales Exec',35000.00,'2024-02-15',1),('E05','Vikas Rao','D07','Marketing Lead',42000.00,'2021-09-09',1),('E06','Karan Singh','D09','Ops Manager',48000.00,'2020-03-19',1),('E07','Pooja Mehta','D01','HR Analyst',32000.00,'2023-11-11',1),('E08','Rahul Jain','D02','Backend Dev',50000.00,'2022-06-06',1),('E09','Anjali Deshmukh','D03','Finance Exec',38000.00,'2021-08-08',1),('E10','Suresh Kumar','D04','Sales Lead',46000.00,'2020-10-10',1),('E11','Nikita Kulkarni','D07','SEO Exec',33000.00,'2023-04-04',1),('E12','Arjun Malhotra','D09','Ops Exec',36000.00,'2022-02-02',1),('E13','Manish Gupta','D01','HR Manager',55000.00,'2019-12-12',1),('E14','Priya Shah','D02','UI Designer',42000.00,'2023-03-03',1),('E15','Akash Nair','D03','Auditor',47000.00,'2020-01-01',1),('E16','Riya Joshi','D04','Sales Intern',20000.00,'2024-06-01',1),('E17','Deepak Yadav','D07','Brand Exec',39000.00,'2021-07-07',1),('E18','Shubham Pawar','D09','Ops Analyst',34000.00,'2022-09-09',1),('E19','Meena Das','D01','HR Recruiter',31000.00,'2023-08-08',1),('E20','Sahil Khan','D02','Data Analyst',52000.00,'2021-05-05',1);
/*!40000 ALTER TABLE `employee` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `payroll`
--

DROP TABLE IF EXISTS `payroll`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `payroll` (
  `payroll_id` varchar(6) NOT NULL,
  `employee_id` varchar(5) DEFAULT NULL,
  `payroll_month` varchar(7) DEFAULT NULL,
  `net_salary` decimal(10,2) DEFAULT NULL,
  `generated_date` date DEFAULT NULL,
  PRIMARY KEY (`payroll_id`),
  UNIQUE KEY `uq_employee_month` (`employee_id`,`payroll_month`),
  CONSTRAINT `payroll_ibfk_1` FOREIGN KEY (`employee_id`) REFERENCES `employee` (`employee_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `payroll`
--

LOCK TABLES `payroll` WRITE;
/*!40000 ALTER TABLE `payroll` DISABLE KEYS */;
INSERT INTO `payroll` VALUES ('P01','E01','2026-01',32000.00,'2026-01-31'),('P02','E02','2026-01',49000.00,'2026-01-31'),('P03','E03','2026-01',42300.00,'2026-01-31'),('P04','E04','2026-01',34200.00,'2026-01-31'),('P05','E05','2026-01',47600.00,'2026-01-31'),('P06','E06','2026-01',53700.00,'2026-01-31'),('P07','E07','2026-01',33800.00,'2026-01-31'),('P08','E08','2026-01',54500.00,'2026-01-31'),('P09','E09','2026-01',42100.00,'2026-01-31'),('P10','E10','2026-01',50500.00,'2026-01-31'),('P11','E11','2026-01',33300.00,'2026-01-31'),('P12','E12','2026-01',36000.00,'2026-01-31'),('P13','E13','2026-01',60000.00,'2026-01-31'),('P14','E14','2026-01',44700.00,'2026-01-31'),('P15','E15','2026-01',52000.00,'2026-01-31'),('P16','E16','2026-01',19500.00,'2026-01-31'),('P17','E17','2026-01',43800.00,'2026-01-31'),('P18','E18','2026-01',36000.00,'2026-01-31'),('P19','E19','2026-01',33000.00,'2026-01-31'),('P20','E20','2026-01',56500.00,'2026-01-31');
/*!40000 ALTER TABLE `payroll` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-03-02  8:20:15
