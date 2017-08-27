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
INSERT INTO `schema_migrations` VALUES ('20170820094003'),('20170820094139'),('20170825055638'),('20170825111350'),('20170826115604'),('20170826154230'),('20170827073233');
/*!40000 ALTER TABLE `schema_migrations` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `trader_statistics`
--

DROP TABLE IF EXISTS `trader_statistics`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `trader_statistics` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `trader_id` int(11) DEFAULT NULL,
  `in_date` date DEFAULT NULL,
  `risk_score` int(11) DEFAULT '0',
  `trades_per_week` double DEFAULT '0',
  `max_daily_drawdown` double DEFAULT '0',
  `max_weekly_drawdown` double DEFAULT '0',
  `max_yearly_drawdown` double DEFAULT '0',
  `avarage_holding_days` double DEFAULT '0',
  `profitable_week_percent` double DEFAULT '0',
  `created_at` datetime NOT NULL,
  `updated_at` datetime NOT NULL,
  `last_12_months_profit_in_percent` float DEFAULT '0',
  `total_trades` int(11) DEFAULT '0',
  `profitable_trades_in_percent` float DEFAULT NULL,
  `avarage_profit_per_trade_in_percent` float DEFAULT NULL,
  `avarage_loss_per_trade_in_percent` float DEFAULT NULL,
  `trades_in_stocks_in_percent` float DEFAULT NULL,
  `trades_in_cryptos_in_percent` float DEFAULT NULL,
  `trades_in_currencies_in_percent` float DEFAULT NULL,
  `trades_in_commodities_in_percent` float DEFAULT NULL,
  `trades_in_indices_in_percent` float DEFAULT NULL,
  `trades_in_people_in_percent` float DEFAULT NULL,
  `trades_in_etfs_in_percent` float DEFAULT NULL,
  `active_since` date DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8 COLLATE=utf8_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `trader_statistics`
--

LOCK TABLES `trader_statistics` WRITE;
/*!40000 ALTER TABLE `trader_statistics` DISABLE KEYS */;
INSERT INTO `trader_statistics` VALUES (1,19,'2017-08-26',5,14.24,-6.07,-8.08,-13.35,91.29,100,'2017-08-26 15:34:19','2017-08-26 15:34:19',0,0,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL),(2,4,'2017-08-26',4,4.3,-7.24,-10.84,-16.87,83.4,85.71,'2017-08-26 15:35:10','2017-08-26 15:58:17',0,0,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL),(3,20,'2017-08-27',6,24.62,-12.57,-19.2,-44.87,2.5,55.74,'2017-08-27 09:48:32','2017-08-27 09:48:32',373.28,517,44.29,22.98,-10.34,15.03,31.53,23.03,19.52,4.25,4.56,1.93,'2017-04-03'),(4,5,'2017-08-27',8,5.36,-80.68,-80.68,-80.68,6.5,67.86,'2017-08-27 09:48:58','2017-08-27 09:48:58',-75.96,300,65,11.69,-30.73,0.33,13,38.99,18.67,5.33,0,23.66,'2014-01-31'),(5,1,'2017-08-27',7,22.45,-100,-100,-100,0.33,59.4,'2017-08-27 09:49:18','2017-08-27 09:49:18',-100,449,63.7,14.99,-37.04,1.77,1.12,71.04,26.06,0,0,0,'2009-10-27');
/*!40000 ALTER TABLE `trader_statistics` ENABLE KEYS */;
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
) ENGINE=InnoDB AUTO_INCREMENT=70 DEFAULT CHARSET=utf8 COLLATE=utf8_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `trader_values`
--

