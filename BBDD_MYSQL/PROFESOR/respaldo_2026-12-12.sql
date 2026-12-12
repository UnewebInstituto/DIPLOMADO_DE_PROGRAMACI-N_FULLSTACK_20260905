-- MariaDB dump 10.19  Distrib 10.4.32-MariaDB, for Win64 (AMD64)
--
-- Host: localhost    Database: bd_sab_profesor
-- ------------------------------------------------------
-- Server version	10.4.32-MariaDB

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
-- Table structure for table `alumnos`
--

DROP TABLE IF EXISTS `alumnos`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `alumnos` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `nombre` varchar(80) DEFAULT NULL,
  `apellido` varchar(80) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=8 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `alumnos`
--

LOCK TABLES `alumnos` WRITE;
/*!40000 ALTER TABLE `alumnos` DISABLE KEYS */;
INSERT INTO `alumnos` VALUES (1,'MARIAJOSE','ACOSTA'),(2,'IVETT','ROJAS'),(3,'WILLIAMS','CHIRINOS'),(4,'ANA','PINTADO'),(5,'ANDRES','SOTO'),(6,'MISAEL','MARCANO'),(7,'JESUS','DE ABREU');
/*!40000 ALTER TABLE `alumnos` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `alumnos_asignaturas`
--

DROP TABLE IF EXISTS `alumnos_asignaturas`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `alumnos_asignaturas` (
  `alumno_id` int(11) NOT NULL,
  `asignatura_id` int(11) NOT NULL,
  `periodo` smallint(6) NOT NULL,
  PRIMARY KEY (`alumno_id`,`asignatura_id`,`periodo`),
  KEY `asignatura_id` (`asignatura_id`),
  CONSTRAINT `alumnos_asignaturas_ibfk_1` FOREIGN KEY (`alumno_id`) REFERENCES `alumnos` (`id`),
  CONSTRAINT `alumnos_asignaturas_ibfk_2` FOREIGN KEY (`asignatura_id`) REFERENCES `asignaturas` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `alumnos_asignaturas`
--

LOCK TABLES `alumnos_asignaturas` WRITE;
/*!40000 ALTER TABLE `alumnos_asignaturas` DISABLE KEYS */;
INSERT INTO `alumnos_asignaturas` VALUES (1,2,2026),(1,3,2026),(2,1,2026),(2,2,2026),(3,2,2026),(3,3,2026),(4,1,2026),(4,2,2026),(5,2,2026),(6,2,2026),(7,2,2026);
/*!40000 ALTER TABLE `alumnos_asignaturas` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `asignaturas`
--

DROP TABLE IF EXISTS `asignaturas`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `asignaturas` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `materia` text DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `asignaturas`
--

LOCK TABLES `asignaturas` WRITE;
/*!40000 ALTER TABLE `asignaturas` DISABLE KEYS */;
INSERT INTO `asignaturas` VALUES (1,'HTML5 NIVEL 1'),(2,'LOGICA DE PROGRAMACI?N'),(3,'MYSQL');
/*!40000 ALTER TABLE `asignaturas` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `contactos`
--

DROP TABLE IF EXISTS `contactos`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `contactos` (
  `cedula` varchar(10) DEFAULT NULL,
  `nombre` varchar(80) DEFAULT NULL,
  `apellido` varchar(80) DEFAULT NULL,
  `telfcel` varchar(20) DEFAULT NULL,
  `telfhab` varchar(20) DEFAULT NULL,
  `telftra` varchar(20) DEFAULT NULL,
  `email` varchar(80) DEFAULT NULL,
  `direccion` text DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `contactos`
--

LOCK TABLES `contactos` WRITE;
/*!40000 ALTER TABLE `contactos` DISABLE KEYS */;
INSERT INTO `contactos` VALUES ('V1234','ANA','VASQUEZ','4121234567','2129876543','2124567890','av@gmail.com','SANTA FE'),('V5678','YOLANDA','TORTOZA','4149234567','2127876543','2129567890','ytortoza@gmail.com','CATIA LA MAR'),('V9012','LIBIA','COLS','4145234567','2123876543','2126567890','lcols@gmail.com','GUARENAS'),('V5678','YOLANDA','TORTOZA','4149234567','2127876543','2129567890','ytortoza@gmail.com','CATIA LA MAR'),('V9012','LIBIA','COLS','4145234567','2123876543','2126567890','lcols@gmail.com','GUARENAS'),('V5678','YOLANDA','TORTOZA','4149234567','2127876543','2129567890','ytortoza@gmail.com','CATIA LA MAR'),('V9012','LIBIA','COLS','4145234567','2123876543','2126567890','lcols@gmail.com','GUARENAS');
/*!40000 ALTER TABLE `contactos` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `contactos1`
--

DROP TABLE IF EXISTS `contactos1`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `contactos1` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `cedula` varchar(10) DEFAULT NULL,
  `nombre` varchar(80) DEFAULT NULL,
  `apellido` varchar(80) DEFAULT NULL,
  `telfcel` varchar(20) DEFAULT NULL,
  `telfhab` varchar(20) DEFAULT NULL,
  `telftra` varchar(20) DEFAULT NULL,
  `email` varchar(80) DEFAULT NULL,
  `direccion` text DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `contactos1`
--

LOCK TABLES `contactos1` WRITE;
/*!40000 ALTER TABLE `contactos1` DISABLE KEYS */;
INSERT INTO `contactos1` VALUES (1,'V1234','ANA','VASQUEZ','4121234567','2129876543','2124567890','av@gmail.com','SANTA FE'),(2,'V5678','YOLANDA','TORTOZA','4149234567','2127876543','2129567890','ytortoza@gmail.com','CATIA LA MAR'),(3,'V9012','LIBIA','COLS','4145234567','2123876543','2126567890','lcols@gmail.com','GUARENAS');
/*!40000 ALTER TABLE `contactos1` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `contactos2`
--

DROP TABLE IF EXISTS `contactos2`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `contactos2` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `cedula` varchar(10) DEFAULT NULL,
  `nombre` varchar(80) DEFAULT NULL,
  `apellido` varchar(80) DEFAULT NULL,
  `telfcel` varchar(20) DEFAULT NULL,
  `telfhab` varchar(20) DEFAULT NULL,
  `telftra` varchar(20) DEFAULT NULL,
  `email` varchar(80) DEFAULT NULL,
  `direccion` text DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `cedula` (`cedula`),
  UNIQUE KEY `email` (`email`)
) ENGINE=InnoDB AUTO_INCREMENT=13 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `contactos2`
--

LOCK TABLES `contactos2` WRITE;
/*!40000 ALTER TABLE `contactos2` DISABLE KEYS */;
INSERT INTO `contactos2` VALUES (1,'V1234','ANA','VASQUEZ','4121234567','2129876543','2124567890','av@gmail.com','SANTA FE'),(2,'V5678','YOLANDA','TORTOZA','4149234567','2127876543','2129567890','ytortoza@gmail.com','CATIA LA MAR'),(3,'V9012','LIBIA','COLS','4145234567','2123876543','2126567890','lcols@gmail.com','GUARENAS'),(9,'V0007','JAMES','BOND','4147777777','2121234567','2129876543','jbond@gmail.com','CHACAITO');
/*!40000 ALTER TABLE `contactos2` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `productos`
--

DROP TABLE IF EXISTS `productos`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `productos` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `proveedor_id` int(11) DEFAULT NULL,
  `nombre` varchar(80) DEFAULT NULL,
  `precio` decimal(13,2) DEFAULT NULL,
  `existencia` tinyint(3) unsigned DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `proveedor_id` (`proveedor_id`),
  CONSTRAINT `productos_ibfk_1` FOREIGN KEY (`proveedor_id`) REFERENCES `proveedores` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=17 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `productos`
--

LOCK TABLES `productos` WRITE;
/*!40000 ALTER TABLE `productos` DISABLE KEYS */;
INSERT INTO `productos` VALUES (1,1,'NEVERA',500.00,12),(2,1,'LAVADORA 10KG',750.00,6),(3,1,'SECADORA',520.00,3),(4,1,'COCINA A GAS',330.00,8),(5,1,'COCINA ELECTRICA',530.00,4),(6,2,'NEVERA',515.00,8),(7,2,'LAVADORA 20KG',900.00,4),(8,2,'HORNO A GAS',450.00,12),(9,2,'MICROONDAS',290.00,24),(10,2,'SECADORA',870.00,6),(11,3,'COCINA A GAS',180.00,12),(12,3,'NEVERA',340.00,24),(13,3,'LAVADORA',390.00,16),(14,3,'COCINA ELECTRICA',340.00,6),(15,3,'AIRE ACONDICIONADO',400.00,3);
/*!40000 ALTER TABLE `productos` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `productos1`
--

DROP TABLE IF EXISTS `productos1`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `productos1` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `proveedor_id` int(11) DEFAULT NULL,
  `nombre` varchar(80) DEFAULT NULL,
  `precio` decimal(13,2) DEFAULT NULL,
  `existencia` tinyint(3) unsigned DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=21 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `productos1`
--

LOCK TABLES `productos1` WRITE;
/*!40000 ALTER TABLE `productos1` DISABLE KEYS */;
INSERT INTO `productos1` VALUES (1,1,'NEVERA',500.00,12),(2,1,'LAVADORA 10KG',750.00,6),(3,1,'SECADORA',520.00,3),(4,1,'COCINA A GAS',330.00,8),(5,1,'COCINA ELECTRICA',530.00,4),(6,2,'NEVERA',515.00,8),(7,2,'LAVADORA 20KG',900.00,4),(8,2,'HORNO A GAS',450.00,12),(9,2,'MICROONDAS',290.00,24),(10,2,'SECADORA',870.00,6),(11,3,'COCINA A GAS',180.00,12),(12,3,'NEVERA',340.00,24),(13,3,'LAVADORA',390.00,16),(14,3,'COCINA ELECTRICA',340.00,6),(15,3,'AIRE ACONDICIONADO',400.00,3),(16,11,'COCINA A GAS',180.00,12),(17,11,'NEVERA',340.00,24),(18,22,'LAVADORA',390.00,16),(19,33,'COCINA ELECTRICA',340.00,6),(20,33,'AIRE ACONDICIONADO',400.00,3);
/*!40000 ALTER TABLE `productos1` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `proveedores`
--

DROP TABLE IF EXISTS `proveedores`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `proveedores` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `nombre` varchar(80) DEFAULT NULL,
  `direccion` text DEFAULT NULL,
  `telefono` varchar(20) DEFAULT NULL,
  `email` varchar(80) DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `email` (`email`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `proveedores`
--

LOCK TABLES `proveedores` WRITE;
/*!40000 ALTER TABLE `proveedores` DISABLE KEYS */;
INSERT INTO `proveedores` VALUES (1,'GENERAL ELECTRIC','AV. LECUNA','+582121234567','info@generalelectric.com'),(2,'WHIRPOOL','AV. VICTORIA','+582129876543','info@whirpool.com'),(3,'CONDESA','AV. ANDRES BELLO','+582127654321','info@condesa.com'),(4,'MABE','AV. CAZANOVA','+582125554433','info@mabe.com'),(5,'HYUNDAI','AV. SOLANO','+582127776655','info@hyundai.com');
/*!40000 ALTER TABLE `proveedores` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `proveedores1`
--

DROP TABLE IF EXISTS `proveedores1`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `proveedores1` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `nombre` varchar(80) DEFAULT NULL,
  `direccion` text DEFAULT NULL,
  `telefono` varchar(20) DEFAULT NULL,
  `email` varchar(80) DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `email` (`email`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `proveedores1`
--

LOCK TABLES `proveedores1` WRITE;
/*!40000 ALTER TABLE `proveedores1` DISABLE KEYS */;
INSERT INTO `proveedores1` VALUES (1,'GENERAL ELECTRIC','AV. LECUNA','+582121234567','info@generalelectric.com'),(2,'WHIRPOOL','AV. VICTORIA','+582129876543','info@whirpool.com'),(3,'CONDESA','AV. ANDRES BELLO','+582127654321','info@condesa.com'),(4,'MABE','AV. CAZANOVA','+582125554433','info@mabe.com'),(5,'HYUNDAI','AV. SOLANO','+582127776655','info@hyundai.com');
/*!40000 ALTER TABLE `proveedores1` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Temporary table structure for view `view_prov_prod_full_join`
--

DROP TABLE IF EXISTS `view_prov_prod_full_join`;
/*!50001 DROP VIEW IF EXISTS `view_prov_prod_full_join`*/;
SET @saved_cs_client     = @@character_set_client;
SET character_set_client = utf8;
/*!50001 CREATE VIEW `view_prov_prod_full_join` AS SELECT
 1 AS `PROVEEDOR`,
  1 AS `email`,
  1 AS `direccion`,
  1 AS `PRODUCTO`,
  1 AS `precio`,
  1 AS `existencia` */;
