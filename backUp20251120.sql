CREATE DATABASE  IF NOT EXISTS `venta_vino` /*!40100 DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci */ /*!80016 DEFAULT ENCRYPTION='N' */;
USE `venta_vino`;
-- MySQL dump 10.13  Distrib 8.0.43, for Win64 (x86_64)
--
-- Host: localhost    Database: venta_vino
-- ------------------------------------------------------
-- Server version	8.0.43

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
-- Table structure for table `cliente`
--

DROP TABLE IF EXISTS `cliente`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `cliente` (
  `id_cliente` int NOT NULL AUTO_INCREMENT,
  `nombre` varchar(80) NOT NULL,
  `tipo_documento` varchar(80) NOT NULL,
  `numero_documento` varchar(20) NOT NULL,
  `direccion` varchar(180) DEFAULT NULL,
  `tlf_celular` varchar(20) DEFAULT NULL,
  `mail` varchar(80) NOT NULL,
  `fecha` datetime DEFAULT (now()),
  PRIMARY KEY (`id_cliente`)
) ENGINE=InnoDB AUTO_INCREMENT=21 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `cliente`
--

LOCK TABLES `cliente` WRITE;
/*!40000 ALTER TABLE `cliente` DISABLE KEYS */;
INSERT INTO `cliente` VALUES (1,'Beau Marlowe','DNI','091071491','Genderqueer','091400020','bmarlowe1@yellowpages.com','2025-11-20 19:14:23'),(2,'Alejoa Burhill','DNI','063104972','Centro este','065502608','aburhill2@cisco.com','2025-11-20 19:14:23'),(3,'Faustine Corrado','LC','103110046','Sur','303072793','fcorrado3@businessweek.com','2025-11-20 19:14:23'),(4,'Aguie Clark','LC','021202337','Zona Norte','053107633','aclark4@surveymonkey.com','2025-11-20 19:14:23'),(5,'Stephanus Cogar','LC','211170088','Ezeiza','061106655','scogar5@state.tx.us','2025-11-20 19:14:23'),(6,'Alric Gunthorp','DNI','101100540','Canuelas','031317380','agunthorp6@flickr.com','2025-11-20 19:14:23'),(7,'Chadwick Grisley','LC','011402008','Padua','114917623','cgrisley7@amazon.com','2025-11-20 19:14:23'),(8,'Reagan Gundry','LC','051405324','San Pedro','073909578','rgundry8@vkontakte.ru','2025-11-20 19:14:23'),(9,'Alic Youle','LC','081200586','San Justo','103103354','ayoule9@thetimes.co.uk','2025-11-20 19:14:23'),(10,'Timothy Holyland','LC','021272626','Moreno','054001712','tholylanda@woothemes.com','2025-11-20 19:14:23'),(11,'Jami Harflete','DNI','111101377','San Fernando','043308620','jharfleteb@google.ca','2025-11-20 19:14:23'),(12,'Ardyce Lovelace','DNI','086518765','Tigre','084201621','alovelacec@rediff.com','2025-11-20 19:14:23'),(13,'Sascha Blunt','DNI','122000247','San Telmo','065301155','sbluntd@rambler.ru','2025-11-20 19:14:23'),(14,'Daryl Dutnall','DNI','081005794','Flores','263190812','ddutnalle@dailymotion.com','2025-11-20 19:14:23'),(15,'Farlee Emberson','LC','321181271','Ituzango','113014077','fembersonf@newsvine.com','2025-11-20 19:14:23'),(16,'Janaye Mooreed','DNI','061205475','San Pedro','122105728','jmooreedg@wsj.com','2025-11-20 19:14:23'),(17,'Steffen Ring','DNI','073900739','San Telmo','064101589','sringh@paypal.com','2025-11-20 19:14:23'),(18,'Dennet Ewen','LC','263184996','Padua','074001048','deweni@e-recht24.de','2025-11-20 19:14:23'),(19,'Emanuele Abramov','LC','091212179','Ezeiza','071924898','eabramovj@booking.com','2025-11-20 19:14:23'),(20,'Willdon Rillett','DNI','084202442','Canuelas','082901596','wrillettk@dyndns.org','2025-11-20 19:14:23');
/*!40000 ALTER TABLE `cliente` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `detalle_factura`
--

DROP TABLE IF EXISTS `detalle_factura`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `detalle_factura` (
  `id_detalle_factura` int NOT NULL AUTO_INCREMENT,
  `numero_factura` int NOT NULL,
  `id_stock` int NOT NULL,
  `id_producto` int NOT NULL,
  `cantidad` int NOT NULL,
  `precio` decimal(10,2) NOT NULL,
  `sub_total` decimal(10,2) DEFAULT NULL,
  PRIMARY KEY (`id_detalle_factura`,`numero_factura`),
  KEY `id_stock` (`id_stock`),
  KEY `id_producto` (`id_producto`),
  CONSTRAINT `detalle_factura_ibfk_1` FOREIGN KEY (`id_stock`) REFERENCES `stock` (`id_stock`),
  CONSTRAINT `detalle_factura_ibfk_2` FOREIGN KEY (`id_producto`) REFERENCES `producto` (`id_producto`)
) ENGINE=InnoDB AUTO_INCREMENT=22 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `detalle_factura`
--

LOCK TABLES `detalle_factura` WRITE;
/*!40000 ALTER TABLE `detalle_factura` DISABLE KEYS */;
INSERT INTO `detalle_factura` VALUES (1,1,2,2,5,35500.00,177500.00),(2,1,5,5,4,3500.00,14000.00),(3,1,6,6,6,18500.00,111000.00),(4,1,7,7,8,17500.00,140000.00),(5,1,3,3,4,1500.00,6000.00),(6,2,10,10,3,16500.00,49500.00),(7,2,11,11,3,56100.00,168300.00),(8,2,12,12,3,96100.00,288300.00),(9,3,8,8,3,19610.00,58830.00),(10,4,1,1,3,5500.00,16500.00),(11,4,16,16,3,17100.00,51300.00),(12,5,15,15,3,5600.00,16800.00),(13,6,5,5,3,3500.00,10500.00),(14,7,7,7,3,17500.00,52500.00),(15,8,13,13,3,45120.00,135360.00),(16,9,4,4,3,9500.00,28500.00),(17,10,9,9,3,13600.00,40800.00),(18,10,5,5,3,3500.00,10500.00),(19,10,6,6,3,18500.00,55500.00),(20,10,4,4,3,9500.00,28500.00);
/*!40000 ALTER TABLE `detalle_factura` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `factura`
--

DROP TABLE IF EXISTS `factura`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `factura` (
  `numero_factura` int NOT NULL AUTO_INCREMENT,
  `id_cliente` int NOT NULL,
  `fecha` date DEFAULT NULL,
  `id_usuario` int DEFAULT NULL,
  PRIMARY KEY (`numero_factura`),
  KEY `id_cliente` (`id_cliente`),
  CONSTRAINT `factura_ibfk_1` FOREIGN KEY (`id_cliente`) REFERENCES `cliente` (`id_cliente`)
) ENGINE=InnoDB AUTO_INCREMENT=12 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `factura`
--

LOCK TABLES `factura` WRITE;
/*!40000 ALTER TABLE `factura` DISABLE KEYS */;
INSERT INTO `factura` VALUES (1,1,'2025-09-25',1),(2,2,'2025-09-30',2),(3,3,'2025-10-02',2),(4,4,'2025-10-07',2),(5,5,'2025-10-10',1),(6,6,'2025-10-13',1),(7,7,'2025-10-15',1),(8,8,'2025-10-20',1),(9,9,'2025-11-01',1),(10,10,'2025-11-03',2);
/*!40000 ALTER TABLE `factura` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `logs_stock`
--

DROP TABLE IF EXISTS `logs_stock`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `logs_stock` (
  `id_log_stock` int NOT NULL AUTO_INCREMENT,
  `id_stock` int DEFAULT NULL,
  `id_producto` int DEFAULT NULL,
  `tipo` varchar(80) DEFAULT NULL,
  `precio` decimal(10,2) DEFAULT NULL,
  `id_usuario` int DEFAULT NULL,
  `fecha` datetime DEFAULT (now()),
  PRIMARY KEY (`id_log_stock`)
) ENGINE=InnoDB AUTO_INCREMENT=43 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `logs_stock`
--

LOCK TABLES `logs_stock` WRITE;
/*!40000 ALTER TABLE `logs_stock` DISABLE KEYS */;
INSERT INTO `logs_stock` VALUES (1,1,1,'INSERT',5500.00,1,'2025-11-20 19:14:23'),(2,2,2,'INSERT',35500.00,1,'2025-11-20 19:14:23'),(3,3,3,'INSERT',1500.00,1,'2025-11-20 19:14:23'),(4,4,4,'INSERT',9500.00,1,'2025-11-20 19:14:23'),(5,5,5,'INSERT',3500.00,1,'2025-11-20 19:14:23'),(6,6,6,'INSERT',18500.00,2,'2025-11-20 19:14:23'),(7,7,7,'INSERT',17500.00,2,'2025-11-20 19:14:23'),(8,8,8,'INSERT',19610.00,1,'2025-11-20 19:14:23'),(9,9,9,'INSERT',13600.00,2,'2025-11-20 19:14:23'),(10,10,10,'INSERT',16500.00,3,'2025-11-20 19:14:23'),(11,11,11,'INSERT',56100.00,1,'2025-11-20 19:14:23'),(12,12,12,'INSERT',96100.00,1,'2025-11-20 19:14:23'),(13,13,13,'INSERT',45120.00,3,'2025-11-20 19:14:23'),(14,14,15,'INSERT',5600.00,3,'2025-11-20 19:14:23'),(15,15,16,'INSERT',17100.00,3,'2025-11-20 19:14:23'),(16,16,17,'INSERT',13600.00,1,'2025-11-20 19:14:23'),(17,17,18,'INSERT',29600.00,2,'2025-11-20 19:14:23'),(18,18,19,'INSERT',36100.00,2,'2025-11-20 19:14:23'),(19,19,19,'INSERT',15600.00,2,'2025-11-20 19:14:23'),(20,20,20,'INSERT',13600.00,1,'2025-11-20 19:14:23'),(21,2,2,'UPDATE despues INSERT del DETALLE_FACTURA',35500.00,1,'2025-11-20 19:14:23'),(22,5,5,'UPDATE despues INSERT del DETALLE_FACTURA',3500.00,1,'2025-11-20 19:14:23'),(23,6,6,'UPDATE despues INSERT del DETALLE_FACTURA',18500.00,2,'2025-11-20 19:14:23'),(24,7,7,'UPDATE despues INSERT del DETALLE_FACTURA',17500.00,2,'2025-11-20 19:14:23'),(25,3,3,'UPDATE despues INSERT del DETALLE_FACTURA',1500.00,1,'2025-11-20 19:14:23'),(26,10,10,'UPDATE despues INSERT del DETALLE_FACTURA',16500.00,3,'2025-11-20 19:14:23'),(27,11,11,'UPDATE despues INSERT del DETALLE_FACTURA',56100.00,1,'2025-11-20 19:14:23'),(28,12,12,'UPDATE despues INSERT del DETALLE_FACTURA',96100.00,1,'2025-11-20 19:14:23'),(29,8,8,'UPDATE despues INSERT del DETALLE_FACTURA',19610.00,1,'2025-11-20 19:14:23'),(30,1,1,'UPDATE despues INSERT del DETALLE_FACTURA',5500.00,1,'2025-11-20 19:14:23'),(31,15,16,'UPDATE despues INSERT del DETALLE_FACTURA',17100.00,3,'2025-11-20 19:14:23'),(32,14,15,'UPDATE despues INSERT del DETALLE_FACTURA',5600.00,3,'2025-11-20 19:14:23'),(33,5,5,'UPDATE despues INSERT del DETALLE_FACTURA',3500.00,1,'2025-11-20 19:14:23'),(34,7,7,'UPDATE despues INSERT del DETALLE_FACTURA',17500.00,2,'2025-11-20 19:14:23'),(35,13,13,'UPDATE despues INSERT del DETALLE_FACTURA',45120.00,3,'2025-11-20 19:14:23'),(36,4,4,'UPDATE despues INSERT del DETALLE_FACTURA',9500.00,1,'2025-11-20 19:14:23'),(37,9,9,'UPDATE despues INSERT del DETALLE_FACTURA',13600.00,2,'2025-11-20 19:14:23'),(38,5,5,'UPDATE despues INSERT del DETALLE_FACTURA',3500.00,1,'2025-11-20 19:14:23'),(39,6,6,'UPDATE despues INSERT del DETALLE_FACTURA',18500.00,2,'2025-11-20 19:14:23'),(40,4,4,'UPDATE despues INSERT del DETALLE_FACTURA',9500.00,1,'2025-11-20 19:14:23');
/*!40000 ALTER TABLE `logs_stock` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `perfil`
--

DROP TABLE IF EXISTS `perfil`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `perfil` (
  `id_perfil` int NOT NULL AUTO_INCREMENT,
  `descripcion` varchar(80) NOT NULL,
  `fecha` datetime DEFAULT (now()),
  PRIMARY KEY (`id_perfil`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `perfil`
--

LOCK TABLES `perfil` WRITE;
/*!40000 ALTER TABLE `perfil` DISABLE KEYS */;
INSERT INTO `perfil` VALUES (1,'Analista','2025-11-20 19:14:23'),(2,'Lider','2025-11-20 19:14:23'),(3,'Consultor','2025-11-20 19:14:23');
/*!40000 ALTER TABLE `perfil` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `producto`
--

DROP TABLE IF EXISTS `producto`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `producto` (
  `id_producto` int NOT NULL AUTO_INCREMENT,
  `nombre` varchar(80) NOT NULL,
  `tipo` varchar(20) NOT NULL,
  `anio` int DEFAULT NULL,
  `descripcion` varchar(100) NOT NULL,
  `id_usuario` int DEFAULT NULL,
  PRIMARY KEY (`id_producto`)
) ENGINE=InnoDB AUTO_INCREMENT=21 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `producto`
--

LOCK TABLES `producto` WRITE;
/*!40000 ALTER TABLE `producto` DISABLE KEYS */;
INSERT INTO `producto` VALUES (1,'Homemade Salsa','Food - Condiments',1990,'Fresh salsa made with tomatoes, onions, and cilantro.',1),(2,'Wireless Induction Charger','Electronics',1996,'Qi-certified charger for fast wireless charging of smartphones.',1),(3,'Dried Mango Slices','Food - Snacks',1994,'Sweet and chewy dried mango slices, perfect for snacking.',1),(4,'Travel Pillow with Memory Foam','Travel',1997,'Ergonomically designed neck pillow for comfortable travel.',1),(5,'Herbal Tea Sampler Box','Food',2002,'Assorted collection of herbal teas for relaxation and wellness.',1),(6,'Window Bird Feeder','Outdoor',1998,'Suction cup bird feeder for close-up bird watching.',2),(7,'Cat Tree with Scratching Posts','Pets',1996,'Multi-level cat tree for play and scratching.',2),(8,'Electric Griddle','Kitchen',2012,'Large electric griddle for family meals.',2),(9,'Portable Hammock with Stand','Outdoor',1990,'Lightweight hammock with a sturdy stand for relaxation anywhere.',2),(10,'Collapsible Water Bottle','Fitness',2002,'Space-saving collapsible bottle for outdoor activities.',2),(11,'Pineapple Coconut Bars','Food - Snacks',2011,'Refreshing dessert bars made with pineapple and coconut.',2),(12,'Savory Oatmeal','Food - Breakfast',1995,'Oatmeal made with savory spices and vegetables.',2),(13,'Peas (frozen)','Food - Frozen Foods',2002,'Frozen green peas, a great addition to meals.',2),(14,'Savory Mushroom Risotto','Food - Gourmet Rice',1990,'Creamy risotto infused with wild mushrooms.',1),(15,'Magnetic Phone Case','Accessories',1996,'Stylish case with magnetic closure for smartphones.',1),(16,'Tea Infuser','Kitchen',2009,'Silicone tea infuser for brewing loose leaf tea.',1),(17,'Face Mask Set','Health',2012,'Set of five reusable fabric face masks.',1),(18,'Mini Projector','Electronics',1999,'Portable projector with 1080p resolution for movies.',1),(19,'Peach Green Tea','Food - Beverages',2006,'Refreshing green tea infused with peach, perfect for a hot day.',1),(20,'Ankle Boots','Clothing - Footwear',1988,'Stylish leather ankle boots with a block heel, perfect for fall styling.',1);
/*!40000 ALTER TABLE `producto` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `stock`
--

DROP TABLE IF EXISTS `stock`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `stock` (
  `id_stock` int NOT NULL AUTO_INCREMENT,
  `id_producto` int NOT NULL,
  `cantidad` int NOT NULL,
  `precio` decimal(10,2) DEFAULT NULL,
  `dscto` decimal(5,2) DEFAULT NULL,
  `fecha` datetime DEFAULT (now()),
  `id_usuario` int DEFAULT NULL,
  PRIMARY KEY (`id_stock`),
  KEY `id_producto` (`id_producto`),
  CONSTRAINT `stock_ibfk_1` FOREIGN KEY (`id_producto`) REFERENCES `producto` (`id_producto`)
) ENGINE=InnoDB AUTO_INCREMENT=22 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `stock`
--

LOCK TABLES `stock` WRITE;
/*!40000 ALTER TABLE `stock` DISABLE KEYS */;
INSERT INTO `stock` VALUES (1,1,197,5500.00,NULL,'2025-11-20 19:14:23',1),(2,2,115,35500.00,3.00,'2025-11-20 19:14:23',1),(3,3,66,1500.00,NULL,'2025-11-20 19:14:23',1),(4,4,124,9500.00,5.00,'2025-11-20 19:14:23',1),(5,5,210,3500.00,10.00,'2025-11-20 19:14:23',1),(6,6,21,18500.00,6.00,'2025-11-20 19:14:23',2),(7,7,39,17500.00,15.00,'2025-11-20 19:14:23',2),(8,8,95,19610.00,NULL,'2025-11-20 19:14:23',1),(9,9,23,13600.00,NULL,'2025-11-20 19:14:23',2),(10,10,24,16500.00,5.00,'2025-11-20 19:14:23',3),(11,11,31,56100.00,2.00,'2025-11-20 19:14:23',1),(12,12,61,96100.00,NULL,'2025-11-20 19:14:23',1),(13,13,58,45120.00,NULL,'2025-11-20 19:14:23',3),(14,15,43,5600.00,8.00,'2025-11-20 19:14:23',3),(15,16,93,17100.00,12.00,'2025-11-20 19:14:23',3),(16,17,75,13600.00,16.00,'2025-11-20 19:14:23',1),(17,18,36,29600.00,NULL,'2025-11-20 19:14:23',2),(18,19,76,36100.00,5.00,'2025-11-20 19:14:23',2),(19,19,85,15600.00,3.20,'2025-11-20 19:14:23',2),(20,20,21,13600.00,NULL,'2025-11-20 19:14:23',1);
/*!40000 ALTER TABLE `stock` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `usuario`
--

DROP TABLE IF EXISTS `usuario`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `usuario` (
  `id_usuario` int NOT NULL AUTO_INCREMENT,
  `nombre` varchar(80) NOT NULL,
  `fecha` datetime DEFAULT (now()),
  PRIMARY KEY (`id_usuario`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `usuario`
--

LOCK TABLES `usuario` WRITE;
/*!40000 ALTER TABLE `usuario` DISABLE KEYS */;
INSERT INTO `usuario` VALUES (1,'Nadia Mihalache','2025-11-20 19:14:23'),(2,'Dylan Guevara','2025-11-20 19:14:23'),(3,'Bruno Urguiles','2025-11-20 19:14:23'),(4,'Damian Fiscalini','2025-11-20 19:14:23');
/*!40000 ALTER TABLE `usuario` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `usuario_x_perfil`
--

DROP TABLE IF EXISTS `usuario_x_perfil`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `usuario_x_perfil` (
  `id_usuario` int NOT NULL,
  `id_perfil` int NOT NULL,
  `fecha` datetime DEFAULT (now()),
  PRIMARY KEY (`id_usuario`,`id_perfil`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `usuario_x_perfil`
--

LOCK TABLES `usuario_x_perfil` WRITE;
/*!40000 ALTER TABLE `usuario_x_perfil` DISABLE KEYS */;
INSERT INTO `usuario_x_perfil` VALUES (1,1,'2025-11-20 19:14:23'),(2,2,'2025-11-20 19:14:23'),(3,1,'2025-11-20 19:14:23'),(4,3,'2025-11-20 19:14:23');
/*!40000 ALTER TABLE `usuario_x_perfil` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Temporary view structure for view `v_cliente_compraron`
--

DROP TABLE IF EXISTS `v_cliente_compraron`;
/*!50001 DROP VIEW IF EXISTS `v_cliente_compraron`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `v_cliente_compraron` AS SELECT 
 1 AS `id_cliente`,
 1 AS `numero_factura`,
 1 AS `nombre`,
 1 AS `numero_documento`,
 1 AS `mail`*/;
