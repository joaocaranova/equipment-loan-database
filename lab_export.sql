CREATE DATABASE  IF NOT EXISTS `lab` /*!40100 DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci */ /*!80016 DEFAULT ENCRYPTION='N' */;
USE `lab`;
-- MySQL dump 10.13  Distrib 8.0.45, for Win64 (x86_64)
--
-- Host: localhost    Database: lab
-- ------------------------------------------------------
-- Server version	9.6.0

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

SET @@GLOBAL.GTID_PURGED=/*!80000 '+'*/ 'e0e827bd-131b-11f1-a3ec-0a0027000006:1-444';

--
-- Table structure for table `alunos`
--

DROP TABLE IF EXISTS `alunos`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `alunos` (
  `alu_id` int NOT NULL AUTO_INCREMENT,
  `alu_nome` varchar(60) NOT NULL,
  `alu_local` varchar(30) DEFAULT NULL,
  `alu_dnsc` date NOT NULL,
  `alu_sexo` char(1) NOT NULL,
  `alu_email` varchar(30) DEFAULT NULL,
  `alu_cur_id` int DEFAULT NULL,
  PRIMARY KEY (`alu_id`),
  KEY `alunos_fk_cursos` (`alu_cur_id`),
  CONSTRAINT `alunos_fk_cursos` FOREIGN KEY (`alu_cur_id`) REFERENCES `cursos` (`cur_id`)
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `alunos`
--

LOCK TABLES `alunos` WRITE;
/*!40000 ALTER TABLE `alunos` DISABLE KEYS */;
INSERT INTO `alunos` VALUES (1,'Joaquim Pires Lopes','lisboa','2001-01-01','M','jpl@gmail.com',2),(2,'Ana Maria Fonseca','Setúbal','2002-03-03','F','ana@sapo.pt',1),(3,'Paula Antunes','Lisboa','2000-07-06','F',NULL,2),(4,'Joana Ramalho Silva','Costa da Caparica','2003-09-23','F','juana@mac.com',3),(5,'Rui Manuel Silva','Cascais','2001-08-15','M','rms@gmail.com',1),(6,'João Paulo Santos','Lisboa','2001-11-16','M','jps@yahoo.com',1),(7,'Cristina Fernandes Lopes','Lisboa','2000-01-07','F',NULL,1),(8,'Miguel Pinto Leite','Cascais','2002-01-07','M','mpl@zmail.com',3),(9,'Francisco Costa Rosa',NULL,'2003-02-16','M',NULL,4),(10,'Elsa Fialho Pinto','Palmela','2000-10-29','F','elsafi@sapo.pt',1);
/*!40000 ALTER TABLE `alunos` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `cursos`
--

DROP TABLE IF EXISTS `cursos`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `cursos` (
  `cur_id` int NOT NULL AUTO_INCREMENT,
  `cur_nome` varchar(40) NOT NULL,
  PRIMARY KEY (`cur_id`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `cursos`
--

LOCK TABLES `cursos` WRITE;
/*!40000 ALTER TABLE `cursos` DISABLE KEYS */;
INSERT INTO `cursos` VALUES (1,'Engenharia Biomédica'),(2,'Engenharia Informática'),(3,'Engenharia Electrónica e Computadores'),(4,'Engenharia do Ambiente');
/*!40000 ALTER TABLE `cursos` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `departamentos`
--

DROP TABLE IF EXISTS `departamentos`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `departamentos` (
  `dep_id` int NOT NULL AUTO_INCREMENT,
  `dep_nome` varchar(60) NOT NULL,
  `dep_sigla` char(3) NOT NULL,
  PRIMARY KEY (`dep_id`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `departamentos`
--

LOCK TABLES `departamentos` WRITE;
/*!40000 ALTER TABLE `departamentos` DISABLE KEYS */;
INSERT INTO `departamentos` VALUES (1,'Departamento de Sistemas e Informática','DSI'),(2,'Departamento de Engenharia Electrotócnica','DEE'),(3,'Departamento de Matemática','DEM');
/*!40000 ALTER TABLE `departamentos` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `disciplinas`
--

DROP TABLE IF EXISTS `disciplinas`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `disciplinas` (
  `dis_id` int NOT NULL AUTO_INCREMENT,
  `dis_nome` varchar(40) NOT NULL,
  `dis_creditos` tinyint NOT NULL,
  `dis_dep_id` int DEFAULT NULL,
  PRIMARY KEY (`dis_id`),
  KEY `disciplinas_fk_departamentos` (`dis_dep_id`),
  CONSTRAINT `disciplinas_fk_departamentos` FOREIGN KEY (`dis_dep_id`) REFERENCES `departamentos` (`dep_id`)
) ENGINE=InnoDB AUTO_INCREMENT=14 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `disciplinas`
--

LOCK TABLES `disciplinas` WRITE;
/*!40000 ALTER TABLE `disciplinas` DISABLE KEYS */;
INSERT INTO `disciplinas` VALUES (1,'Introdução a Programação',4,1),(2,'Inteligência Artificial',3,1),(3,'Redes de Computadores',2,1),(4,'Base de Dados',6,1),(5,'Complementos de Base de Dados',2,1),(6,'Análise de Sistemas',1,1),(7,'Sistemas Distribuídos',1,1),(8,'Sistemas Digitais',3,2),(9,'Microprocessadores',2,2),(10,'Electrónica Geral',3,2),(11,'Análise Matemática I',4,3),(12,'Análise Matemática II',4,3),(13,'Aplicaçõeses Multimédia',6,1);
/*!40000 ALTER TABLE `disciplinas` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `g3_emprestimos`
--

DROP TABLE IF EXISTS `g3_emprestimos`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `g3_emprestimos` (
  `emp_id` int NOT NULL AUTO_INCREMENT,
  `emp_eq_id` int NOT NULL,
  `emp_pla_cur_id` int NOT NULL,
  `emp_pla_dis_id` int NOT NULL,
  `emp_data_inicio` date NOT NULL,
  `emp_data_fim_prev` date NOT NULL,
  `emp_quantidade` int NOT NULL DEFAULT '1',
  PRIMARY KEY (`emp_id`),
  UNIQUE KEY `emp_eq_id` (`emp_eq_id`,`emp_pla_cur_id`,`emp_pla_dis_id`,`emp_data_inicio`),
  KEY `fk_g3_emprestimos_planoestudos` (`emp_pla_cur_id`,`emp_pla_dis_id`),
  CONSTRAINT `fk_g3_emprestimos_equipamentos` FOREIGN KEY (`emp_eq_id`) REFERENCES `g3_equipamentos` (`eq_id`),
  CONSTRAINT `fk_g3_emprestimos_planoestudos` FOREIGN KEY (`emp_pla_cur_id`, `emp_pla_dis_id`) REFERENCES `planoestudos` (`pla_cur_id`, `pla_dis_id`),
  CONSTRAINT `g3_emprestimos_chk_1` CHECK ((`emp_quantidade` > 0)),
  CONSTRAINT `g3_emprestimos_chk_2` CHECK ((`emp_data_fim_prev` >= `emp_data_inicio`))
) ENGINE=InnoDB AUTO_INCREMENT=15 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `g3_emprestimos`
--

LOCK TABLES `g3_emprestimos` WRITE;
/*!40000 ALTER TABLE `g3_emprestimos` DISABLE KEYS */;
INSERT INTO `g3_emprestimos` VALUES (1,1,3,11,'2025-11-03','2025-11-10',1),(2,1,4,12,'2025-11-12','2025-11-19',1),(3,2,3,1,'2025-11-04','2025-11-11',1),(4,2,3,11,'2025-11-13','2025-11-20',1),(5,3,1,1,'2025-11-05','2025-11-12',2),(6,3,1,4,'2025-11-14','2025-11-21',1),(7,4,2,1,'2025-11-06','2025-11-13',1),(8,4,2,4,'2025-11-17','2025-11-24',1),(9,5,2,8,'2025-11-07','2025-11-14',1),(10,5,2,10,'2025-11-18','2025-11-25',1),(11,6,1,2,'2025-11-10','2025-11-17',1),(12,6,1,7,'2025-11-19','2025-11-26',1),(13,8,1,3,'2025-11-11','2025-11-18',1),(14,8,1,5,'2025-11-20','2025-11-27',1);
/*!40000 ALTER TABLE `g3_emprestimos` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `g3_equipamentos`
--

DROP TABLE IF EXISTS `g3_equipamentos`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `g3_equipamentos` (
  `eq_id` int NOT NULL AUTO_INCREMENT,
  `eq_nome` varchar(60) NOT NULL,
  `eq_tipo` varchar(30) NOT NULL,
  `eq_estado` varchar(20) NOT NULL DEFAULT 'disponível',
  `eq_dep_id` int NOT NULL,
  PRIMARY KEY (`eq_id`),
  UNIQUE KEY `eq_nome` (`eq_nome`),
  KEY `fk_g3_equipamentos_departamentos` (`eq_dep_id`),
  CONSTRAINT `fk_g3_equipamentos_departamentos` FOREIGN KEY (`eq_dep_id`) REFERENCES `departamentos` (`dep_id`),
  CONSTRAINT `g3_equipamentos_chk_1` CHECK ((`eq_tipo` in (_utf8mb4'medição',_utf8mb4'rede',_utf8mb4'computação',_utf8mb4'sensor'))),
  CONSTRAINT `g3_equipamentos_chk_2` CHECK ((`eq_estado` in (_utf8mb4'disponível',_utf8mb4'manutenção',_utf8mb4'emprestado')))
) ENGINE=InnoDB AUTO_INCREMENT=9 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `g3_equipamentos`
--

LOCK TABLES `g3_equipamentos` WRITE;
/*!40000 ALTER TABLE `g3_equipamentos` DISABLE KEYS */;
INSERT INTO `g3_equipamentos` VALUES (1,'Osciloscópio Tek 1','medição','disponível',3),(2,'Osciloscópio Tek 2','medição','disponível',3),(3,'Kit Redes 1','rede','disponível',1),(4,'Kit Redes 2','rede','disponível',1),(5,'Laptop IA 1','computação','disponível',2),(6,'Laptop IA 2','computação','disponível',2),(7,'Câmara Térmica','sensor','manutenção',3),(8,'Router Lab','rede','disponível',1);
/*!40000 ALTER TABLE `g3_equipamentos` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `inscricoes`
--

DROP TABLE IF EXISTS `inscricoes`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `inscricoes` (
  `ins_id` int NOT NULL AUTO_INCREMENT,
  `ins_alu_id` int NOT NULL,
  `ins_pla_cur_id` int NOT NULL,
  `ins_pla_dis_id` int NOT NULL,
  `ins_dt_inscricao` date NOT NULL,
  `ins_dt_avaliacao` date DEFAULT NULL,
  `ins_nota` decimal(4,2) DEFAULT NULL,
  PRIMARY KEY (`ins_id`),
  KEY `inscricoes_fk_alunos` (`ins_alu_id`),
  KEY `inscricoes_fk_planoestudos` (`ins_pla_cur_id`,`ins_pla_dis_id`),
  CONSTRAINT `inscricoes_fk_alunos` FOREIGN KEY (`ins_alu_id`) REFERENCES `alunos` (`alu_id`),
  CONSTRAINT `inscricoes_fk_planoestudos` FOREIGN KEY (`ins_pla_cur_id`, `ins_pla_dis_id`) REFERENCES `planoestudos` (`pla_cur_id`, `pla_dis_id`)
) ENGINE=InnoDB AUTO_INCREMENT=24 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `inscricoes`
--

LOCK TABLES `inscricoes` WRITE;
/*!40000 ALTER TABLE `inscricoes` DISABLE KEYS */;
INSERT INTO `inscricoes` VALUES (1,1,2,1,'2019-09-03','2020-02-11',10.00),(2,1,2,8,'2020-09-05',NULL,NULL),(3,1,2,9,'2020-10-06',NULL,NULL),(4,2,1,1,'2018-09-23','2019-02-11',11.00),(5,2,1,11,'2018-09-23','2019-03-12',13.00),(6,2,1,4,'2020-09-05',NULL,NULL),(7,3,2,1,'2017-10-05','2018-02-11',12.00),(8,3,2,9,'2020-09-06',NULL,NULL),(9,4,3,12,'2016-10-05','2017-03-11',10.00),(10,5,1,1,'2020-09-07',NULL,NULL),(11,6,1,1,'2020-09-23',NULL,NULL),(12,6,1,11,'2020-09-23',NULL,NULL),(13,7,1,1,'2017-09-08','2018-02-10',13.00),(14,7,1,11,'2017-03-08','2017-08-07',17.00),(15,7,1,4,'2018-09-05','2019-07-12',15.00),(16,7,1,2,'2018-09-05','2019-03-11',13.00),(17,8,3,12,'2017-10-11','2018-03-12',14.00),(18,9,4,1,'2020-10-07',NULL,NULL),(19,9,4,11,'2020-10-07',NULL,NULL),(20,9,4,12,'2020-10-07',NULL,NULL),(21,10,1,11,'2019-09-11','2020-02-12',15.00),(22,10,1,1,'2018-09-12','2019-02-11',12.00),(23,9,4,4,'2019-09-12','2020-02-11',12.00);
/*!40000 ALTER TABLE `inscricoes` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `planoestudos`
--

DROP TABLE IF EXISTS `planoestudos`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `planoestudos` (
  `pla_cur_id` int NOT NULL,
  `pla_dis_id` int NOT NULL,
  `pla_semestre` tinyint NOT NULL,
  PRIMARY KEY (`pla_cur_id`,`pla_dis_id`),
  KEY `planoestudos_fk_disciplinas` (`pla_dis_id`),
  CONSTRAINT `planoestudos_fk_cursos` FOREIGN KEY (`pla_cur_id`) REFERENCES `cursos` (`cur_id`),
  CONSTRAINT `planoestudos_fk_disciplinas` FOREIGN KEY (`pla_dis_id`) REFERENCES `disciplinas` (`dis_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `planoestudos`
--

LOCK TABLES `planoestudos` WRITE;
/*!40000 ALTER TABLE `planoestudos` DISABLE KEYS */;
INSERT INTO `planoestudos` VALUES (1,1,1),(1,2,4),(1,3,4),(1,4,3),(1,5,5),(1,6,2),(1,7,5),(1,8,6),(1,11,1),(2,1,1),(2,4,5),(2,8,3),(2,9,2),(2,10,1),(2,11,3),(3,1,3),(3,11,4),(3,12,5),(4,1,3),(4,4,4),(4,11,4),(4,12,5);
/*!40000 ALTER TABLE `planoestudos` ENABLE KEYS */;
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

-- Dump completed on 2026-06-16  0:48:00