SET character_set_client = @saved_cs_client;

--
-- Temporary table structure for view `view_prov_prod_inner_join`
--

DROP TABLE IF EXISTS `view_prov_prod_inner_join`;
/*!50001 DROP VIEW IF EXISTS `view_prov_prod_inner_join`*/;
SET @saved_cs_client     = @@character_set_client;
SET character_set_client = utf8;
/*!50001 CREATE VIEW `view_prov_prod_inner_join` AS SELECT
 1 AS `PROVEEDOR`,
  1 AS `email`,
  1 AS `direccion`,
  1 AS `PRODUCTO`,
  1 AS `precio`,
  1 AS `existencia` */;
SET character_set_client = @saved_cs_client;

--
-- Temporary table structure for view `view_prov_prod_left_join`
--

DROP TABLE IF EXISTS `view_prov_prod_left_join`;
/*!50001 DROP VIEW IF EXISTS `view_prov_prod_left_join`*/;
SET @saved_cs_client     = @@character_set_client;
SET character_set_client = utf8;
/*!50001 CREATE VIEW `view_prov_prod_left_join` AS SELECT
 1 AS `PROVEEDOR`,
  1 AS `email`,
  1 AS `direccion`,
  1 AS `PRODUCTO`,
  1 AS `precio`,
  1 AS `existencia` */;
