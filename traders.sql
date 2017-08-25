-- MySQL dump 10.13  Distrib 5.7.19, for Linux (x86_64)
--
-- Host: localhost    Database: traders
-- ------------------------------------------------------
-- Server version	5.7.19-0ubuntu0.16.04.1

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;

--
-- Table structure for table `schema_migrations`
--

DROP TABLE IF EXISTS `schema_migrations`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `schema_migrations` (
  `version` varchar(255) COLLATE utf8_unicode_ci NOT NULL,
  UNIQUE KEY `unique_schema_migrations` (`version`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `schema_migrations`
--

LOCK TABLES `schema_migrations` WRITE;
/*!40000 ALTER TABLE `schema_migrations` DISABLE KEYS */;
INSERT INTO `schema_migrations` VALUES ('20170820094003'),('20170820094139'),('20170825055638');
/*!40000 ALTER TABLE `schema_migrations` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `trader_values`
--

DROP TABLE IF EXISTS `trader_values`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `trader_values` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `trader_id` int(11) DEFAULT NULL,
  `in_date` date DEFAULT NULL,
  `the_value` decimal(10,2) DEFAULT NULL,
  `updated_at` datetime DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=24 DEFAULT CHARSET=utf8 COLLATE=utf8_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `trader_values`
--

LOCK TABLES `trader_values` WRITE;
/*!40000 ALTER TABLE `trader_values` DISABLE KEYS */;
INSERT INTO `trader_values` VALUES (1,1,'2017-08-25',405.89,'2017-08-25 06:21:42'),(2,2,'2017-08-25',403.48,'2017-08-25 06:21:42'),(3,3,'2017-08-25',403.69,'2017-08-25 06:21:42'),(4,4,'2017-08-25',403.38,'2017-08-25 06:21:42'),(5,5,'2017-08-25',402.96,'2017-08-25 06:21:42'),(6,6,'2017-08-25',402.59,'2017-08-25 06:21:42'),(7,7,'2017-08-25',402.41,'2017-08-25 06:21:42'),(8,8,'2017-08-25',401.56,'2017-08-25 06:21:42'),(9,9,'2017-08-25',401.47,'2017-08-25 06:21:42'),(10,10,'2017-08-25',401.12,'2017-08-25 06:21:42'),(11,11,'2017-08-25',400.44,'2017-08-25 06:21:43'),(12,12,'2017-08-25',402.27,'2017-08-25 06:21:43'),(13,13,'2017-08-25',400.32,'2017-08-25 06:21:43'),(14,14,'2017-08-25',399.40,'2017-08-25 06:21:43'),(15,15,'2017-08-25',399.11,'2017-08-25 06:21:43'),(16,16,'2017-08-25',398.97,'2017-08-25 06:21:43'),(17,17,'2017-08-25',398.76,'2017-08-25 06:21:43'),(18,18,'2017-08-25',398.65,'2017-08-25 06:21:43'),(19,19,'2017-08-25',398.20,'2017-08-25 06:21:43'),(20,20,'2017-08-25',396.11,'2017-08-25 06:21:43'),(21,21,'2017-08-25',394.90,'2017-08-25 06:21:43'),(22,22,'2017-08-25',388.14,'2017-08-25 06:21:43'),(23,23,'2017-08-25',406.27,'2017-08-25 06:21:42');
/*!40000 ALTER TABLE `trader_values` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `traders`
--

DROP TABLE IF EXISTS `traders`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `traders` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `nickname` varchar(255) COLLATE utf8_unicode_ci DEFAULT NULL,
  `created_at` datetime NOT NULL,
  `updated_at` datetime NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=24 DEFAULT CHARSET=utf8 COLLATE=utf8_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `traders`
--

LOCK TABLES `traders` WRITE;
/*!40000 ALTER TABLE `traders` DISABLE KEYS */;
INSERT INTO `traders` VALUES (1,'deshan','2017-08-25 04:33:34','2017-08-25 04:33:34'),(2,'jaynemesis','2017-08-25 04:33:34','2017-08-25 04:33:34'),(3,'Mari22','2017-08-25 04:33:34','2017-08-25 04:33:34'),(4,'stebliss','2017-08-25 04:33:34','2017-08-25 04:33:34'),(5,'plomesgate','2017-08-25 04:33:34','2017-08-25 04:33:34'),(6,'6084330642','2017-08-25 04:33:34','2017-08-25 04:33:34'),(7,'LMNRTYInvestment','2017-08-25 04:33:34','2017-08-25 04:33:34'),(8,'b4rk13','2017-08-25 04:33:34','2017-08-25 04:33:34'),(9,'MarcinWdowiak','2017-08-25 04:33:34','2017-08-25 04:33:34'),(10,'Kepler36','2017-08-25 04:33:34','2017-08-25 04:33:34'),(11,'isssso','2017-08-25 04:33:34','2017-08-25 04:33:34'),(12,'Quantas','2017-08-25 04:33:34','2017-08-25 04:33:34'),(13,'Burundukchip','2017-08-25 04:33:34','2017-08-25 04:33:34'),(14,'shammad','2017-08-25 04:33:34','2017-08-25 04:33:34'),(15,'vjeko5','2017-08-25 04:33:34','2017-08-25 04:33:34'),(16,'szanka','2017-08-25 04:33:34','2017-08-25 04:33:34'),(17,'AlexPlesk','2017-08-25 04:33:34','2017-08-25 04:33:34'),(18,'filoki','2017-08-25 04:33:34','2017-08-25 04:33:34'),(19,'Schmidtwin','2017-08-25 04:33:34','2017-08-25 04:33:34'),(20,'Talky51','2017-08-25 04:33:34','2017-08-25 04:33:34'),(21,'nibs81','2017-08-25 04:33:34','2017-08-25 04:33:34'),(22,'Alvindu13','2017-08-25 04:33:34','2017-08-25 04:33:34'),(23,'Maximefsr7','2017-08-25 04:33:35','2017-08-25 04:33:35');
/*!40000 ALTER TABLE `traders` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2017-08-25 14:09:07
