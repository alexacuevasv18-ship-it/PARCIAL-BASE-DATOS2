/*M!999999\- enable the sandbox mode */ 
-- MariaDB dump 10.19-12.2.2-MariaDB, for Win64 (AMD64)
--
-- Host: localhost    Database: caso2_pos
-- ------------------------------------------------------
-- Server version	12.2.2-MariaDB

CREATE DATABASE IF NOT EXISTS `caso2_pos`;
USE `caso2_pos`;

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
-- Table structure for table `clientes`
--

DROP TABLE IF EXISTS `clientes`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `clientes` (
  `id_cliente` int(11) NOT NULL AUTO_INCREMENT,
  `nombre` varchar(80) NOT NULL,
  `cedula` varchar(20) NOT NULL,
  `telefono` varchar(20) DEFAULT NULL,
  `email` varchar(120) DEFAULT NULL,
  `direccion` varchar(200) DEFAULT NULL,
  `tipo_cliente` enum('NATURAL','EMPRESA') NOT NULL,
  `activo` tinyint(1) NOT NULL DEFAULT 1,
  PRIMARY KEY (`id_cliente`),
  UNIQUE KEY `cedula` (`cedula`),
  UNIQUE KEY `email` (`email`)
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `clientes`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `clientes` WRITE;
/*!40000 ALTER TABLE `clientes` DISABLE KEYS */;
INSERT INTO `clientes` VALUES
(1,'Ana Perez','8-111-1001','6000-0001','ana@mail.com','Bella Vista','NATURAL',1),
(2,'Luis Gomez','8-111-1002','6000-0002','luis@mail.com','El Cangrejo','NATURAL',1),
(3,'Maria Ruiz','8-111-1003','6000-0003','maria@mail.com','San Francisco','NATURAL',1),
(4,'Pedro Diaz','8-111-1004','6000-0004','pedro@mail.com','Obarrio','NATURAL',1),
(5,'Carla Soto','8-111-1005','6000-0005','carla@mail.com','Clayton','NATURAL',1),
(6,'Empresa Uno','RUC-9001','6200-1001','empresa1@mail.com','Costa del Este','EMPRESA',1),
(7,'Empresa Dos','RUC-9002','6200-1002','empresa2@mail.com','Paitilla','EMPRESA',1),
(8,'Jose Vega','8-111-1006','6000-0006','jose@mail.com','Via España','NATURAL',1),
(9,'Daniela Mora','8-111-1007','6000-0007','dani@mail.com','Bethania','NATURAL',1),
(10,'Sofia Leon','8-111-1008','6000-0008','sofia@mail.com','Chorrera','NATURAL',1);
/*!40000 ALTER TABLE `clientes` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `detalle_orden`
--

DROP TABLE IF EXISTS `detalle_orden`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `detalle_orden` (
  `id_detalle` int(11) NOT NULL AUTO_INCREMENT,
  `id_orden` int(11) NOT NULL,
  `id_producto` int(11) NOT NULL,
  `cantidad` int(11) NOT NULL,
  `precio_unitario` decimal(10,2) NOT NULL,
  `tipo_descuento` enum('NINGUNO','PORCENTAJE','FIJO') DEFAULT 'NINGUNO',
  `aplica_impuesto` tinyint(1) DEFAULT 1,
  PRIMARY KEY (`id_detalle`),
  KEY `id_orden` (`id_orden`),
  KEY `id_producto` (`id_producto`),
  CONSTRAINT `fk_detalle_orden_ordenes` FOREIGN KEY (`id_orden`) REFERENCES `ordenes` (`id_orden`),
  CONSTRAINT `fk_detalle_orden_productos` FOREIGN KEY (`id_producto`) REFERENCES `productos` (`id_producto`)
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `detalle_orden`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `detalle_orden` WRITE;
/*!40000 ALTER TABLE `detalle_orden` DISABLE KEYS */;
INSERT INTO `detalle_orden` VALUES
(1,1,1,2,1.50,'NINGUNO',1),
(2,2,2,1,1.20,'NINGUNO',1),
(3,3,3,1,2.10,'PORCENTAJE',1),
(4,4,4,3,0.99,'NINGUNO',1),
(5,5,5,5,0.70,'FIJO',1),
(6,6,6,2,1.10,'NINGUNO',1),
(7,7,7,1,1.40,'NINGUNO',1),
(8,8,8,1,3.50,'NINGUNO',1),
(9,9,9,2,1.80,'PORCENTAJE',1),
(10,10,10,1,2.90,'NINGUNO',1);
/*!40000 ALTER TABLE `detalle_orden` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `empleados`
--

DROP TABLE IF EXISTS `empleados`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `empleados` (
  `id_empleado` int(11) NOT NULL AUTO_INCREMENT,
  `nombre` varchar(80) NOT NULL,
  `cedula` varchar(20) NOT NULL,
  `cargo` varchar(60) NOT NULL,
  `turno` enum('MANANA','TARDE','NOCHE') NOT NULL,
  `activo` tinyint(1) NOT NULL DEFAULT 1,
  PRIMARY KEY (`id_empleado`),
  UNIQUE KEY `cedula` (`cedula`)
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `empleados`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `empleados` WRITE;
/*!40000 ALTER TABLE `empleados` DISABLE KEYS */;
INSERT INTO `empleados` VALUES
(1,'Eynar Lopez','8-222-2001','Cajero','MANANA',1),
(2,'Alexa Cuevas','8-222-2002','Supervisor','TARDE',1),
(3,'Mario Gil','8-222-2003','Cajero','NOCHE',1),
(4,'Laura Pino','8-222-2004','Inventario','MANANA',1),
(5,'Carlos Chen','8-222-2005','Cajero','TARDE',1),
(6,'Rosa Cruz','8-222-2006','Inventario','NOCHE',1),
(7,'Juan Park','8-222-2007','Supervisor','MANANA',1),
(8,'Nora Rios','8-222-2008','Cajero','TARDE',1),
(9,'Kevin Solis','8-222-2009','Cajero','NOCHE',1),
(10,'Paula Diaz','8-222-2010','Inventario','MANANA',1);
/*!40000 ALTER TABLE `empleados` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `ordenes`
--

DROP TABLE IF EXISTS `ordenes`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `ordenes` (
  `id_orden` int(11) NOT NULL AUTO_INCREMENT,
  `id_cliente` int(11) NOT NULL,
  `id_empleado` int(11) NOT NULL,
  `fecha` datetime DEFAULT current_timestamp(),
  `tipo_orden` enum('TIENDA','ONLINE') NOT NULL,
  `anulada` tinyint(1) DEFAULT 0,
  PRIMARY KEY (`id_orden`),
  KEY `id_cliente` (`id_cliente`),
  KEY `id_empleado` (`id_empleado`),
  CONSTRAINT `fk_ordenes_clientes` FOREIGN KEY (`id_cliente`) REFERENCES `clientes` (`id_cliente`),
  CONSTRAINT `fk_ordenes_empleados` FOREIGN KEY (`id_empleado`) REFERENCES `empleados` (`id_empleado`)
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `ordenes`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `ordenes` WRITE;
/*!40000 ALTER TABLE `ordenes` DISABLE KEYS */;
INSERT INTO `ordenes` VALUES
(1,1,1,'2026-02-28 15:42:04','TIENDA',0),
(2,2,2,'2026-02-28 15:42:04','ONLINE',0),
(3,3,3,'2026-02-28 15:42:04','TIENDA',0),
(4,4,4,'2026-02-28 15:42:04','TIENDA',0),
(5,5,5,'2026-02-28 15:42:04','ONLINE',0),
(6,6,6,'2026-02-28 15:42:04','TIENDA',0),
(7,7,7,'2026-02-28 15:42:04','ONLINE',0),
(8,8,8,'2026-02-28 15:42:04','TIENDA',0),
(9,9,9,'2026-02-28 15:42:04','ONLINE',0),
(10,10,10,'2026-02-28 15:42:04','TIENDA',0);
/*!40000 ALTER TABLE `ordenes` ENABLE KEYS */;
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
  `id_orden` int(11) NOT NULL,
  `monto` decimal(10,2) NOT NULL,
  `fecha` datetime DEFAULT current_timestamp(),
  `metodo` enum('EFECTIVO','TARJETA','YAPPY','TRANSFERENCIA') NOT NULL,
  `confirmado` tinyint(1) DEFAULT 1,
  PRIMARY KEY (`id_pago`),
  KEY `id_orden` (`id_orden`),
  CONSTRAINT `fk_pagos_ordenes` FOREIGN KEY (`id_orden`) REFERENCES `ordenes` (`id_orden`)
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `pagos`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `pagos` WRITE;
/*!40000 ALTER TABLE `pagos` DISABLE KEYS */;
INSERT INTO `pagos` VALUES
(1,1,3.00,'2026-02-28 15:44:43','EFECTIVO',1),
(2,2,1.20,'2026-02-28 15:44:43','TARJETA',1),
(3,3,2.10,'2026-02-28 15:44:43','YAPPY',1),
(4,4,2.97,'2026-02-28 15:44:43','EFECTIVO',1),
(5,5,3.50,'2026-02-28 15:44:43','TRANSFERENCIA',1),
(6,6,2.20,'2026-02-28 15:44:43','TARJETA',1),
(7,7,1.40,'2026-02-28 15:44:43','YAPPY',1),
(8,8,3.50,'2026-02-28 15:44:43','EFECTIVO',1),
(9,9,3.60,'2026-02-28 15:44:43','TARJETA',1),
(10,10,2.90,'2026-02-28 15:44:43','EFECTIVO',1);
/*!40000 ALTER TABLE `pagos` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `productos`
--

DROP TABLE IF EXISTS `productos`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `productos` (
  `id_producto` int(11) NOT NULL AUTO_INCREMENT,
  `nombre` varchar(120) NOT NULL,
  `sku` varchar(40) NOT NULL,
  `precio` decimal(10,2) NOT NULL,
  `stock` int(11) NOT NULL DEFAULT 0,
  `categoria` enum('COMIDA','BEBIDA','HOGAR','OTROS') NOT NULL,
  `disponible` tinyint(1) NOT NULL DEFAULT 1,
  PRIMARY KEY (`id_producto`),
  UNIQUE KEY `sku` (`sku`)
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `productos`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `productos` WRITE;
/*!40000 ALTER TABLE `productos` DISABLE KEYS */;
INSERT INTO `productos` VALUES
(1,'Arroz 1lb','SKU-001',1.50,100,'COMIDA',1),
(2,'Leche 1L','SKU-002',1.20,80,'BEBIDA',1),
(3,'Pan molde','SKU-003',2.10,50,'COMIDA',1),
(4,'Jabon','SKU-004',0.99,200,'HOGAR',1),
(5,'Agua 600ml','SKU-005',0.70,300,'BEBIDA',1),
(6,'Galletas','SKU-006',1.10,120,'COMIDA',1),
(7,'Pasta','SKU-007',1.40,90,'COMIDA',1),
(8,'Detergente','SKU-008',3.50,40,'HOGAR',1),
(9,'Jugo','SKU-009',1.80,70,'BEBIDA',1),
(10,'Papel toalla','SKU-010',2.90,60,'HOGAR',1);
/*!40000 ALTER TABLE `productos` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*M!100616 SET NOTE_VERBOSITY=@OLD_NOTE_VERBOSITY */;

-- Dump completed on 2026-02-28 16:29:58