LOCK TABLES `trader_values` WRITE;
/*!40000 ALTER TABLE `trader_values` DISABLE KEYS */;
INSERT INTO `trader_values` VALUES (1,1,'2017-08-25',401.31,'2017-08-25 15:50:29'),(2,2,'2017-08-25',404.54,'2017-08-25 15:50:28'),(3,3,'2017-08-25',403.14,'2017-08-25 15:50:28'),(4,4,'2017-08-25',404.61,'2017-08-25 15:50:28'),(5,5,'2017-08-25',430.11,'2017-08-25 15:50:28'),(6,6,'2017-08-25',404.48,'2017-08-25 15:50:28'),(7,7,'2017-08-25',403.25,'2017-08-25 15:50:28'),(8,8,'2017-08-25',402.32,'2017-08-25 15:50:28'),(9,9,'2017-08-25',401.43,'2017-08-25 15:50:29'),(10,10,'2017-08-25',401.21,'2017-08-25 15:50:29'),(11,11,'2017-08-25',400.46,'2017-08-25 15:50:29'),(12,12,'2017-08-25',407.45,'2017-08-25 15:50:28'),(13,13,'2017-08-25',400.05,'2017-08-25 15:50:29'),(14,14,'2017-08-25',399.70,'2017-08-25 15:50:29'),(15,15,'2017-08-25',397.37,'2017-08-25 15:50:29'),(16,16,'2017-08-25',399.77,'2017-08-25 15:50:29'),(17,17,'2017-08-25',398.14,'2017-08-25 15:50:29'),(18,18,'2017-08-25',398.65,'2017-08-25 15:50:29'),(19,19,'2017-08-25',398.15,'2017-08-25 15:50:29'),(20,20,'2017-08-25',407.95,'2017-08-25 15:50:28'),(21,21,'2017-08-25',394.39,'2017-08-25 15:50:29'),(22,22,'2017-08-25',386.96,'2017-08-25 15:50:29'),(23,23,'2017-08-25',396.94,'2017-08-25 15:50:29'),(24,20,'2017-08-26',415.07,'2017-08-26 10:37:08'),(25,5,'2017-08-26',412.03,'2017-08-26 10:37:08'),(26,1,'2017-08-26',405.00,'2017-08-26 10:37:08'),(27,12,'2017-08-26',407.45,'2017-08-26 10:37:08'),(28,4,'2017-08-26',402.93,'2017-08-26 10:37:08'),(29,2,'2017-08-26',403.01,'2017-08-26 10:37:08'),(30,3,'2017-08-26',402.83,'2017-08-26 10:37:08'),(31,6,'2017-08-26',402.61,'2017-08-26 10:37:08'),(32,7,'2017-08-26',402.11,'2017-08-26 10:37:08'),(33,8,'2017-08-26',401.44,'2017-08-26 10:37:08'),(34,9,'2017-08-26',401.34,'2017-08-26 10:37:08'),(35,10,'2017-08-26',401.10,'2017-08-26 10:37:08'),(36,13,'2017-08-26',400.39,'2017-08-26 10:37:08'),(37,11,'2017-08-26',400.30,'2017-08-26 10:37:08'),(38,16,'2017-08-26',400.12,'2017-08-26 10:37:08'),(39,14,'2017-08-26',399.50,'2017-08-26 10:37:08'),(40,18,'2017-08-26',398.65,'2017-08-26 10:37:08'),(41,19,'2017-08-26',397.72,'2017-08-26 10:37:08'),(42,17,'2017-08-26',397.80,'2017-08-26 10:37:08'),(43,15,'2017-08-26',396.52,'2017-08-26 10:37:08'),(44,21,'2017-08-26',393.88,'2017-08-26 10:37:08'),(45,23,'2017-08-26',380.94,'2017-08-26 10:37:08'),(46,22,'2017-08-26',386.39,'2017-08-26 10:37:08'),(47,20,'2017-08-27',415.07,'2017-08-27 09:46:49'),(48,5,'2017-08-27',412.03,'2017-08-27 09:46:49'),(49,1,'2017-08-27',405.29,'2017-08-27 09:46:49'),(50,12,'2017-08-27',407.45,'2017-08-27 09:46:49'),(51,6,'2017-08-27',404.30,'2017-08-27 09:46:49'),(52,2,'2017-08-27',403.03,'2017-08-27 09:46:49'),(53,4,'2017-08-27',402.76,'2017-08-27 09:46:49'),(54,3,'2017-08-27',402.42,'2017-08-27 09:46:49'),(55,7,'2017-08-27',402.11,'2017-08-27 09:46:49'),(56,8,'2017-08-27',401.48,'2017-08-27 09:46:49'),(57,9,'2017-08-27',401.20,'2017-08-27 09:46:49'),(58,10,'2017-08-27',401.10,'2017-08-27 09:46:49'),(59,13,'2017-08-27',400.36,'2017-08-27 09:46:49'),(60,11,'2017-08-27',400.30,'2017-08-27 09:46:49'),(61,16,'2017-08-27',400.12,'2017-08-27 09:46:49'),(62,14,'2017-08-27',399.50,'2017-08-27 09:46:49'),(63,18,'2017-08-27',398.65,'2017-08-27 09:46:49'),(64,19,'2017-08-27',397.98,'2017-08-27 09:46:49'),(65,17,'2017-08-27',397.16,'2017-08-27 09:46:49'),(66,15,'2017-08-27',396.52,'2017-08-27 09:46:49'),(67,21,'2017-08-27',392.75,'2017-08-27 09:46:49'),(68,22,'2017-08-27',383.73,'2017-08-27 09:46:49'),(69,23,'2017-08-27',373.04,'2017-08-27 09:46:49');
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
  `risk_score` int(11) DEFAULT '0',
  `trades_per_week` double DEFAULT '0',
  `max_daily_drawdown` double DEFAULT '0',
  `max_weekly_drawdown` double DEFAULT '0',
  `max_yearly_drawdown` double DEFAULT '0',
  `avarage_holding_days` double DEFAULT '0',
  `profitable_week_percent` double DEFAULT '0',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=27 DEFAULT CHARSET=utf8 COLLATE=utf8_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `traders`
