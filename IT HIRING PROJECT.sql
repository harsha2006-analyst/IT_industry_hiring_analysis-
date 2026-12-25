-- MySQL dump 10.13  Distrib 8.0.46, for Win64 (x86_64)
--
-- Host: localhost    Database: it_hiring_analysis
-- ------------------------------------------------------
-- Server version	9.7.0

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
SET @MYSQLDUMP_TEMP_LOG_BIN = @@SESSION.SQL_LOG_BIN;
SET @@SESSION.SQL_LOG_BIN= 0;

--
-- GTID state at the beginning of the backup 
--

SET @@GLOBAL.GTID_PURGED=/*!80000 '+'*/ '622f2aad-5f5c-11f1-a6ed-7c202a74c992:1-8064';

--
-- Table structure for table `candidate_registration`
--

DROP TABLE IF EXISTS `candidate_registration`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `candidate_registration` (
  `candidate_id` int NOT NULL,
  `candidate_name` varchar(100) NOT NULL,
  `qualification` varchar(100) DEFAULT NULL,
  `specialization` varchar(100) DEFAULT NULL,
  `graduation_year` year DEFAULT NULL,
  `experience` decimal(4,1) DEFAULT NULL,
  `email` varchar(100) DEFAULT NULL,
  `location` varchar(100) DEFAULT NULL,
  `company_name` varchar(100) DEFAULT NULL,
  `job_role` varchar(100) DEFAULT NULL,
  PRIMARY KEY (`candidate_id`),
  UNIQUE KEY `email` (`email`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `candidate_registration`
--

LOCK TABLES `candidate_registration` WRITE;
/*!40000 ALTER TABLE `candidate_registration` DISABLE KEYS */;
INSERT INTO `candidate_registration` VALUES (1,'Harsha','B-tec','CSE-DS',2027,0.0,'k.harsha@gmail.com','bengaluru','Infosys','data analyst'),(2,'chiruhas','B-tec','CSE-AI',2027,0.0,'k.chiruhas7@gmail.com','chennai','Microsoft','cubersecurity'),(3,'jai krishna','B-tec','CSE-AIML',2028,0.0,'k.krishna17@gmail.com','chennai','Microsoft','developer'),(4,'ravi','Degree','BSC-AI',2027,0.1,'rivi45@gmail.com','hyderbad','Origin','developer'),(5,'mahesh','B-tec','CSE-AI',2028,0.5,'mahesh@gmail.com','bankok','Infosys','data engineer'),(6,'rajamouli','B-tec','CSE-ML',2027,0.1,'raj@gmail.com','hyderbad','Infosys','ml engineer'),(7,'akshay','B-tec','CSE-DS',2027,0.2,'akshay2@gmail.com','begaluru','Microsoft','python developer'),(8,'akash','B-tec','CSE-DS',2028,0.3,'akash@gmail.com','hyderabad','Tcs','data analyst'),(9,'chandhu','B-tec','CSE-ML',2027,0.2,'chandhu33@gmail.com','vizag','Wipro','data scientist'),(10,'mahesh','B-tec','CSE-AI',2028,0.5,'mahesh2@gmail.com','bankok','Infosys','data engineer'),(11,'rajesh','B-tec','CSE-AI',2028,0.1,'rajesh7@gmail.com','vizag','Google','AI-engineer'),(12,'rishi','IIT','AI',2029,0.6,'rishi12@gmail.com','hyderabd','Wipro','AI-engineer'),(13,'kumar','IIT','ML',2029,1.0,'kumar22@gmail.com','bengaluru','Google','Ml-engineer'),(14,'vishwa','IIT','DS',2028,0.3,'vishwa3@gmail.com','mumbai','Infosys','data analyst'),(15,'shiva','B-tec','CSE-AI',2030,0.0,'shiva34@gmail.com','hyderbad','Google','cyber security'),(16,'vivek','IIT','AI',2029,1.0,'vivek2@gmail.com','vizag','Origin','frontend devoloper'),(17,'satwik','b-tec','CSE-DS',2027,0.1,'satwik55@gmail.com','bengaluru','Microsoft','full stack devolper'),(18,'karthik','degree','BSC-CS',2029,0.3,'karthik34@gmail.com','hyderabad','Tcs','back-end developer'),(19,'harish','degree','BSC-DS',2028,1.0,'karthik12@gmail.com','bengaluru','Wipro','data scientist'),(20,'ruthvik','degree','BCA-DS',2029,1.2,'ruthvik33@gmail.com','hyderbad','Google','data scientist'),(21,'sathish','Degree','BSC-AIML',2028,0.1,'j.sathish34@gmail.com','uk','capgemini','backend-developer'),(22,'Naveen','B.Tech','Computer Science',2025,0.0,'naveen22@gmail.com','Hyderabad','Infosys','Data Analyst'),(23,'Praveen','B.Sc','Artificial Intelligence',2025,0.0,'praveen23@gmail.com','Bangalore','Wipro','Python Developer'),(24,'Karthik','MCA','Computer Applications',2024,1.0,'karthik24@gmail.com','Chennai','TCS','Software Developer'),(25,'Abhishek','B.Tech','Information Technology',2025,0.0,'abhishek25@gmail.com','Pune','HCL','Business Analyst');
/*!40000 ALTER TABLE `candidate_registration` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `interview`
--

DROP TABLE IF EXISTS `interview`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `interview` (
  `candidate_id` int NOT NULL,
  `interview_attendance` varchar(50) DEFAULT NULL,
  `technical_score` decimal(5,2) DEFAULT NULL,
  `communication_score` decimal(5,2) DEFAULT NULL,
  `aptitude_score` decimal(5,2) DEFAULT NULL,
  `problem_solving_score` decimal(5,2) DEFAULT NULL,
  `interview_status` varchar(50) DEFAULT NULL,
  PRIMARY KEY (`candidate_id`),
  CONSTRAINT `interview_ibfk_1` FOREIGN KEY (`candidate_id`) REFERENCES `resume_shortlisted` (`candidate_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `interview`
--

LOCK TABLES `interview` WRITE;
/*!40000 ALTER TABLE `interview` DISABLE KEYS */;
INSERT INTO `interview` VALUES (1,'attended',70.09,73.07,78.00,71.11,'selected'),(2,'attended',77.00,74.44,78.00,80.00,'selected'),(3,'attended',80.00,81.08,76.00,74.04,'selected'),(4,'attended',77.07,75.05,72.22,75.55,'selected'),(6,'attended',89.99,80.99,80.00,78.88,'selected'),(7,'attended',88.00,79.55,78.88,76.88,'selected'),(12,'attended',87.00,78.07,70.90,86.06,'selected'),(14,'attended',88.99,80.00,77.07,80.99,'selected'),(15,'attended',90.00,94.00,78.00,80.01,'selected'),(20,'attended',80.00,78.88,89.88,82.02,'selected');
/*!40000 ALTER TABLE `interview` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `rejection_analysis`
--

DROP TABLE IF EXISTS `rejection_analysis`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `rejection_analysis` (
  `candidate_id` int NOT NULL,
  `rejection_reason` text,
  `missing_skills` text,
  `improvement_suggestions` text,
  PRIMARY KEY (`candidate_id`),
  CONSTRAINT `rejection_analysis_ibfk_1` FOREIGN KEY (`candidate_id`) REFERENCES `candidate_registration` (`candidate_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `rejection_analysis`
--

LOCK TABLES `rejection_analysis` WRITE;
/*!40000 ALTER TABLE `rejection_analysis` DISABLE KEYS */;
INSERT INTO `rejection_analysis` VALUES (4,'problem solving','python','communication'),(5,'problem solving','insufficient projects','communication'),(7,'resume','java','coding'),(8,'resume','java','communication'),(9,'problem solving','python','coding'),(10,'resume','insufficient projects','communication'),(11,'experience','probelm solving','Ai skills'),(12,'experience','c and c++','coding');
/*!40000 ALTER TABLE `rejection_analysis` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `resume_shortlisted`
--

DROP TABLE IF EXISTS `resume_shortlisted`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `resume_shortlisted` (
  `candidate_id` int NOT NULL,
  `resume_score` decimal(5,2) DEFAULT NULL,
  `technical_skills` text,
  `missing_skills` text,
  `project_feedback` text,
  `shortlist_status` varchar(30) DEFAULT NULL,
  PRIMARY KEY (`candidate_id`),
  CONSTRAINT `resume_shortlisted_ibfk_1` FOREIGN KEY (`candidate_id`) REFERENCES `candidate_registration` (`candidate_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `resume_shortlisted`
--

LOCK TABLES `resume_shortlisted` WRITE;
/*!40000 ALTER TABLE `resume_shortlisted` DISABLE KEYS */;
INSERT INTO `resume_shortlisted` VALUES (1,70.01,'python','Advance-python','very good','resume selected'),(2,81.00,'c++','none','good','resume selected'),(3,77.32,'sql','Advance-sql','very-good','resume selected'),(4,79.02,'html and css','none','excellent','resume selected'),(6,80.53,'python and machine learning','none','excellent','resume selected'),(7,73.22,'python and problem solving','none','very good','resume selected'),(8,81.00,'java','none','good','resume selected'),(9,78.88,'java and html','css','excellent','resume selected'),(12,81.01,'python and machine learning','none','excellent','resume selected'),(13,76.66,'python and statistics','none','very good','resume selected'),(14,88.08,'excel and sql','power bi','good','resume selected'),(15,83.00,'Networking','databases','very good','resume selected'),(16,85.02,'html and css','javascript','excellent','resume selected'),(17,82.00,'html css javascript','databases','good','resume selected'),(20,89.00,'Advance python','statistics','excellent','resume selected');
/*!40000 ALTER TABLE `resume_shortlisted` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `selected_members`
--

DROP TABLE IF EXISTS `selected_members`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `selected_members` (
  `candidate_id` int NOT NULL,
  `company_name` varchar(100) DEFAULT NULL,
  `job_role` varchar(100) DEFAULT NULL,
  `offered_salary` decimal(10,2) DEFAULT NULL,
  PRIMARY KEY (`candidate_id`),
  CONSTRAINT `selected_members_ibfk_1` FOREIGN KEY (`candidate_id`) REFERENCES `interview` (`candidate_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `selected_members`
--

LOCK TABLES `selected_members` WRITE;
/*!40000 ALTER TABLE `selected_members` DISABLE KEYS */;
INSERT INTO `selected_members` VALUES (1,'infosys','data analyst',600000.00),(2,'Microsoft','cybersecurity',400000.00),(3,'Microsoft','developer',300000.00),(6,'Infosys','ml engineer',400000.00),(14,'Infosys','data analyst',900000.00),(15,'Google','cyber security',800000.00);
/*!40000 ALTER TABLE `selected_members` ENABLE KEYS */;
UNLOCK TABLES;
SET @@SESSION.SQL_LOG_BIN = @MYSQLDUMP_TEMP_LOG_BIN;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-12-25  9:54:29