SET character_set_client = @saved_cs_client;

--
-- Temporary table structure for view `view_prov_prod_right_join`
--

DROP TABLE IF EXISTS `view_prov_prod_right_join`;
/*!50001 DROP VIEW IF EXISTS `view_prov_prod_right_join`*/;
SET @saved_cs_client     = @@character_set_client;
SET character_set_client = utf8;
/*!50001 CREATE VIEW `view_prov_prod_right_join` AS SELECT
 1 AS `PROVEEDOR`,
  1 AS `email`,
  1 AS `direccion`,
  1 AS `PRODUCTO`,
  1 AS `precio`,
  1 AS `existencia` */;
SET character_set_client = @saved_cs_client;

--
-- Temporary table structure for view `view_proveedores_productos_1`
--

DROP TABLE IF EXISTS `view_proveedores_productos_1`;
/*!50001 DROP VIEW IF EXISTS `view_proveedores_productos_1`*/;
SET @saved_cs_client     = @@character_set_client;
SET character_set_client = utf8;
/*!50001 CREATE VIEW `view_proveedores_productos_1` AS SELECT
 1 AS `proveedor`,
  1 AS `correo_electronico`,
  1 AS `direccion`,
  1 AS `producto`,
  1 AS `precio_con_iva`,
  1 AS `cant_existencia` */;