SET character_set_client = @saved_cs_client;

--
-- Temporary view structure for view `v_producto_vendidos`
--

DROP TABLE IF EXISTS `v_producto_vendidos`;
/*!50001 DROP VIEW IF EXISTS `v_producto_vendidos`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `v_producto_vendidos` AS SELECT 
 1 AS `id_producto`,
 1 AS `nombre`,
 1 AS `fecha`,
 1 AS `id_cliente`*/;
SET character_set_client = @saved_cs_client;

--
-- Temporary view structure for view `v_stock_producto`
--

DROP TABLE IF EXISTS `v_stock_producto`;
/*!50001 DROP VIEW IF EXISTS `v_stock_producto`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `v_stock_producto` AS SELECT 
 1 AS `id_stock`,
 1 AS `id_producto`,
 1 AS `nombre`,
 1 AS `tipo`,
 1 AS `anio`,
 1 AS `descripcion`,
 1 AS `cantidad`,
 1 AS `precio`*/;
SET character_set_client = @saved_cs_client;

--
-- Dumping routines for database 'venta_vino'
--
/*!50003 DROP FUNCTION IF EXISTS `f_Nombre_Producto` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` FUNCTION `f_Nombre_Producto`(p_ID_PRODUCTO INT) RETURNS varchar(80) CHARSET utf8mb4
    DETERMINISTIC
BEGIN
	DECLARE v_nombre VARCHAR(80);
    
	SELECT	P.nombre
	INTO	v_nombre
	FROM	PRODUCTO P
	WHERE	P.id_producto = p_ID_PRODUCTO;
    
    RETURN v_nombre;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP FUNCTION IF EXISTS `f_Producto_Descuento` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` FUNCTION `f_Producto_Descuento`(p_ID_PRODUCTO INT) RETURNS int
    DETERMINISTIC
BEGIN
	DECLARE v_dscto INT;
    
	SELECT	S.dscto
	INTO	v_dscto
	FROM	STOCK S
		INNER JOIN PRODUCTO P
			ON DF.id_producto = P.id_producto
	WHERE	S.id_producto = p_ID_PRODUCTO;
    
    RETURN v_dscto;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP FUNCTION IF EXISTS `f_Stock_Producto` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` FUNCTION `f_Stock_Producto`(p_ID_PRODUCTO INT) RETURNS int
    DETERMINISTIC
BEGIN
	DECLARE v_cantidad INT;
    
	SELECT	S.cantidad
	INTO	v_cantidad
	FROM	STOCK S
	WHERE	S.id_producto = p_ID_PRODUCTO;
    
    RETURN v_cantidad;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `p_Cliente` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `p_Cliente`(IN P_id_cliente INT)
BEGIN
	SELECT	
		id_cliente,
		nombre,
		tipo_documento,
		numero_documento,
		direccion,
		tlf_celular,
		mail
	FROM	CLIENTE C
	WHERE	C.id_cliente = P_id_cliente;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `p_Factura_Por_Cliente` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `p_Factura_Por_Cliente`(IN P_id_cliente INT)
BEGIN
	SELECT	
		F.numero_factura,
		F.fecha,
        DF.id_producto,
		F_NOMBRE_PRODUCTO(DF.id_producto) as nombre,
		P.descripcion,
		DF.cantidad,
		DF.precio,
		DF.sub_total
	FROM	FACTURA F
		INNER JOIN DETALLE_FACTURA DF
			ON F.numero_factura = DF.numero_factura
		INNER JOIN PRODUCTO P
			ON DF.id_producto = P.id_producto
	WHERE	F.id_cliente = P_id_cliente;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `p_Inserta_Factura` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `p_Inserta_Factura`(
    IN p_id_cliente INT,
    IN p_fecha DATE,
    IN p_id_stock INT,
    IN p_id_producto INT,
    IN p_cantidad INT,
    IN p_id_usuario INT
)
BEGIN
	DECLARE numero_factura INT;
    DECLARE v_precio DECIMAL(10,2);
    DECLARE v_cantidad INT;
    
	--	obtener los valores de la vista
    SELECT	precio, cantidad
	INTO	v_precio, v_cantidad
    FROM	v_Stock_Producto 
    WHERE	id_producto = p_id_producto;

    --	evaluamos si hay suficiente stock de ese producto
    IF v_cantidad >= p_cantidad THEN
    
		INSERT INTO FACTURA (id_cliente, fecha, id_usuario) 
		VALUES (p_id_cliente, p_fecha, p_id_usuario);
		
		SET numero_factura = LAST_INSERT_ID();
    
		INSERT INTO DETALLE_FACTURA (numero_factura, id_stock, id_producto, cantidad, precio, sub_total) 
		VALUES (numero_factura, p_id_stock, p_id_producto, p_cantidad, v_precio, (p_cantidad * v_precio));
    END IF;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `p_Inserta_Stock` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `p_Inserta_Stock`(
	IN p_id_producto INT,
    IN p_cantidad INT,
    IN p_precio DECIMAL(10,2),
    IN p_dscto DECIMAL(5,2),
    IN p_id_usuario INT
)
BEGIN
	INSERT INTO STOCK (id_producto, cantidad, precio, dscto, id_usuario) 
    VALUES (p_id_producto, p_cantidad, p_precio, p_dscto, p_id_usuario);
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;

--
-- Final view structure for view `v_cliente_compraron`
--

/*!50001 DROP VIEW IF EXISTS `v_cliente_compraron`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_0900_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `v_cliente_compraron` AS select `f`.`id_cliente` AS `id_cliente`,`f`.`numero_factura` AS `numero_factura`,`c`.`nombre` AS `nombre`,`c`.`numero_documento` AS `numero_documento`,`c`.`mail` AS `mail` from (`factura` `f` join `cliente` `c` on((`f`.`id_cliente` = `c`.`id_cliente`))) */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `v_producto_vendidos`
--

/*!50001 DROP VIEW IF EXISTS `v_producto_vendidos`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_0900_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `v_producto_vendidos` AS select `df`.`id_producto` AS `id_producto`,`p`.`nombre` AS `nombre`,`f`.`fecha` AS `fecha`,`f`.`id_cliente` AS `id_cliente` from ((`factura` `f` join `detalle_factura` `df` on((`f`.`numero_factura` = `df`.`numero_factura`))) join `producto` `p` on((`df`.`id_producto` = `p`.`id_producto`))) */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `v_stock_producto`
--

/*!50001 DROP VIEW IF EXISTS `v_stock_producto`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_0900_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `v_stock_producto` AS select `s`.`id_stock` AS `id_stock`,`s`.`id_producto` AS `id_producto`,`p`.`nombre` AS `nombre`,`p`.`tipo` AS `tipo`,`p`.`anio` AS `anio`,`p`.`descripcion` AS `descripcion`,`s`.`cantidad` AS `cantidad`,`s`.`precio` AS `precio` from (`stock` `s` join `producto` `p` on((`s`.`id_producto` = `p`.`id_producto`))) */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2025-11-20 19:46:29
