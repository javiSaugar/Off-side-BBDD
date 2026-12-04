CREATE DATABASE  IF NOT EXISTS `offside` /*!40100 DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci */;
USE `offside`;
-- MySQL dump 10.13  Distrib 8.0.41, for Win64 (x86_64)
--
-- Host: 127.0.0.1    Database: offside
-- ------------------------------------------------------
-- Server version	5.5.5-10.4.32-MariaDB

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
-- Table structure for table `actividades`
--

DROP TABLE IF EXISTS `actividades`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `actividades` (
  `act_id` int(11) NOT NULL AUTO_INCREMENT,
  `act_use_id` int(11) DEFAULT NULL,
  `act_ses_id` int(11) DEFAULT NULL,
  PRIMARY KEY (`act_id`),
  KEY `fk_use_id_idx` (`act_use_id`),
  KEY `fk_ses_idx` (`act_ses_id`),
  CONSTRAINT `fk_ses` FOREIGN KEY (`act_ses_id`) REFERENCES `sesiones` (`ses_id`) ON DELETE CASCADE ON UPDATE NO ACTION,
  CONSTRAINT `fk_user` FOREIGN KEY (`act_use_id`) REFERENCES `usuarios` (`Use_id`) ON DELETE CASCADE ON UPDATE NO ACTION
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `actividades`
--

LOCK TABLES `actividades` WRITE;
/*!40000 ALTER TABLE `actividades` DISABLE KEYS */;
/*!40000 ALTER TABLE `actividades` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `deportes`
--

DROP TABLE IF EXISTS `deportes`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `deportes` (
  `dep_id` int(11) NOT NULL,
  `dep_nombre` varchar(45) DEFAULT NULL,
  `dep_numParticipantes` varchar(45) DEFAULT NULL,
  PRIMARY KEY (`dep_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `deportes`
--

LOCK TABLES `deportes` WRITE;
/*!40000 ALTER TABLE `deportes` DISABLE KEYS */;
INSERT INTO `deportes` VALUES (1,'Futbol11','22'),(2,'Baloncesto','10'),(3,'Voleibol','12'),(4,'Tenis','2'),(5,'Natación','1'),(6,'Béisbol','18'),(7,'Hockey','12'),(8,'Rugby','30'),(9,'Atletismo','1'),(10,'Fútbol7','14'),(11,'Fútbol sala','10');
/*!40000 ALTER TABLE `deportes` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `equipo`
--

DROP TABLE IF EXISTS `equipo`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `equipo` (
  `Eq_id` int(11) NOT NULL,
  `Eq_nom` varchar(45) DEFAULT NULL,
  `Eq_usu_id` int(11) DEFAULT NULL,
  `Eq_num_jug` int(2) DEFAULT NULL,
  `Eq_gol_fav` int(3) DEFAULT NULL,
  `Eq-gol_cont` int(3) DEFAULT NULL,
  PRIMARY KEY (`Eq_id`),
  KEY `fk_eq_usu_idx` (`Eq_usu_id`),
  CONSTRAINT `fk_eq_usu` FOREIGN KEY (`Eq_usu_id`) REFERENCES `usuarios` (`Use_id`) ON DELETE CASCADE ON UPDATE NO ACTION
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `equipo`
--

LOCK TABLES `equipo` WRITE;
/*!40000 ALTER TABLE `equipo` DISABLE KEYS */;
/*!40000 ALTER TABLE `equipo` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `instalaciones`
--

DROP TABLE IF EXISTS `instalaciones`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `instalaciones` (
  `ins_id` int(11) NOT NULL AUTO_INCREMENT,
  `ins_ nombre` varchar(45) DEFAULT NULL,
  `ins_localidad` varchar(45) DEFAULT NULL,
  `ins_calle` varchar(45) DEFAULT NULL,
  `ins_num` varchar(45) DEFAULT NULL,
  `ins_coordenadas` varchar(45) DEFAULT NULL,
  PRIMARY KEY (`ins_id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `instalaciones`
--

LOCK TABLES `instalaciones` WRITE;
/*!40000 ALTER TABLE `instalaciones` DISABLE KEYS */;
INSERT INTO `instalaciones` VALUES (1,'Santo Domingo','Alcorcon','Los robles','11','40°20\'20\'\'N 3°50\'60\'\'26O');
/*!40000 ALTER TABLE `instalaciones` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `liga`
--

DROP TABLE IF EXISTS `liga`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `liga` (
  `lig_id` int(11) NOT NULL,
  `lig_eq_id` int(11) DEFAULT NULL,
  `lig_jor` varchar(45) DEFAULT NULL,
  `lig_punt` int(11) DEFAULT NULL,
  `lig_result` varchar(45) DEFAULT NULL,
  PRIMARY KEY (`lig_id`),
  KEY `fk_lig_eq_idx` (`lig_eq_id`),
  CONSTRAINT `fk_lig_eq` FOREIGN KEY (`lig_eq_id`) REFERENCES `equipo` (`Eq_id`) ON DELETE CASCADE ON UPDATE NO ACTION
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `liga`
--

LOCK TABLES `liga` WRITE;
/*!40000 ALTER TABLE `liga` DISABLE KEYS */;
/*!40000 ALTER TABLE `liga` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `material`
--

DROP TABLE IF EXISTS `material`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `material` (
  `mat_pass` varchar(45) NOT NULL,
  `mat_use_id` int(11) NOT NULL,
  PRIMARY KEY (`mat_pass`,`mat_use_id`),
  KEY `fk_use_id_idx` (`mat_use_id`),
  CONSTRAINT `fk_use_id` FOREIGN KEY (`mat_use_id`) REFERENCES `usuarios` (`Use_id`) ON DELETE CASCADE ON UPDATE NO ACTION
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `material`
--

LOCK TABLES `material` WRITE;
/*!40000 ALTER TABLE `material` DISABLE KEYS */;
INSERT INTO `material` VALUES ('clave_ejemplo_3',3),('clave_ejemplo_1',1),('clave_ejemplo_2',2);
/*!40000 ALTER TABLE `material` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `sesiones`
--

DROP TABLE IF EXISTS `sesiones`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `sesiones` (
  `ses_id` int(11) NOT NULL AUTO_INCREMENT,
  `ses_fecha` date DEFAULT NULL,
  `ses_hora` varchar(45) DEFAULT NULL,
  `ses_ins_id` int(11) DEFAULT NULL,
  `ses_dep_id` int(11) DEFAULT NULL,
  `ses_use_id` int(11) DEFAULT NULL,
  PRIMARY KEY (`ses_id`),
  KEY `fk_ins_idx` (`ses_ins_id`),
  KEY `fk_dep_idx` (`ses_dep_id`),
  KEY `dk_use_idx` (`ses_use_id`),
  CONSTRAINT `dk_use` FOREIGN KEY (`ses_use_id`) REFERENCES `usuarios` (`Use_id`) ON DELETE CASCADE ON UPDATE NO ACTION,
  CONSTRAINT `fk_dep` FOREIGN KEY (`ses_dep_id`) REFERENCES `deportes` (`dep_id`) ON DELETE CASCADE ON UPDATE NO ACTION,
  CONSTRAINT `fk_ins` FOREIGN KEY (`ses_ins_id`) REFERENCES `instalaciones` (`ins_id`) ON DELETE CASCADE ON UPDATE NO ACTION
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `sesiones`
--

LOCK TABLES `sesiones` WRITE;
/*!40000 ALTER TABLE `sesiones` DISABLE KEYS */;
INSERT INTO `sesiones` VALUES (2,'2025-02-03','10:00',1,10,1);
/*!40000 ALTER TABLE `sesiones` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `torneo`
--

DROP TABLE IF EXISTS `torneo`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `torneo` (
  `tor_id` int(11) NOT NULL,
  `tor_eq_id` int(11) DEFAULT NULL,
  `tor_hora` varchar(45) DEFAULT NULL,
  `tor_fecha` varchar(45) DEFAULT NULL,
  PRIMARY KEY (`tor_id`),
  KEY `fk_tor_eq_idx` (`tor_eq_id`),
  CONSTRAINT `fk_tor_eq` FOREIGN KEY (`tor_eq_id`) REFERENCES `equipo` (`Eq_id`) ON DELETE NO ACTION ON UPDATE NO ACTION
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `torneo`
--

LOCK TABLES `torneo` WRITE;
/*!40000 ALTER TABLE `torneo` DISABLE KEYS */;
/*!40000 ALTER TABLE `torneo` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `usuarios`
--

DROP TABLE IF EXISTS `usuarios`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `usuarios` (
  `Use_id` int(11) NOT NULL AUTO_INCREMENT,
  `Use_Nom` varchar(45) NOT NULL,
  `Use_ApeNom` varchar(45) NOT NULL,
  `Use_telf` varchar(9) NOT NULL,
  `Use_mail` varchar(45) NOT NULL,
  PRIMARY KEY (`Use_id`),
  UNIQUE KEY `NomUsuario_UNIQUE` (`Use_Nom`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `usuarios`
--

LOCK TABLES `usuarios` WRITE;
/*!40000 ALTER TABLE `usuarios` DISABLE KEYS */;
INSERT INTO `usuarios` VALUES (1,'usuario1','Usuario Uno','600000001','usuario1@ejemplo.com'),(2,'usuario2','Usuario Dos','600000002','usuario2@ejemplo.com'),(3,'usuario3','Usuario Tres','600000003','usuario3@ejemplo.com');
/*!40000 ALTER TABLE `usuarios` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Dumping events for database 'offside'
--

--
-- Dumping routines for database 'offside'
--
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2025-01-30 16:32:10