SET character_set_client = @saved_cs_client;

--
-- Temporary table structure for view `vista_prov_prod_ordenada`
--

DROP TABLE IF EXISTS `vista_prov_prod_ordenada`;
/*!50001 DROP VIEW IF EXISTS `vista_prov_prod_ordenada`*/;
SET @saved_cs_client     = @@character_set_client;
SET character_set_client = utf8;
/*!50001 CREATE VIEW `vista_prov_prod_ordenada` AS SELECT
 1 AS `PROVEEDOR`,
  1 AS `email`,
  1 AS `direccion`,
  1 AS `PRODUCTO`,
  1 AS `precio`,
  1 AS `existencia` */;
SET character_set_client = @saved_cs_client;

--
-- Temporary table structure for view `vista_proveedores_productos`
--

DROP TABLE IF EXISTS `vista_proveedores_productos`;
/*!50001 DROP VIEW IF EXISTS `vista_proveedores_productos`*/;
SET @saved_cs_client     = @@character_set_client;
SET character_set_client = utf8;
/*!50001 CREATE VIEW `vista_proveedores_productos` AS SELECT
 1 AS `proveedor`,
  1 AS `email`,
  1 AS `producto`,
  1 AS `precio`,
  1 AS `existencia` */;
SET character_set_client = @saved_cs_client;

--
-- Temporary table structure for view `vista_resumen`
--

DROP TABLE IF EXISTS `vista_resumen`;
/*!50001 DROP VIEW IF EXISTS `vista_resumen`*/;
SET @saved_cs_client     = @@character_set_client;
SET character_set_client = utf8;
/*!50001 CREATE VIEW `vista_resumen` AS SELECT
 1 AS `proveedor`,
  1 AS `precio_minimo`,
  1 AS `precio_maximo`,
  1 AS `precio_promedio`,
  1 AS `total_existencia` */;
SET character_set_client = @saved_cs_client;

--
-- Final view structure for view `view_prov_prod_full_join`
--

/*!50001 DROP VIEW IF EXISTS `view_prov_prod_full_join`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_general_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `view_prov_prod_full_join` AS select `a`.`nombre` AS `PROVEEDOR`,`a`.`email` AS `email`,`a`.`direccion` AS `direccion`,`b`.`nombre` AS `PRODUCTO`,`b`.`precio` AS `precio`,`b`.`existencia` AS `existencia` from (`proveedores1` `a` left join `productos1` `b` on(`a`.`id` = `b`.`proveedor_id`)) union select `a`.`nombre` AS `PROVEEDOR`,`a`.`email` AS `email`,`a`.`direccion` AS `direccion`,`b`.`nombre` AS `PRODUCTO`,`b`.`precio` AS `precio`,`b`.`existencia` AS `existencia` from (`productos1` `b` left join `proveedores1` `a` on(`a`.`id` = `b`.`proveedor_id`)) */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `view_prov_prod_inner_join`
--

