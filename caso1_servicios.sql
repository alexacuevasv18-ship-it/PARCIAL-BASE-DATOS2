/*M!999999\- enable the sandbox mode */ 
-- MariaDB dump 10.19-12.2.2-MariaDB, for Win64 (AMD64)
--
-- Host: localhost    Database: caso1_servicios
-- ------------------------------------------------------
-- Server version	12.2.2-MariaDB

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*M!100616 SET @OLD_NOTE_VERBOSITY=@@NOTE_VERBOSITY, NOTE_VERBOSITY=0 */;

--
-- Table structure for table `auditoria_accesos`
--

DROP TABLE IF EXISTS `auditoria_accesos`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `auditoria_accesos` (
  `id_auditoria` int(11) NOT NULL AUTO_INCREMENT,
  `id_usuario` int(11) NOT NULL,
  `fecha` datetime DEFAULT current_timestamp(),
  `ip` varchar(45) NOT NULL,
  `accion` varchar(60) NOT NULL,
  `resultado` enum('OK','FAIL') NOT NULL,
  `sospechoso` tinyint(1) DEFAULT 0,
  PRIMARY KEY (`id_auditoria`),
  KEY `id_usuario` (`id_usuario`),
  CONSTRAINT `fk_auditoria_accesos_usuario` FOREIGN KEY (`id_usuario`) REFERENCES `usuarios` (`id_usuario`)
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `auditoria_accesos`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `auditoria_accesos` WRITE;
/*!40000 ALTER TABLE `auditoria_accesos` DISABLE KEYS */;
INSERT INTO `auditoria_accesos` VALUES
(1,1,'2026-02-28 15:55:04','192.168.1.1','LOGIN','OK',0),
(2,2,'2026-02-28 15:55:04','192.168.1.2','LOGIN','OK',0),
(3,3,'2026-02-28 15:55:04','192.168.1.3','LOGIN','FAIL',1),
(4,4,'2026-02-28 15:55:04','192.168.1.4','CAMBIO_PASSWORD','OK',0),
(5,5,'2026-02-28 15:55:04','192.168.1.5','LOGIN','OK',0),
(6,6,'2026-02-28 15:55:04','192.168.1.6','LOGIN','FAIL',1),
(7,7,'2026-02-28 15:55:04','192.168.1.7','LOGIN','OK',0),
(8,8,'2026-02-28 15:55:04','192.168.1.8','LOGOUT','OK',0),
(9,9,'2026-02-28 15:55:04','192.168.1.9','LOGIN','OK',0),
(10,10,'2026-02-28 15:55:04','192.168.1.10','LOGIN','OK',0);
/*!40000 ALTER TABLE `auditoria_accesos` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `autenticacion`
--

DROP TABLE IF EXISTS `autenticacion`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `autenticacion` (
  `id_auth` int(11) NOT NULL AUTO_INCREMENT,
  `id_usuario` int(11) NOT NULL,
  `password_hash` varchar(255) NOT NULL,
  `token` varchar(255) DEFAULT NULL,
  `metodo` enum('PASSWORD','OTP','SSO') NOT NULL,
  `bloqueado` tinyint(1) DEFAULT 0,
  PRIMARY KEY (`id_auth`),
  UNIQUE KEY `id_usuario` (`id_usuario`),
  CONSTRAINT `fk_autenticacion_usuario` FOREIGN KEY (`id_usuario`) REFERENCES `usuarios` (`id_usuario`)
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `autenticacion`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `autenticacion` WRITE;
/*!40000 ALTER TABLE `autenticacion` DISABLE KEYS */;
INSERT INTO `autenticacion` VALUES
(1,1,'hash1','tok1','PASSWORD',0),
(2,2,'hash2','tok2','OTP',0),
(3,3,'hash3','tok3','PASSWORD',0),
(4,4,'hash4','tok4','SSO',0),
(5,5,'hash5','tok5','PASSWORD',0),
(6,6,'hash6','tok6','OTP',0),
(7,7,'hash7','tok7','SSO',0),
(8,8,'hash8','tok8','PASSWORD',0),
(9,9,'hash9','tok9','OTP',0),
(10,10,'hash10','tok10','PASSWORD',0);
/*!40000 ALTER TABLE `autenticacion` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `pagos`
--

DROP TABLE IF EXISTS `pagos`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `pagos` (
  `id_pago` int(11) NOT NULL AUTO_INCREMENT,
  `id_suscripcion` int(11) NOT NULL,
  `monto` decimal(10,2) NOT NULL,
  `fecha` datetime DEFAULT current_timestamp(),
  `metodo` enum('TARJETA','YAPPY','TRANSFERENCIA') NOT NULL,
  `aprobado` tinyint(1) DEFAULT 1,
  PRIMARY KEY (`id_pago`),
  KEY `id_suscripcion` (`id_suscripcion`),
  CONSTRAINT `fk_pagos_suscripcion` FOREIGN KEY (`id_suscripcion`) REFERENCES `suscripciones` (`id_suscripcion`)
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `pagos`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `pagos` WRITE;
/*!40000 ALTER TABLE `pagos` DISABLE KEYS */;
INSERT INTO `pagos` VALUES
(1,1,9.99,'2026-02-28 15:53:50','TARJETA',1),
(2,2,14.99,'2026-02-28 15:53:50','YAPPY',1),
(3,3,9.99,'2026-02-28 15:53:50','TARJETA',1),
(4,4,29.99,'2026-02-28 15:53:50','TRANSFERENCIA',1),
(5,5,14.99,'2026-02-28 15:53:50','TARJETA',1),
(6,6,9.99,'2026-02-28 15:53:50','YAPPY',1),
(7,7,29.99,'2026-02-28 15:53:50','TRANSFERENCIA',1),
(8,8,14.99,'2026-02-28 15:53:50','TARJETA',1),
(9,9,9.99,'2026-02-28 15:53:50','YAPPY',1),
(10,10,14.99,'2026-02-28 15:53:50','TARJETA',1);
/*!40000 ALTER TABLE `pagos` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `servicios`
--

DROP TABLE IF EXISTS `servicios`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `servicios` (
  `id_servicio` int(11) NOT NULL AUTO_INCREMENT,
  `nombre` varchar(120) NOT NULL,
  `descripcion` varchar(255) DEFAULT NULL,
  `categoria` enum('STREAMING','NUBE','SEGURIDAD','OTROS') NOT NULL,
  `disponible` tinyint(1) DEFAULT 1,
  PRIMARY KEY (`id_servicio`),
  UNIQUE KEY `nombre` (`nombre`)
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `servicios`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `servicios` WRITE;
/*!40000 ALTER TABLE `servicios` DISABLE KEYS */;
INSERT INTO `servicios` VALUES
(1,'Netflix','Streaming de peliculas','STREAMING',1),
(2,'Spotify','Musica en linea','STREAMING',1),
(3,'Google Drive','Almacenamiento en nube','NUBE',1),
(4,'Dropbox','Almacenamiento seguro','NUBE',1),
(5,'Antivirus Pro','Proteccion avanzada','SEGURIDAD',1),
(6,'VPN Secure','Navegacion privada','SEGURIDAD',1),
(7,'HBO Max','Series y peliculas','STREAMING',1),
(8,'iCloud','Respaldo de datos','NUBE',1),
(9,'Firewall Plus','Proteccion red','SEGURIDAD',1),
(10,'Servicio X','Otro servicio','OTROS',1);
/*!40000 ALTER TABLE `servicios` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `suscripciones`
--

DROP TABLE IF EXISTS `suscripciones`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `suscripciones` (
  `id_suscripcion` int(11) NOT NULL AUTO_INCREMENT,
  `id_usuario` int(11) NOT NULL,
  `id_servicio` int(11) NOT NULL,
  `fecha_inicio` date NOT NULL,
  `fecha_fin` date DEFAULT NULL,
  `plan` enum('BASICO','PRO','EMPRESARIAL') NOT NULL,
  `auto_renovacion` tinyint(1) DEFAULT 1,
  PRIMARY KEY (`id_suscripcion`),
  UNIQUE KEY `id_usuario` (`id_usuario`,`id_servicio`),
  KEY `id_servicio` (`id_servicio`),
  CONSTRAINT `fk_suscripciones_usuario` FOREIGN KEY (`id_usuario`) REFERENCES `usuarios` (`id_usuario`),
  CONSTRAINT `fk_suscripciones_servicio` FOREIGN KEY (`id_servicio`) REFERENCES `servicios` (`id_servicio`)
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `suscripciones`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `suscripciones` WRITE;
/*!40000 ALTER TABLE `suscripciones` DISABLE KEYS */;
INSERT INTO `suscripciones` VALUES
(1,1,1,'2025-01-01',NULL,'BASICO',1),
(2,2,2,'2025-01-02',NULL,'PRO',1),
(3,3,3,'2025-01-03',NULL,'BASICO',1),
(4,4,4,'2025-01-04',NULL,'EMPRESARIAL',1),
(5,5,5,'2025-01-05',NULL,'PRO',1),
(6,6,6,'2025-01-06',NULL,'BASICO',1),
(7,7,7,'2025-01-07',NULL,'EMPRESARIAL',1),
(8,8,8,'2025-01-08',NULL,'PRO',1),
(9,9,9,'2025-01-09',NULL,'BASICO',1),
(10,10,10,'2025-01-10',NULL,'PRO',1);
/*!40000 ALTER TABLE `suscripciones` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `usuarios`
--

DROP TABLE IF EXISTS `usuarios`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `usuarios` (
  `id_usuario` int(11) NOT NULL AUTO_INCREMENT,
  `nombre` varchar(80) NOT NULL,
  `email` varchar(120) NOT NULL,
  `telefono` varchar(20) DEFAULT NULL,
  `rol` enum('CLIENTE','ADMIN','SOPORTE') NOT NULL,
  `activo` tinyint(1) DEFAULT 1,
  PRIMARY KEY (`id_usuario`),
  UNIQUE KEY `email` (`email`)
) ENGINE=InnoDB AUTO_INCREMENT=13 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `usuarios`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `usuarios` WRITE;
/*!40000 ALTER TABLE `usuarios` DISABLE KEYS */;
INSERT INTO `usuarios` VALUES
(1,'Ana Perez','ana@mail.com','6000-0001','CLIENTE',1),
(2,'Luis Gomez','luis@mail.com','6000-0002','CLIENTE',1),
(3,'Maria Ruiz','maria@mail.com','6000-0003','CLIENTE',1),
(4,'Pedro Diaz','pedro@mail.com','6000-0004','CLIENTE',1),
(5,'Carla Soto','carla@mail.com','6000-0005','CLIENTE',1),
(6,'Eynar Lopez','eynar@mail.com','6000-0006','SOPORTE',1),
(7,'Alexa Cuevas','alexa@mail.com','6000-0007','ADMIN',1),
(8,'Jose Vega','jose@mail.com','6000-0008','CLIENTE',1),
(9,'Daniela Mora','dani@mail.com','6000-0009','CLIENTE',1),
(10,'Sofia Leon','sofia@mail.com','6000-0010','CLIENTE',1),
(11,'Usuario Prueba','test@mail.com','6111-1111','CLIENTE',0);
/*!40000 ALTER TABLE `usuarios` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Temporary table structure for view `vw_auditoria`
--

DROP TABLE IF EXISTS `vw_auditoria`;
/*!50001 DROP VIEW IF EXISTS `vw_auditoria`*/;
SET @saved_cs_client     = @@character_set_client;
SET character_set_client = utf8mb4;
/*!50001 CREATE VIEW `vw_auditoria` AS SELECT
 1 AS `nombre`,
  1 AS `fecha`,
  1 AS `accion`,
  1 AS `resultado` */;
SET character_set_client = @saved_cs_client;

--
-- Temporary table structure for view `vw_negocio`
--

DROP TABLE IF EXISTS `vw_negocio`;
/*!50001 DROP VIEW IF EXISTS `vw_negocio`*/;
SET @saved_cs_client     = @@character_set_client;
SET character_set_client = utf8mb4;
/*!50001 CREATE VIEW `vw_negocio` AS SELECT
 1 AS `usuario`,
  1 AS `servicio`,
  1 AS `monto` */;
SET character_set_client = @saved_cs_client;

--
-- Temporary table structure for view `vw_seguridad`
--

DROP TABLE IF EXISTS `vw_seguridad`;
/*!50001 DROP VIEW IF EXISTS `vw_seguridad`*/;
SET @saved_cs_client     = @@character_set_client;
SET character_set_client = utf8mb4;
/*!50001 CREATE VIEW `vw_seguridad` AS SELECT
 1 AS `id_usuario`,
  1 AS `nombre`,
  1 AS `email`,
  1 AS `metodo`,
  1 AS `bloqueado` */;
SET character_set_client = @saved_cs_client;

--
-- Final view structure for view `vw_auditoria`
--

/*!50001 DROP VIEW IF EXISTS `vw_auditoria`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_general_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `vw_auditoria` AS select `u`.`nombre` AS `nombre`,`au`.`fecha` AS `fecha`,`au`.`accion` AS `accion`,`au`.`resultado` AS `resultado` from (`auditoria_accesos` `au` join `usuarios` `u` on(`u`.`id_usuario` = `au`.`id_usuario`)) */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `vw_negocio`
--

/*!50001 DROP VIEW IF EXISTS `vw_negocio`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_general_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `vw_negocio` AS select `u`.`nombre` AS `usuario`,`s`.`nombre` AS `servicio`,`p`.`monto` AS `monto` from (((`usuarios` `u` join `suscripciones` `su` on(`su`.`id_usuario` = `u`.`id_usuario`)) join `servicios` `s` on(`s`.`id_servicio` = `su`.`id_servicio`)) left join `pagos` `p` on(`p`.`id_suscripcion` = `su`.`id_suscripcion`)) */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `vw_seguridad`
--

/*!50001 DROP VIEW IF EXISTS `vw_seguridad`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_general_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `vw_seguridad` AS select `u`.`id_usuario` AS `id_usuario`,`u`.`nombre` AS `nombre`,`u`.`email` AS `email`,`a`.`metodo` AS `metodo`,`a`.`bloqueado` AS `bloqueado` from (`usuarios` `u` join `autenticacion` `a` on(`a`.`id_usuario` = `u`.`id_usuario`)) */;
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
/*M!100616 SET NOTE_VERBOSITY=@OLD_NOTE_VERBOSITY */;

-- Dump completed on 2026-02-28 16:29:43