--

LOCK TABLES `traders` WRITE;
/*!40000 ALTER TABLE `traders` DISABLE KEYS */;
INSERT INTO `traders` VALUES (1,'deshan','2017-08-25 04:33:34','2017-08-25 15:50:43',7,0,0,0,0,0,0),(2,'jaynemesis','2017-08-25 04:33:34','2017-08-25 15:50:43',5,0,0,0,0,0,0),(3,'Mari22','2017-08-25 04:33:34','2017-08-25 15:50:42',6,0,0,0,0,0,0),(4,'stebliss','2017-08-25 04:33:34','2017-08-25 15:50:42',5,0,0,0,0,0,0),(5,'plomesgate','2017-08-25 04:33:34','2017-08-25 15:50:43',7,0,0,0,0,0,0),(6,'6084330642','2017-08-25 04:33:34','2017-08-25 15:50:42',6,0,0,0,0,0,0),(7,'LMNRTYInvestment','2017-08-25 04:33:34','2017-08-25 15:50:43',6,0,0,0,0,0,0),(8,'b4rk13','2017-08-25 04:33:34','2017-08-25 15:50:43',7,0,0,0,0,0,0),(9,'MarcinWdowiak','2017-08-25 04:33:34','2017-08-25 15:50:43',4,0,0,0,0,0,0),(10,'Kepler36','2017-08-25 04:33:34','2017-08-25 15:50:43',6,0,0,0,0,0,0),(11,'isssso','2017-08-25 04:33:34','2017-08-25 15:50:42',3,0,0,0,0,0,0),(12,'Quantas','2017-08-25 04:33:34','2017-08-25 15:50:43',6,0,0,0,0,0,0),(13,'Burundukchip','2017-08-25 04:33:34','2017-08-25 15:50:43',3,0,0,0,0,0,0),(14,'shammad','2017-08-25 04:33:34','2017-08-25 15:50:43',4,0,0,0,0,0,0),(15,'vjeko5','2017-08-25 04:33:34','2017-08-25 15:50:42',5,0,0,0,0,0,0),(16,'szanka','2017-08-25 04:33:34','2017-08-25 15:50:42',2,0,0,0,0,0,0),(17,'AlexPlesk','2017-08-25 04:33:34','2017-08-25 15:50:42',4,0,0,0,0,0,0),(18,'filoki','2017-08-25 04:33:34','2017-08-25 15:50:42',2,0,0,0,0,0,0),(19,'Schmidtwin','2017-08-25 04:33:34','2017-08-25 15:50:42',5,0,0,0,0,0,0),(20,'Talky51','2017-08-25 04:33:34','2017-08-25 15:50:43',5,0,0,0,0,0,0),(21,'nibs81','2017-08-25 04:33:34','2017-08-25 15:50:43',7,0,0,0,0,0,0),(22,'Alvindu13','2017-08-25 04:33:34','2017-08-25 15:50:43',4,0,0,0,0,0,0),(23,'Maximefsr7','2017-08-25 04:33:35','2017-08-25 15:50:43',6,0,0,0,0,0,0),(24,'AnnieToro','2017-08-25 15:50:42','2017-08-25 15:50:42',6,0,0,0,0,0,0),(25,'Davidedellaquila','2017-08-25 15:50:43','2017-08-25 15:50:43',8,0,0,0,0,0,0),(26,'RobHansen','2017-08-25 15:50:43','2017-08-25 15:50:43',0,0,0,0,0,0,0);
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

-- Dump completed on 2017-08-27 16:49:18