/*!50001 DROP VIEW IF EXISTS `view_prov_prod_inner_join`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_general_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `view_prov_prod_inner_join` AS select `a`.`nombre` AS `PROVEEDOR`,`a`.`email` AS `email`,`a`.`direccion` AS `direccion`,`b`.`nombre` AS `PRODUCTO`,`b`.`precio` AS `precio`,`b`.`existencia` AS `existencia` from (`proveedores` `a` join `productos` `b` on(`a`.`id` = `b`.`proveedor_id`)) */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `view_prov_prod_left_join`
--

/*!50001 DROP VIEW IF EXISTS `view_prov_prod_left_join`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_general_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `view_prov_prod_left_join` AS select `a`.`nombre` AS `PROVEEDOR`,`a`.`email` AS `email`,`a`.`direccion` AS `direccion`,`b`.`nombre` AS `PRODUCTO`,`b`.`precio` AS `precio`,`b`.`existencia` AS `existencia` from (`proveedores` `a` left join `productos` `b` on(`a`.`id` = `b`.`proveedor_id`)) */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `view_prov_prod_right_join`
--

/*!50001 DROP VIEW IF EXISTS `view_prov_prod_right_join`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_general_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `view_prov_prod_right_join` AS select `a`.`nombre` AS `PROVEEDOR`,`a`.`email` AS `email`,`a`.`direccion` AS `direccion`,`b`.`nombre` AS `PRODUCTO`,`b`.`precio` AS `precio`,`b`.`existencia` AS `existencia` from (`productos1` `b` left join `proveedores1` `a` on(`a`.`id` = `b`.`proveedor_id`)) */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `view_proveedores_productos_1`
--

/*!50001 DROP VIEW IF EXISTS `view_proveedores_productos_1`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_general_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `view_proveedores_productos_1` AS select `a`.`nombre` AS `proveedor`,`a`.`email` AS `correo_electronico`,`a`.`direccion` AS `direccion`,`b`.`nombre` AS `producto`,`b`.`precio` AS `precio_con_iva`,`b`.`existencia` AS `cant_existencia` from (`proveedores` `a` join `productos` `b`) where `b`.`proveedor_id` = `a`.`id` */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `vista_prov_prod_ordenada`
--

/*!50001 DROP VIEW IF EXISTS `vista_prov_prod_ordenada`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_general_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `vista_prov_prod_ordenada` AS select `view_prov_prod_inner_join`.`PROVEEDOR` AS `PROVEEDOR`,`view_prov_prod_inner_join`.`email` AS `email`,`view_prov_prod_inner_join`.`direccion` AS `direccion`,`view_prov_prod_inner_join`.`PRODUCTO` AS `PRODUCTO`,`view_prov_prod_inner_join`.`precio` AS `precio`,`view_prov_prod_inner_join`.`existencia` AS `existencia` from `view_prov_prod_inner_join` order by `view_prov_prod_inner_join`.`PROVEEDOR`,`view_prov_prod_inner_join`.`existencia` desc */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `vista_proveedores_productos`
--

/*!50001 DROP VIEW IF EXISTS `vista_proveedores_productos`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_general_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `vista_proveedores_productos` AS select `a`.`nombre` AS `proveedor`,`a`.`email` AS `email`,`b`.`nombre` AS `producto`,`b`.`precio` AS `precio`,`b`.`existencia` AS `existencia` from (`proveedores` `a` join `productos` `b`) where `b`.`proveedor_id` = `a`.`id` */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `vista_resumen`
--

/*!50001 DROP VIEW IF EXISTS `vista_resumen`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_general_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `vista_resumen` AS select `view_prov_prod_inner_join`.`PROVEEDOR` AS `proveedor`,min(`view_prov_prod_inner_join`.`precio`) AS `precio_minimo`,max(`view_prov_prod_inner_join`.`precio`) AS `precio_maximo`,round(avg(`view_prov_prod_inner_join`.`precio`),2) AS `precio_promedio`,sum(`view_prov_prod_inner_join`.`existencia`) AS `total_existencia` from `view_prov_prod_inner_join` group by `view_prov_prod_inner_join`.`PROVEEDOR` */;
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

-- Dump completed on 2026-12-12 12:58:48
