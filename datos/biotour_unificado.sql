-- BioTour unificado (Portal Público y Gestión + módulo de Reservas)
-- Base de datos: biotour · MariaDB 10.11 · utf8mb4
-- Importar en phpMyAdmin (servidor MariaDB 10.11) o con: mysql -u root -p < biotour_unificado.sql
-- Incluye: datos del portal + datos demo de Reservas, vinculados 1:1. No incluye sesiones.

/*M!999999\- enable the sandbox mode */ 
-- MariaDB dump 10.19  Distrib 10.11.14-MariaDB, for debian-linux-gnu (x86_64)
--
-- Host: localhost    Database: biotour
-- ------------------------------------------------------
-- Server version	10.11.14-MariaDB-0ubuntu0.24.04.1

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
-- Current Database: `biotour`
--

CREATE DATABASE /*!32312 IF NOT EXISTS*/ `biotour` /*!40100 DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci */;

USE `biotour`;

--
-- Table structure for table `actividad`
--

DROP TABLE IF EXISTS `actividad`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `actividad` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `nombre` varchar(80) NOT NULL,
  `activo` tinyint(1) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `nombre` (`nombre`)
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `actividad`
--

LOCK TABLES `actividad` WRITE;
/*!40000 ALTER TABLE `actividad` DISABLE KEYS */;
INSERT INTO `actividad` VALUES
(1,'Trekking',1),
(2,'Pesca',1),
(3,'Kayak',1),
(4,'Avistamiento de aves',1),
(5,'Termas',1),
(6,'Cabalgata',1),
(7,'Canopy',1),
(8,'Fogata',1),
(9,'Gastronomía local',1),
(10,'Río y playa',1);
/*!40000 ALTER TABLE `actividad` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `adicional_modalidad`
--

DROP TABLE IF EXISTS `adicional_modalidad`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `adicional_modalidad` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `servicioadicional_id` bigint(20) NOT NULL,
  `modalidad_id` bigint(20) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `adicional_modalidad_servicioadicional_id_mod_50337315_uniq` (`servicioadicional_id`,`modalidad_id`),
  KEY `adicional_modalidad_modalidad_id_f13178e0_fk_modalidad_id` (`modalidad_id`),
  CONSTRAINT `adicional_modalidad_modalidad_id_f13178e0_fk_modalidad_id` FOREIGN KEY (`modalidad_id`) REFERENCES `modalidad` (`id`),
  CONSTRAINT `adicional_modalidad_servicioadicional_id_2ce07f2b_fk_servicio_` FOREIGN KEY (`servicioadicional_id`) REFERENCES `servicio_adicional` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `adicional_modalidad`
--

LOCK TABLES `adicional_modalidad` WRITE;
/*!40000 ALTER TABLE `adicional_modalidad` DISABLE KEYS */;
INSERT INTO `adicional_modalidad` VALUES
(1,1,1),
(2,1,2),
(3,1,3),
(4,1,4),
(5,2,1),
(6,2,2),
(7,2,3),
(8,2,4),
(9,3,6),
(10,3,7);
/*!40000 ALTER TABLE `adicional_modalidad` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `auth_group`
--

DROP TABLE IF EXISTS `auth_group`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `auth_group` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `name` varchar(150) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `name` (`name`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `auth_group`
--

LOCK TABLES `auth_group` WRITE;
/*!40000 ALTER TABLE `auth_group` DISABLE KEYS */;
/*!40000 ALTER TABLE `auth_group` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `auth_group_permissions`
--

DROP TABLE IF EXISTS `auth_group_permissions`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `auth_group_permissions` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `group_id` int(11) NOT NULL,
  `permission_id` int(11) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `auth_group_permissions_group_id_permission_id_0cd325b0_uniq` (`group_id`,`permission_id`),
  KEY `auth_group_permissio_permission_id_84c5c92e_fk_auth_perm` (`permission_id`),
  CONSTRAINT `auth_group_permissio_permission_id_84c5c92e_fk_auth_perm` FOREIGN KEY (`permission_id`) REFERENCES `auth_permission` (`id`),
  CONSTRAINT `auth_group_permissions_group_id_b120cbf9_fk_auth_group_id` FOREIGN KEY (`group_id`) REFERENCES `auth_group` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `auth_group_permissions`
--

LOCK TABLES `auth_group_permissions` WRITE;
/*!40000 ALTER TABLE `auth_group_permissions` DISABLE KEYS */;
/*!40000 ALTER TABLE `auth_group_permissions` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `auth_permission`
--

DROP TABLE IF EXISTS `auth_permission`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `auth_permission` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `name` varchar(255) NOT NULL,
  `content_type_id` int(11) NOT NULL,
  `codename` varchar(100) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `auth_permission_content_type_id_codename_01ab375a_uniq` (`content_type_id`,`codename`),
  CONSTRAINT `auth_permission_content_type_id_2f476e4b_fk_django_co` FOREIGN KEY (`content_type_id`) REFERENCES `django_content_type` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=189 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `auth_permission`
--

LOCK TABLES `auth_permission` WRITE;
/*!40000 ALTER TABLE `auth_permission` DISABLE KEYS */;
INSERT INTO `auth_permission` VALUES
(1,'Can add log entry',1,'add_logentry'),
(2,'Can change log entry',1,'change_logentry'),
(3,'Can delete log entry',1,'delete_logentry'),
(4,'Can view log entry',1,'view_logentry'),
(5,'Can add permission',2,'add_permission'),
(6,'Can change permission',2,'change_permission'),
(7,'Can delete permission',2,'delete_permission'),
(8,'Can view permission',2,'view_permission'),
(9,'Can add group',3,'add_group'),
(10,'Can change group',3,'change_group'),
(11,'Can delete group',3,'delete_group'),
(12,'Can view group',3,'view_group'),
(13,'Can add content type',4,'add_contenttype'),
(14,'Can change content type',4,'change_contenttype'),
(15,'Can delete content type',4,'delete_contenttype'),
(16,'Can view content type',4,'view_contenttype'),
(17,'Can add session',5,'add_session'),
(18,'Can change session',5,'change_session'),
(19,'Can delete session',5,'delete_session'),
(20,'Can view session',5,'view_session'),
(21,'Can add Blacklisted Token',6,'add_blacklistedtoken'),
(22,'Can change Blacklisted Token',6,'change_blacklistedtoken'),
(23,'Can delete Blacklisted Token',6,'delete_blacklistedtoken'),
(24,'Can view Blacklisted Token',6,'view_blacklistedtoken'),
(25,'Can add Outstanding Token',7,'add_outstandingtoken'),
(26,'Can change Outstanding Token',7,'change_outstandingtoken'),
(27,'Can delete Outstanding Token',7,'delete_outstandingtoken'),
(28,'Can view Outstanding Token',7,'view_outstandingtoken'),
(29,'Can add usuario',8,'add_usuario'),
(30,'Can change usuario',8,'change_usuario'),
(31,'Can delete usuario',8,'delete_usuario'),
(32,'Can view usuario',8,'view_usuario'),
(33,'Can add categoría',9,'add_categoria'),
(34,'Can change categoría',9,'change_categoria'),
(35,'Can delete categoría',9,'delete_categoria'),
(36,'Can view categoría',9,'view_categoria'),
(37,'Can add comuna',10,'add_comuna'),
(38,'Can change comuna',10,'change_comuna'),
(39,'Can delete comuna',10,'delete_comuna'),
(40,'Can view comuna',10,'view_comuna'),
(41,'Can add interés',11,'add_interes'),
(42,'Can change interés',11,'change_interes'),
(43,'Can delete interés',11,'delete_interes'),
(44,'Can view interés',11,'view_interes'),
(45,'Can add política de cancelación',12,'add_politicacancelacion'),
(46,'Can change política de cancelación',12,'change_politicacancelacion'),
(47,'Can delete política de cancelación',12,'delete_politicacancelacion'),
(48,'Can view política de cancelación',12,'view_politicacancelacion'),
(49,'Can add tramo de cancelación',13,'add_tramocancelacion'),
(50,'Can change tramo de cancelación',13,'change_tramocancelacion'),
(51,'Can delete tramo de cancelación',13,'delete_tramocancelacion'),
(52,'Can view tramo de cancelación',13,'view_tramocancelacion'),
(53,'Can add enlace de corrección',14,'add_enlacecorreccion'),
(54,'Can change enlace de corrección',14,'change_enlacecorreccion'),
(55,'Can delete enlace de corrección',14,'delete_enlacecorreccion'),
(56,'Can view enlace de corrección',14,'view_enlacecorreccion'),
(57,'Can add plan',15,'add_plan'),
(58,'Can change plan',15,'change_plan'),
(59,'Can delete plan',15,'delete_plan'),
(60,'Can view plan',15,'view_plan'),
(61,'Can add solicitud de afiliación',16,'add_solicitudafiliacion'),
(62,'Can change solicitud de afiliación',16,'change_solicitudafiliacion'),
(63,'Can delete solicitud de afiliación',16,'delete_solicitudafiliacion'),
(64,'Can view solicitud de afiliación',16,'view_solicitudafiliacion'),
(65,'Can add emprendimiento',17,'add_emprendimiento'),
(66,'Can change emprendimiento',17,'change_emprendimiento'),
(67,'Can delete emprendimiento',17,'delete_emprendimiento'),
(68,'Can view emprendimiento',17,'view_emprendimiento'),
(69,'Can add emprendimiento formal',18,'add_emprendimientoformal'),
(70,'Can change emprendimiento formal',18,'change_emprendimientoformal'),
(71,'Can delete emprendimiento formal',18,'delete_emprendimientoformal'),
(72,'Can view emprendimiento formal',18,'view_emprendimientoformal'),
(73,'Can add emprendimiento informal',19,'add_emprendimientoinformal'),
(74,'Can change emprendimiento informal',19,'change_emprendimientoinformal'),
(75,'Can delete emprendimiento informal',19,'delete_emprendimientoinformal'),
(76,'Can view emprendimiento informal',19,'view_emprendimientoinformal'),
(77,'Can add foto o video',20,'add_mediaemprendimiento'),
(78,'Can change foto o video',20,'change_mediaemprendimiento'),
(79,'Can delete foto o video',20,'delete_mediaemprendimiento'),
(80,'Can view foto o video',20,'view_mediaemprendimiento'),
(81,'Can add emprendimiento interes',21,'add_emprendimientointeres'),
(82,'Can change emprendimiento interes',21,'change_emprendimientointeres'),
(83,'Can delete emprendimiento interes',21,'delete_emprendimientointeres'),
(84,'Can view emprendimiento interes',21,'view_emprendimientointeres'),
(85,'Can add documento de formalización',22,'add_documentoformalizacion'),
(86,'Can change documento de formalización',22,'change_documentoformalizacion'),
(87,'Can delete documento de formalización',22,'delete_documentoformalizacion'),
(88,'Can view documento de formalización',22,'view_documentoformalizacion'),
(89,'Can add suscripción',23,'add_suscripcion'),
(90,'Can change suscripción',23,'change_suscripcion'),
(91,'Can delete suscripción',23,'delete_suscripcion'),
(92,'Can view suscripción',23,'view_suscripcion'),
(93,'Can add pago de membresía',24,'add_pagomembresia'),
(94,'Can change pago de membresía',24,'change_pagomembresia'),
(95,'Can delete pago de membresía',24,'delete_pagomembresia'),
(96,'Can view pago de membresía',24,'view_pagomembresia'),
(97,'Can add contenido del portal',25,'add_contenidoportal'),
(98,'Can change contenido del portal',25,'change_contenidoportal'),
(99,'Can delete contenido del portal',25,'delete_contenidoportal'),
(100,'Can view contenido del portal',25,'view_contenidoportal'),
(101,'Can add evento',26,'add_evento'),
(102,'Can change evento',26,'change_evento'),
(103,'Can delete evento',26,'delete_evento'),
(104,'Can view evento',26,'view_evento'),
(105,'Can add seguimiento de calidad',27,'add_seguimientocalidad'),
(106,'Can change seguimiento de calidad',27,'change_seguimientocalidad'),
(107,'Can delete seguimiento de calidad',27,'delete_seguimientocalidad'),
(108,'Can view seguimiento de calidad',27,'view_seguimientocalidad'),
(109,'Can add reseña',28,'add_resena'),
(110,'Can change reseña',28,'change_resena'),
(111,'Can delete reseña',28,'delete_resena'),
(112,'Can view reseña',28,'view_resena'),
(113,'Can add registro visita',29,'add_registrovisita'),
(114,'Can change registro visita',29,'change_registrovisita'),
(115,'Can delete registro visita',29,'delete_registrovisita'),
(116,'Can view registro visita',29,'view_registrovisita'),
(117,'Can add registro busqueda',30,'add_registrobusqueda'),
(118,'Can change registro busqueda',30,'change_registrobusqueda'),
(119,'Can delete registro busqueda',30,'delete_registrobusqueda'),
(120,'Can view registro busqueda',30,'view_registrobusqueda'),
(121,'Can add notificacion',31,'add_notificacion'),
(122,'Can change notificacion',31,'change_notificacion'),
(123,'Can delete notificacion',31,'delete_notificacion'),
(124,'Can view notificacion',31,'view_notificacion'),
(125,'Can add registro actividad',32,'add_registroactividad'),
(126,'Can change registro actividad',32,'change_registroactividad'),
(127,'Can delete registro actividad',32,'delete_registroactividad'),
(128,'Can view registro actividad',32,'view_registroactividad'),
(129,'Can add perfil de emprendedor',33,'add_perfilemprendedor'),
(130,'Can change perfil de emprendedor',33,'change_perfilemprendedor'),
(131,'Can delete perfil de emprendedor',33,'delete_perfilemprendedor'),
(132,'Can view perfil de emprendedor',33,'view_perfilemprendedor'),
(133,'Can add actividad',34,'add_actividad'),
(134,'Can change actividad',34,'change_actividad'),
(135,'Can delete actividad',34,'delete_actividad'),
(136,'Can view actividad',34,'view_actividad'),
(137,'Can add disponibilidad',35,'add_disponibilidad'),
(138,'Can change disponibilidad',35,'change_disponibilidad'),
(139,'Can delete disponibilidad',35,'delete_disponibilidad'),
(140,'Can view disponibilidad',35,'view_disponibilidad'),
(141,'Can add emprendimiento',36,'add_emprendimiento'),
(142,'Can change emprendimiento',36,'change_emprendimiento'),
(143,'Can delete emprendimiento',36,'delete_emprendimiento'),
(144,'Can view emprendimiento',36,'view_emprendimiento'),
(145,'Can add foto',37,'add_foto'),
(146,'Can change foto',37,'change_foto'),
(147,'Can delete foto',37,'delete_foto'),
(148,'Can view foto',37,'view_foto'),
(149,'Can add modalidad',38,'add_modalidad'),
(150,'Can change modalidad',38,'change_modalidad'),
(151,'Can delete modalidad',38,'delete_modalidad'),
(152,'Can view modalidad',38,'view_modalidad'),
(153,'Can add servicio adicional',39,'add_servicioadicional'),
(154,'Can change servicio adicional',39,'change_servicioadicional'),
(155,'Can delete servicio adicional',39,'delete_servicioadicional'),
(156,'Can view servicio adicional',39,'view_servicioadicional'),
(157,'Can add reserva',40,'add_reserva'),
(158,'Can change reserva',40,'change_reserva'),
(159,'Can delete reserva',40,'delete_reserva'),
(160,'Can view reserva',40,'view_reserva'),
(161,'Can add reserva adicional',41,'add_reservaadicional'),
(162,'Can change reserva adicional',41,'change_reservaadicional'),
(163,'Can delete reserva adicional',41,'delete_reservaadicional'),
(164,'Can view reserva adicional',41,'view_reservaadicional'),
(165,'Can add solicitud cambio',42,'add_solicitudcambio'),
(166,'Can change solicitud cambio',42,'change_solicitudcambio'),
(167,'Can delete solicitud cambio',42,'delete_solicitudcambio'),
(168,'Can view solicitud cambio',42,'view_solicitudcambio'),
(169,'Can add evaluación',43,'add_evaluacion'),
(170,'Can change evaluación',43,'change_evaluacion'),
(171,'Can delete evaluación',43,'delete_evaluacion'),
(172,'Can view evaluación',43,'view_evaluacion'),
(173,'Can add plan',44,'add_plan'),
(174,'Can change plan',44,'change_plan'),
(175,'Can delete plan',44,'delete_plan'),
(176,'Can view plan',44,'view_plan'),
(177,'Can add suscripción',45,'add_suscripcion'),
(178,'Can change suscripción',45,'change_suscripcion'),
(179,'Can delete suscripción',45,'delete_suscripcion'),
(180,'Can view suscripción',45,'view_suscripcion'),
(181,'Can add pago suscripcion',46,'add_pagosuscripcion'),
(182,'Can change pago suscripcion',46,'change_pagosuscripcion'),
(183,'Can delete pago suscripcion',46,'delete_pagosuscripcion'),
(184,'Can view pago suscripcion',46,'view_pagosuscripcion'),
(185,'Can add calendario ics',47,'add_calendarioics'),
(186,'Can change calendario ics',47,'change_calendarioics'),
(187,'Can delete calendario ics',47,'delete_calendarioics'),
(188,'Can view calendario ics',47,'view_calendarioics');
/*!40000 ALTER TABLE `auth_permission` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `calendario_ics`
--

DROP TABLE IF EXISTS `calendario_ics`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `calendario_ics` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `token` varchar(64) NOT NULL,
  `creado_en` datetime(6) NOT NULL,
  `regenerado_en` datetime(6) DEFAULT NULL,
  `emprendimiento_id` bigint(20) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `token` (`token`),
  UNIQUE KEY `emprendimiento_id` (`emprendimiento_id`),
  CONSTRAINT `calendario_ics_emprendimiento_id_8482fd9f_fk_res_empre` FOREIGN KEY (`emprendimiento_id`) REFERENCES `res_emprendimiento` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `calendario_ics`
--

LOCK TABLES `calendario_ics` WRITE;
/*!40000 ALTER TABLE `calendario_ics` DISABLE KEYS */;
INSERT INTO `calendario_ics` VALUES
(1,'kbfDJh8GLj7y1epyukaLRKPvdXtak8S_rpSaCtOPiBk','2026-12-16 15:07:27.749094',NULL,1),
(2,'K9-fCKotqU739vikInIh1Az5oKklG6oF0m8r2JfdVGw','2026-12-16 15:07:27.751863',NULL,2),
(3,'m3uUq4vLtooO1pcS2x0NO7mxfTjdy7wwoaw0oVb-7qo','2026-12-16 15:07:27.753964',NULL,3);
/*!40000 ALTER TABLE `calendario_ics` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `categoria`
--

DROP TABLE IF EXISTS `categoria`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `categoria` (
  `id_categoria` int(11) NOT NULL AUTO_INCREMENT,
  `nombre` varchar(60) NOT NULL,
  `icono` varchar(40) DEFAULT NULL,
  PRIMARY KEY (`id_categoria`),
  UNIQUE KEY `nombre` (`nombre`)
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `categoria`
--

LOCK TABLES `categoria` WRITE;
/*!40000 ALTER TABLE `categoria` DISABLE KEYS */;
INSERT INTO `categoria` VALUES
(1,'Hospedaje','cama'),
(2,'Gastronomía','cubiertos'),
(3,'Lugares imperdibles','montana'),
(4,'Eventos y ferias','calendario'),
(5,'Emprendimientos locales','tienda'),
(6,'Servicios turísticos','brujula');
/*!40000 ALTER TABLE `categoria` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `comuna`
--

DROP TABLE IF EXISTS `comuna`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `comuna` (
  `id_comuna` int(11) NOT NULL AUTO_INCREMENT,
  `nombre` varchar(80) NOT NULL,
  `sector_principal` varchar(80) DEFAULT NULL,
  `etapa` smallint(5) unsigned NOT NULL CHECK (`etapa` >= 0),
  `activa` tinyint(1) NOT NULL,
  PRIMARY KEY (`id_comuna`),
  UNIQUE KEY `nombre` (`nombre`)
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `comuna`
--

LOCK TABLES `comuna` WRITE;
/*!40000 ALTER TABLE `comuna` DISABLE KEYS */;
INSERT INTO `comuna` VALUES
(1,'Antuco','Volcán Antuco y Laguna del Laja',1,1),
(2,'Alto Biobío','Ralco y Lonquimay',1,1),
(3,'Santa Bárbara','Río Biobío',1,1),
(4,'Los Ángeles','Salto del Laja',1,1),
(5,'Quilleco','Canteras',1,1),
(6,'Santa Juana',NULL,2,1);
/*!40000 ALTER TABLE `comuna` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `contenido_portal`
--

DROP TABLE IF EXISTS `contenido_portal`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `contenido_portal` (
  `id_contenido` int(11) NOT NULL AUTO_INCREMENT,
  `seccion` varchar(20) NOT NULL,
  `tipo` varchar(6) NOT NULL,
  `clave_objeto` varchar(255) NOT NULL,
  `titulo` varchar(120) DEFAULT NULL,
  `activo` tinyint(1) NOT NULL,
  `orden` smallint(5) unsigned NOT NULL CHECK (`orden` >= 0),
  PRIMARY KEY (`id_contenido`),
  UNIQUE KEY `clave_objeto` (`clave_objeto`),
  CONSTRAINT `chk_contenido_seccion` CHECK (`seccion` in ('PORTADA','BANNER','SECCION')),
  CONSTRAINT `chk_contenido_tipo` CHECK (`tipo` in ('FOTO','VIDEO'))
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `contenido_portal`
--

LOCK TABLES `contenido_portal` WRITE;
/*!40000 ALTER TABLE `contenido_portal` DISABLE KEYS */;
INSERT INTO `contenido_portal` VALUES
(1,'PORTADA','FOTO','portal/2026/12/760165c9c8f24150a7a1726a45c50673.png','Volcán Antuco',1,0);
/*!40000 ALTER TABLE `contenido_portal` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `disponibilidad`
--

DROP TABLE IF EXISTS `disponibilidad`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `disponibilidad` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `fecha` date NOT NULL,
  `estado` varchar(10) NOT NULL,
  `origen` varchar(8) NOT NULL,
  `creado_en` datetime(6) NOT NULL,
  `reserva_id` bigint(20) DEFAULT NULL,
  `modalidad_id` bigint(20) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `disp_modalidad_fecha_uniq` (`modalidad_id`,`fecha`),
  KEY `disponibilidad_reserva_id_4bf7e503_fk_reserva_id` (`reserva_id`),
  CONSTRAINT `disponibilidad_modalidad_id_a40039c2_fk_modalidad_id` FOREIGN KEY (`modalidad_id`) REFERENCES `modalidad` (`id`),
  CONSTRAINT `disponibilidad_reserva_id_4bf7e503_fk_reserva_id` FOREIGN KEY (`reserva_id`) REFERENCES `reserva` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=13 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `disponibilidad`
--

LOCK TABLES `disponibilidad` WRITE;
/*!40000 ALTER TABLE `disponibilidad` DISABLE KEYS */;
INSERT INTO `disponibilidad` VALUES
(1,'2027-01-15','RESERVADA','RESERVA','2026-12-16 15:07:27.765584',3,1),
(2,'2027-01-16','RESERVADA','RESERVA','2026-12-16 15:07:27.766199',3,1),
(3,'2026-12-26','RESERVADA','RESERVA','2026-12-16 15:07:27.768115',4,6),
(4,'2026-11-26','RESERVADA','RESERVA','2026-12-16 15:07:27.772075',8,2),
(5,'2026-11-27','RESERVADA','RESERVA','2026-12-16 15:07:27.772357',8,2),
(6,'2026-11-06','RESERVADA','RESERVA','2026-12-16 15:07:27.774754',9,1),
(7,'2026-10-17','RESERVADA','RESERVA','2026-12-16 15:07:27.777498',10,1),
(8,'2026-10-18','RESERVADA','RESERVA','2026-12-16 15:07:27.777806',10,1),
(9,'2026-12-08','RESERVADA','RESERVA','2026-12-16 15:07:27.780087',11,2),
(10,'2026-12-01','RESERVADA','RESERVA','2026-12-16 15:07:27.782257',12,6),
(11,'2026-11-21','RESERVADA','RESERVA','2026-12-16 15:07:27.784563',13,5),
(12,'2026-12-13','RESERVADA','RESERVA','2026-12-16 15:07:27.787284',14,2);
/*!40000 ALTER TABLE `disponibilidad` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `django_admin_log`
--

DROP TABLE IF EXISTS `django_admin_log`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `django_admin_log` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `action_time` datetime(6) NOT NULL,
  `object_id` longtext DEFAULT NULL,
  `object_repr` varchar(200) NOT NULL,
  `action_flag` smallint(5) unsigned NOT NULL CHECK (`action_flag` >= 0),
  `change_message` longtext NOT NULL,
  `content_type_id` int(11) DEFAULT NULL,
  `user_id` int(11) NOT NULL,
  PRIMARY KEY (`id`),
  KEY `django_admin_log_content_type_id_c4bce8eb_fk_django_co` (`content_type_id`),
  KEY `django_admin_log_user_id_c564eba6_fk_usuario_id_usuario` (`user_id`),
  CONSTRAINT `django_admin_log_content_type_id_c4bce8eb_fk_django_co` FOREIGN KEY (`content_type_id`) REFERENCES `django_content_type` (`id`),
  CONSTRAINT `django_admin_log_user_id_c564eba6_fk_usuario_id_usuario` FOREIGN KEY (`user_id`) REFERENCES `usuario` (`id_usuario`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `django_admin_log`
--

LOCK TABLES `django_admin_log` WRITE;
/*!40000 ALTER TABLE `django_admin_log` DISABLE KEYS */;
/*!40000 ALTER TABLE `django_admin_log` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `django_content_type`
--

DROP TABLE IF EXISTS `django_content_type`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `django_content_type` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `app_label` varchar(100) NOT NULL,
  `model` varchar(100) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `django_content_type_app_label_model_76bd3d3b_uniq` (`app_label`,`model`)
) ENGINE=InnoDB AUTO_INCREMENT=48 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `django_content_type`
--

LOCK TABLES `django_content_type` WRITE;
/*!40000 ALTER TABLE `django_content_type` DISABLE KEYS */;
INSERT INTO `django_content_type` VALUES
(1,'admin','logentry'),
(14,'afiliacion','enlacecorreccion'),
(15,'afiliacion','plan'),
(16,'afiliacion','solicitudafiliacion'),
(3,'auth','group'),
(2,'auth','permission'),
(28,'calidad','resena'),
(27,'calidad','seguimientocalidad'),
(43,'calificaciones','evaluacion'),
(34,'catalogo','actividad'),
(35,'catalogo','disponibilidad'),
(36,'catalogo','emprendimiento'),
(37,'catalogo','foto'),
(38,'catalogo','modalidad'),
(39,'catalogo','servicioadicional'),
(9,'catalogos','categoria'),
(10,'catalogos','comuna'),
(11,'catalogos','interes'),
(12,'catalogos','politicacancelacion'),
(13,'catalogos','tramocancelacion'),
(31,'comun','notificacion'),
(32,'comun','registroactividad'),
(25,'contenido','contenidoportal'),
(26,'contenido','evento'),
(4,'contenttypes','contenttype'),
(8,'cuentas','usuario'),
(42,'emprendedor','solicitudcambio'),
(22,'emprendimientos','documentoformalizacion'),
(17,'emprendimientos','emprendimiento'),
(18,'emprendimientos','emprendimientoformal'),
(19,'emprendimientos','emprendimientoinformal'),
(21,'emprendimientos','emprendimientointeres'),
(20,'emprendimientos','mediaemprendimiento'),
(30,'estadisticas','registrobusqueda'),
(29,'estadisticas','registrovisita'),
(47,'integraciones','calendarioics'),
(24,'membresias','pagomembresia'),
(23,'membresias','suscripcion'),
(40,'reservas','reserva'),
(41,'reservas','reservaadicional'),
(5,'sessions','session'),
(46,'suscripciones','pagosuscripcion'),
(44,'suscripciones','plan'),
(45,'suscripciones','suscripcion'),
(6,'token_blacklist','blacklistedtoken'),
(7,'token_blacklist','outstandingtoken'),
(33,'usuarios','perfilemprendedor');
/*!40000 ALTER TABLE `django_content_type` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `django_migrations`
--

DROP TABLE IF EXISTS `django_migrations`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `django_migrations` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `app` varchar(255) NOT NULL,
  `name` varchar(255) NOT NULL,
  `applied` datetime(6) NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=54 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `django_migrations`
--

LOCK TABLES `django_migrations` WRITE;
/*!40000 ALTER TABLE `django_migrations` DISABLE KEYS */;
INSERT INTO `django_migrations` VALUES
(1,'cuentas','0001_initial','2026-12-16 15:07:22.907116'),
(2,'contenttypes','0001_initial','2026-12-16 15:07:22.911738'),
(3,'admin','0001_initial','2026-12-16 15:07:22.921234'),
(4,'admin','0002_logentry_remove_auto_add','2026-12-16 15:07:22.923572'),
(5,'admin','0003_logentry_add_action_flag_choices','2026-12-16 15:07:22.925839'),
(6,'catalogos','0001_initial','2026-12-16 15:07:22.944372'),
(7,'afiliacion','0001_initial','2026-12-16 15:07:23.030562'),
(8,'afiliacion','0002_planes','2026-12-16 15:07:23.043565'),
(9,'contenttypes','0002_remove_content_type_name','2026-12-16 15:07:23.060465'),
(10,'auth','0001_initial','2026-12-16 15:07:23.089699'),
(11,'auth','0002_alter_permission_name_max_length','2026-12-16 15:07:23.098573'),
(12,'auth','0003_alter_user_email_max_length','2026-12-16 15:07:23.101490'),
(13,'auth','0004_alter_user_username_opts','2026-12-16 15:07:23.104684'),
(14,'auth','0005_alter_user_last_login_null','2026-12-16 15:07:23.107455'),
(15,'auth','0006_require_contenttypes_0002','2026-12-16 15:07:23.108031'),
(16,'auth','0007_alter_validators_add_error_messages','2026-12-16 15:07:23.110554'),
(17,'auth','0008_alter_user_username_max_length','2026-12-16 15:07:23.114052'),
(18,'auth','0009_alter_user_last_name_max_length','2026-12-16 15:07:23.118551'),
(19,'auth','0010_alter_group_name_max_length','2026-12-16 15:07:23.127059'),
(20,'auth','0011_update_proxy_permissions','2026-12-16 15:07:23.133950'),
(21,'auth','0012_alter_user_first_name_max_length','2026-12-16 15:07:23.137061'),
(22,'emprendimientos','0001_initial','2026-12-16 15:07:23.397700'),
(23,'emprendimientos','0002_reglas_formal_informal','2026-12-16 15:07:23.409490'),
(24,'calidad','0001_initial','2026-12-16 15:07:23.450741'),
(25,'calidad','0002_resenas','2026-12-16 15:07:23.497320'),
(26,'catalogo','0001_initial','2026-12-16 15:07:23.522952'),
(27,'reservas','0001_initial','2026-12-16 15:07:23.715509'),
(28,'calificaciones','0001_initial','2026-12-16 15:07:23.719363'),
(29,'calificaciones','0002_initial','2026-12-16 15:07:23.842551'),
(30,'catalogo','0002_initial','2026-12-16 15:07:24.206337'),
(31,'catalogos','0002_datos_iniciales','2026-12-16 15:07:24.250280'),
(32,'comun','0001_initial','2026-12-16 15:07:24.314754'),
(33,'contenido','0001_initial','2026-12-16 15:07:24.365015'),
(34,'cuentas','0002_campos_modulo_reservas','2026-12-16 15:07:24.502704'),
(35,'emprendedor','0001_initial','2026-12-16 15:07:24.542549'),
(36,'estadisticas','0001_initial','2026-12-16 15:07:24.608502'),
(37,'integraciones','0001_initial','2026-12-16 15:07:24.634757'),
(38,'membresias','0001_initial','2026-12-16 15:07:24.810715'),
(39,'sessions','0001_initial','2026-12-16 15:07:24.815373'),
(40,'suscripciones','0001_initial','2026-12-16 15:07:24.915260'),
(41,'token_blacklist','0001_initial','2026-12-16 15:07:24.980807'),
(42,'token_blacklist','0002_outstandingtoken_jti_hex','2026-12-16 15:07:24.998359'),
(43,'token_blacklist','0003_auto_20171017_2007','2026-12-16 15:07:25.033566'),
(44,'token_blacklist','0004_auto_20171017_2013','2026-12-16 15:07:25.055864'),
(45,'token_blacklist','0005_remove_outstandingtoken_jti','2026-12-16 15:07:25.075800'),
(46,'token_blacklist','0006_auto_20171017_2113','2026-12-16 15:07:25.094521'),
(47,'token_blacklist','0007_auto_20171017_2214','2026-12-16 15:07:25.165773'),
(48,'token_blacklist','0008_migrate_to_bigautofield','2026-12-16 15:07:25.224131'),
(49,'token_blacklist','0010_fix_migrate_to_bigautofield','2026-12-16 15:07:25.257235'),
(50,'token_blacklist','0011_linearizes_history','2026-12-16 15:07:25.258261'),
(51,'token_blacklist','0012_alter_outstandingtoken_user','2026-12-16 15:07:25.288182'),
(52,'token_blacklist','0013_alter_blacklistedtoken_options_and_more','2026-12-16 15:07:25.313704'),
(53,'usuarios','0001_initial','2026-12-16 15:07:25.474191');
/*!40000 ALTER TABLE `django_migrations` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `django_session`
--

DROP TABLE IF EXISTS `django_session`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `django_session` (
  `session_key` varchar(40) NOT NULL,
  `session_data` longtext NOT NULL,
  `expire_date` datetime(6) NOT NULL,
  PRIMARY KEY (`session_key`),
  KEY `django_session_expire_date_a5c62663` (`expire_date`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `django_session`
--

LOCK TABLES `django_session` WRITE;
/*!40000 ALTER TABLE `django_session` DISABLE KEYS */;
/*!40000 ALTER TABLE `django_session` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `documento_formalizacion`
--

DROP TABLE IF EXISTS `documento_formalizacion`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `documento_formalizacion` (
  `id_documento` int(11) NOT NULL AUTO_INCREMENT,
  `tipo` varchar(20) NOT NULL,
  `clave_objeto` varchar(255) NOT NULL,
  `estado` varchar(10) NOT NULL,
  `fecha_subida` datetime(6) NOT NULL,
  `fecha_revision` datetime(6) DEFAULT NULL,
  `id_emprendimiento` int(11) NOT NULL,
  PRIMARY KEY (`id_documento`),
  UNIQUE KEY `clave_objeto` (`clave_objeto`),
  KEY `documento_formalizac_id_emprendimiento_8ace6ea8_fk_emprendim` (`id_emprendimiento`),
  CONSTRAINT `documento_formalizac_id_emprendimiento_8ace6ea8_fk_emprendim` FOREIGN KEY (`id_emprendimiento`) REFERENCES `emprendimiento` (`id_emprendimiento`),
  CONSTRAINT `chk_documento_tipo` CHECK (`tipo` in ('INICIO_ACTIVIDADES','PATENTE','SERNATUR')),
  CONSTRAINT `chk_documento_estado` CHECK (`estado` in ('PENDIENTE','APROBADO','RECHAZADO'))
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `documento_formalizacion`
--

LOCK TABLES `documento_formalizacion` WRITE;
/*!40000 ALTER TABLE `documento_formalizacion` DISABLE KEYS */;
/*!40000 ALTER TABLE `documento_formalizacion` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `emprendimiento`
--

DROP TABLE IF EXISTS `emprendimiento`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `emprendimiento` (
  `id_emprendimiento` int(11) NOT NULL AUTO_INCREMENT,
  `nombre` varchar(120) NOT NULL,
  `descripcion` longtext NOT NULL,
  `sector` varchar(80) DEFAULT NULL,
  `latitud_aprox` decimal(8,5) DEFAULT NULL,
  `longitud_aprox` decimal(8,5) DEFAULT NULL,
  `tipo_formalizacion` varchar(10) NOT NULL,
  `estado` varchar(12) NOT NULL,
  `destacado` tinyint(1) NOT NULL,
  `es_ejemplo` tinyint(1) NOT NULL,
  `calificacion_promedio` decimal(2,1) DEFAULT NULL,
  `total_resenas` int(10) unsigned NOT NULL CHECK (`total_resenas` >= 0),
  `fecha_publicacion` datetime(6) DEFAULT NULL,
  `id_categoria` int(11) NOT NULL,
  `id_comuna` int(11) NOT NULL,
  `id_emprendedor` int(11) NOT NULL,
  `id_solicitud` int(11) NOT NULL,
  PRIMARY KEY (`id_emprendimiento`),
  UNIQUE KEY `id_solicitud` (`id_solicitud`),
  KEY `idx_emp_estado_comuna` (`estado`,`id_comuna`),
  KEY `idx_emp_estado_categoria` (`estado`,`id_categoria`),
  KEY `idx_emp_estado_tipo` (`estado`,`tipo_formalizacion`),
  KEY `emprendimiento_id_categoria_4fc88820_fk_categoria_id_categoria` (`id_categoria`),
  KEY `emprendimiento_id_comuna_f922ebc2_fk_comuna_id_comuna` (`id_comuna`),
  KEY `emprendimiento_id_emprendedor_50935c3b_fk_usuario_id_usuario` (`id_emprendedor`),
  CONSTRAINT `emprendimiento_id_categoria_4fc88820_fk_categoria_id_categoria` FOREIGN KEY (`id_categoria`) REFERENCES `categoria` (`id_categoria`),
  CONSTRAINT `emprendimiento_id_comuna_f922ebc2_fk_comuna_id_comuna` FOREIGN KEY (`id_comuna`) REFERENCES `comuna` (`id_comuna`),
  CONSTRAINT `emprendimiento_id_emprendedor_50935c3b_fk_usuario_id_usuario` FOREIGN KEY (`id_emprendedor`) REFERENCES `usuario` (`id_usuario`),
  CONSTRAINT `emprendimiento_id_solicitud_51c26168_fk_solicitud` FOREIGN KEY (`id_solicitud`) REFERENCES `solicitud_afiliacion` (`id_solicitud`),
  CONSTRAINT `chk_emp_tipo` CHECK (`tipo_formalizacion` in ('FORMAL','INFORMAL')),
  CONSTRAINT `chk_emp_estado` CHECK (`estado` in ('PUBLICADO','OCULTO','DADO_DE_BAJA')),
  CONSTRAINT `chk_emp_calificacion` CHECK (`calificacion_promedio` is null or `calificacion_promedio` >= 1 and `calificacion_promedio` <= 5)
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `emprendimiento`
--

LOCK TABLES `emprendimiento` WRITE;
/*!40000 ALTER TABLE `emprendimiento` DISABLE KEYS */;
INSERT INTO `emprendimiento` VALUES
(1,'Refugio Volcán Antuco','Cabañas al pie del volcán',NULL,NULL,NULL,'FORMAL','PUBLICADO',1,0,2.0,5,'2026-12-13 19:09:06.000000',1,1,3,1),
(2,'Hostal Las Araucarias','Hostal familiar con 6 habitaciones y desayuno casero, a pasos del río Biobío.',NULL,NULL,NULL,'FORMAL','PUBLICADO',0,0,NULL,0,'2026-12-14 20:15:42.638000',1,3,4,3),
(3,'Cabalgatas Los Robles','Cabalgatas guiadas por senderos del valle de Antuco, con vista al volcán.',NULL,NULL,NULL,'INFORMAL','PUBLICADO',0,0,NULL,0,'2026-12-14 20:48:50.297000',6,1,5,4),
(4,'Cabañas Bosque Nativo','Complejo de cabañas rodeado de bosque nativo, a pasos del río.','Sector Tanahuillín',NULL,NULL,'FORMAL','PUBLICADO',0,0,4.7,3,'2026-12-16 15:07:27.796598',1,6,10,5),
(5,'Canopy Valle de Antuco','Circuitos de canopy sobre el bosque con vista al volcán Antuco.','Ruta Q-45',NULL,NULL,'FORMAL','PUBLICADO',0,0,4.5,2,'2026-12-16 15:07:27.816036',6,1,11,6),
(6,'Camping Ribera del Biobío','Sitios de camping a orillas del río Biobío, con baños y quinchos.','Ribera norte',NULL,NULL,'FORMAL','PUBLICADO',0,0,NULL,0,'2026-12-16 15:07:27.831325',1,3,12,7);
/*!40000 ALTER TABLE `emprendimiento` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `emprendimiento_actividad`
--

DROP TABLE IF EXISTS `emprendimiento_actividad`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `emprendimiento_actividad` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `emprendimiento_id` bigint(20) NOT NULL,
  `actividad_id` bigint(20) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `emprendimiento_actividad_emprendimiento_id_activi_e03b8c60_uniq` (`emprendimiento_id`,`actividad_id`),
  KEY `emprendimiento_actividad_actividad_id_d6de5f56_fk_actividad_id` (`actividad_id`),
  CONSTRAINT `emprendimiento_activ_emprendimiento_id_8f40a0ba_fk_res_empre` FOREIGN KEY (`emprendimiento_id`) REFERENCES `res_emprendimiento` (`id`),
  CONSTRAINT `emprendimiento_actividad_actividad_id_d6de5f56_fk_actividad_id` FOREIGN KEY (`actividad_id`) REFERENCES `actividad` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=9 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `emprendimiento_actividad`
--

LOCK TABLES `emprendimiento_actividad` WRITE;
/*!40000 ALTER TABLE `emprendimiento_actividad` DISABLE KEYS */;
INSERT INTO `emprendimiento_actividad` VALUES
(2,1,1),
(1,1,8),
(3,1,10),
(4,2,1),
(5,2,7),
(7,3,2),
(8,3,3),
(6,3,10);
/*!40000 ALTER TABLE `emprendimiento_actividad` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `emprendimiento_formal`
--

DROP TABLE IF EXISTS `emprendimiento_formal`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `emprendimiento_formal` (
  `id_emprendimiento` int(11) NOT NULL,
  `tipo_persona` varchar(10) NOT NULL,
  `rut` varchar(12) NOT NULL,
  `razon_social` varchar(150) DEFAULT NULL,
  `inicio_actividades_verificado` tinyint(1) NOT NULL,
  `fecha_verificacion` datetime(6) DEFAULT NULL,
  `registro_sernatur` varchar(30) DEFAULT NULL,
  `condiciones` longtext DEFAULT NULL,
  `id_admin_verificador` int(11) DEFAULT NULL,
  `id_politica` int(11) DEFAULT NULL,
  PRIMARY KEY (`id_emprendimiento`),
  UNIQUE KEY `rut` (`rut`),
  KEY `emprendimiento_forma_id_admin_verificador_3805cac0_fk_usuario_i` (`id_admin_verificador`),
  KEY `emprendimiento_forma_id_politica_6719245a_fk_politica_` (`id_politica`),
  CONSTRAINT `emprendimiento_forma_id_admin_verificador_3805cac0_fk_usuario_i` FOREIGN KEY (`id_admin_verificador`) REFERENCES `usuario` (`id_usuario`),
  CONSTRAINT `emprendimiento_forma_id_emprendimiento_3e2044ae_fk_emprendim` FOREIGN KEY (`id_emprendimiento`) REFERENCES `emprendimiento` (`id_emprendimiento`),
  CONSTRAINT `emprendimiento_forma_id_politica_6719245a_fk_politica_` FOREIGN KEY (`id_politica`) REFERENCES `politica_cancelacion` (`id_politica`),
  CONSTRAINT `chk_formal_tipo_persona` CHECK (`tipo_persona` in ('NATURAL','EMPRESA'))
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `emprendimiento_formal`
--

LOCK TABLES `emprendimiento_formal` WRITE;
/*!40000 ALTER TABLE `emprendimiento_formal` DISABLE KEYS */;
INSERT INTO `emprendimiento_formal` VALUES
(1,'EMPRESA','12345678-5',NULL,1,'2026-12-13 19:09:06.706000',NULL,NULL,1,NULL),
(2,'NATURAL','15432876-9',NULL,1,'2026-12-14 20:15:42.638000',NULL,NULL,1,NULL),
(4,'EMPRESA','SIN-RUT-1','Cabañas Bosque Nativo SpA',0,NULL,NULL,NULL,NULL,NULL),
(5,'EMPRESA','SIN-RUT-2','Aventura Antuco Ltda.',0,NULL,NULL,NULL,NULL,NULL),
(6,'EMPRESA','SIN-RUT-3','Pedro Sandoval',0,NULL,NULL,NULL,NULL,NULL);
/*!40000 ALTER TABLE `emprendimiento_formal` ENABLE KEYS */;
UNLOCK TABLES;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'STRICT_TRANS_TABLES' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 */ /*!50003 TRIGGER trg_formal_valida_tipo BEFORE INSERT ON emprendimiento_formal
FOR EACH ROW
BEGIN
  IF (SELECT tipo_formalizacion FROM emprendimiento WHERE id_emprendimiento = NEW.id_emprendimiento) <> 'FORMAL' THEN
    SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'El emprendimiento no esta registrado como FORMAL';
  END IF;
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;

--
-- Table structure for table `emprendimiento_informal`
--

DROP TABLE IF EXISTS `emprendimiento_informal`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `emprendimiento_informal` (
  `id_emprendimiento` int(11) NOT NULL,
  `whatsapp` varchar(20) NOT NULL,
  `estado_formalizacion` varchar(15) NOT NULL,
  `fecha_limite_formalizacion` date DEFAULT NULL,
  PRIMARY KEY (`id_emprendimiento`),
  CONSTRAINT `emprendimiento_infor_id_emprendimiento_95cd6d8f_fk_emprendim` FOREIGN KEY (`id_emprendimiento`) REFERENCES `emprendimiento` (`id_emprendimiento`),
  CONSTRAINT `chk_informal_estado` CHECK (`estado_formalizacion` in ('PENDIENTE','EN_TRAMITE','SOLICITA_CAMBIO'))
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `emprendimiento_informal`
--

LOCK TABLES `emprendimiento_informal` WRITE;
/*!40000 ALTER TABLE `emprendimiento_informal` DISABLE KEYS */;
INSERT INTO `emprendimiento_informal` VALUES
(3,'+56 9 8123 4567','PENDIENTE','2027-06-12');
/*!40000 ALTER TABLE `emprendimiento_informal` ENABLE KEYS */;
UNLOCK TABLES;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'STRICT_TRANS_TABLES' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 */ /*!50003 TRIGGER trg_informal_valida_tipo BEFORE INSERT ON emprendimiento_informal
FOR EACH ROW
BEGIN
  IF (SELECT tipo_formalizacion FROM emprendimiento WHERE id_emprendimiento = NEW.id_emprendimiento) <> 'INFORMAL' THEN
    SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'El emprendimiento no esta registrado como INFORMAL';
  END IF;
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;

--
-- Table structure for table `emprendimiento_interes`
--

DROP TABLE IF EXISTS `emprendimiento_interes`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `emprendimiento_interes` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `id_emprendimiento` int(11) NOT NULL,
  `id_interes` int(11) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `uq_emprendimiento_interes` (`id_emprendimiento`,`id_interes`),
  KEY `emprendimiento_interes_id_interes_bcbf5bf3_fk_interes_id_interes` (`id_interes`),
  CONSTRAINT `emprendimiento_inter_id_emprendimiento_1b02b61a_fk_emprendim` FOREIGN KEY (`id_emprendimiento`) REFERENCES `emprendimiento` (`id_emprendimiento`),
  CONSTRAINT `emprendimiento_interes_id_interes_bcbf5bf3_fk_interes_id_interes` FOREIGN KEY (`id_interes`) REFERENCES `interes` (`id_interes`)
) ENGINE=InnoDB AUTO_INCREMENT=12 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `emprendimiento_interes`
--

LOCK TABLES `emprendimiento_interes` WRITE;
/*!40000 ALTER TABLE `emprendimiento_interes` DISABLE KEYS */;
INSERT INTO `emprendimiento_interes` VALUES
(1,1,1),
(2,1,2),
(10,2,4),
(11,2,5),
(3,4,1),
(4,4,5),
(8,5,1),
(9,5,2),
(5,6,1),
(6,6,2),
(7,6,5);
/*!40000 ALTER TABLE `emprendimiento_interes` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `enlace_correccion`
--

DROP TABLE IF EXISTS `enlace_correccion`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `enlace_correccion` (
  `id_enlace` int(11) NOT NULL AUTO_INCREMENT,
  `token` varchar(36) NOT NULL,
  `usado` tinyint(1) NOT NULL,
  `desactivado` tinyint(1) NOT NULL,
  `fecha_creacion` datetime(6) NOT NULL,
  `fecha_uso` datetime(6) DEFAULT NULL,
  `id_solicitud` int(11) NOT NULL,
  PRIMARY KEY (`id_enlace`),
  UNIQUE KEY `token` (`token`),
  KEY `enlace_correccion_id_solicitud_82b90e39_fk_solicitud` (`id_solicitud`),
  CONSTRAINT `enlace_correccion_id_solicitud_82b90e39_fk_solicitud` FOREIGN KEY (`id_solicitud`) REFERENCES `solicitud_afiliacion` (`id_solicitud`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `enlace_correccion`
--

LOCK TABLES `enlace_correccion` WRITE;
/*!40000 ALTER TABLE `enlace_correccion` DISABLE KEYS */;
INSERT INTO `enlace_correccion` VALUES
(1,'3637ffb4-8b94-48a0-8ec5-a1f194f668a6',1,0,'2026-12-13 19:25:28.854000','2026-12-13 19:29:41.667000',2);
/*!40000 ALTER TABLE `enlace_correccion` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `evaluacion`
--

DROP TABLE IF EXISTS `evaluacion`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `evaluacion` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `calificacion_general` smallint(5) unsigned NOT NULL CHECK (`calificacion_general` >= 0),
  `atencion` smallint(5) unsigned DEFAULT NULL CHECK (`atencion` >= 0),
  `limpieza` smallint(5) unsigned DEFAULT NULL CHECK (`limpieza` >= 0),
  `cumplimiento` smallint(5) unsigned DEFAULT NULL CHECK (`cumplimiento` >= 0),
  `calidad_seguridad` smallint(5) unsigned DEFAULT NULL CHECK (`calidad_seguridad` >= 0),
  `precio_calidad` smallint(5) unsigned DEFAULT NULL CHECK (`precio_calidad` >= 0),
  `comentario` longtext NOT NULL,
  `estado_moderacion` varchar(10) NOT NULL,
  `motivo_moderacion` longtext NOT NULL,
  `moderada_en` datetime(6) DEFAULT NULL,
  `alerta_palabras` tinyint(1) NOT NULL,
  `respuesta_prestador` longtext NOT NULL,
  `respuesta_estado` varchar(10) NOT NULL,
  `respuesta_en` datetime(6) DEFAULT NULL,
  `revision_solicitada` tinyint(1) NOT NULL,
  `motivo_revision` longtext NOT NULL,
  `revision_resuelta_en` datetime(6) DEFAULT NULL,
  `creada_en` datetime(6) NOT NULL,
  `emprendimiento_id` bigint(20) NOT NULL,
  `moderada_por_id` int(11) DEFAULT NULL,
  `reserva_id` bigint(20) NOT NULL,
  `viajero_id` int(11) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `reserva_id` (`reserva_id`),
  KEY `evaluacion_moderada_por_id_055b0e1f_fk_usuario_id_usuario` (`moderada_por_id`),
  KEY `evaluacion_viajero_id_db2e4fe2_fk_usuario_id_usuario` (`viajero_id`),
  KEY `eval_emp_estado_idx` (`emprendimiento_id`,`estado_moderacion`),
  KEY `eval_estado_creada_idx` (`estado_moderacion`,`creada_en`),
  CONSTRAINT `evaluacion_emprendimiento_id_6b181360_fk_res_emprendimiento_id` FOREIGN KEY (`emprendimiento_id`) REFERENCES `res_emprendimiento` (`id`),
  CONSTRAINT `evaluacion_moderada_por_id_055b0e1f_fk_usuario_id_usuario` FOREIGN KEY (`moderada_por_id`) REFERENCES `usuario` (`id_usuario`),
  CONSTRAINT `evaluacion_reserva_id_ac8f6a4b_fk_reserva_id` FOREIGN KEY (`reserva_id`) REFERENCES `reserva` (`id`),
  CONSTRAINT `evaluacion_viajero_id_db2e4fe2_fk_usuario_id_usuario` FOREIGN KEY (`viajero_id`) REFERENCES `usuario` (`id_usuario`),
  CONSTRAINT `eval_general_1_5` CHECK (`calificacion_general` >= 1 and `calificacion_general` <= 5)
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `evaluacion`
--

LOCK TABLES `evaluacion` WRITE;
/*!40000 ALTER TABLE `evaluacion` DISABLE KEYS */;
INSERT INTO `evaluacion` VALUES
(1,5,5,4,5,NULL,NULL,'Hermoso lugar, la tinaja fue lo mejor.','PUBLICADA','','2026-12-16 15:07:27.754458',0,'¡Gracias por visitarnos, Alex!','PUBLICADA',NULL,0,'',NULL,'2026-12-16 15:07:27.772772',1,NULL,8,8),
(2,4,4,3,4,NULL,NULL,'Muy limpio y tranquilo.','PUBLICADA','','2026-12-16 15:07:27.754458',0,'','',NULL,0,'',NULL,'2026-12-16 15:07:27.775046',1,NULL,9,9),
(3,5,5,4,5,NULL,NULL,'','PUBLICADA','','2026-12-16 15:07:27.754458',0,'','',NULL,0,'',NULL,'2026-12-16 15:07:27.778141',1,NULL,10,8),
(4,3,3,2,3,NULL,NULL,'Bien, aunque el camino estaba difícil.','PENDIENTE','',NULL,0,'','',NULL,0,'',NULL,'2026-12-16 15:07:27.780395',1,NULL,11,9),
(5,5,5,4,5,NULL,NULL,'Adrenalina pura y guías muy atentos.','PUBLICADA','','2026-12-16 15:07:27.754458',0,'','',NULL,0,'',NULL,'2026-12-16 15:07:27.782596',2,NULL,12,8),
(6,4,4,3,4,NULL,NULL,'Corto pero entretenido.','PUBLICADA','','2026-12-16 15:07:27.754458',0,'','',NULL,0,'',NULL,'2026-12-16 15:07:27.784976',2,NULL,13,9);
/*!40000 ALTER TABLE `evaluacion` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `evento`
--

DROP TABLE IF EXISTS `evento`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `evento` (
  `id_evento` int(11) NOT NULL AUTO_INCREMENT,
  `titulo` varchar(120) NOT NULL,
  `descripcion` longtext DEFAULT NULL,
  `fecha_inicio` date NOT NULL,
  `fecha_fin` date DEFAULT NULL,
  `publicado` tinyint(1) NOT NULL,
  `id_comuna` int(11) NOT NULL,
  PRIMARY KEY (`id_evento`),
  KEY `evento_id_comuna_df04bbfa_fk_comuna_id_comuna` (`id_comuna`),
  CONSTRAINT `evento_id_comuna_df04bbfa_fk_comuna_id_comuna` FOREIGN KEY (`id_comuna`) REFERENCES `comuna` (`id_comuna`),
  CONSTRAINT `chk_evento_fechas` CHECK (`fecha_fin` is null or `fecha_fin` >= `fecha_inicio`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `evento`
--

LOCK TABLES `evento` WRITE;
/*!40000 ALTER TABLE `evento` DISABLE KEYS */;
INSERT INTO `evento` VALUES
(1,'Feria costumbrista de Antuco','Comidas típicas, artesanía local y música en vivo en la plaza de Antuco.','2026-12-27','2026-12-28',1,1);
/*!40000 ALTER TABLE `evento` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `foto`
--

DROP TABLE IF EXISTS `foto`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `foto` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `imagen` varchar(255) NOT NULL,
  `texto_alternativo` varchar(200) NOT NULL,
  `orden` smallint(5) unsigned NOT NULL CHECK (`orden` >= 0),
  `es_portada` tinyint(1) NOT NULL,
  `creado_en` datetime(6) NOT NULL,
  `emprendimiento_id` bigint(20) NOT NULL,
  `modalidad_id` bigint(20) DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `foto_emprendimiento_id_01fb0bdd_fk_res_emprendimiento_id` (`emprendimiento_id`),
  KEY `foto_modalidad_id_67120183_fk_modalidad_id` (`modalidad_id`),
  CONSTRAINT `foto_emprendimiento_id_01fb0bdd_fk_res_emprendimiento_id` FOREIGN KEY (`emprendimiento_id`) REFERENCES `res_emprendimiento` (`id`),
  CONSTRAINT `foto_modalidad_id_67120183_fk_modalidad_id` FOREIGN KEY (`modalidad_id`) REFERENCES `modalidad` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=8 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `foto`
--

LOCK TABLES `foto` WRITE;
/*!40000 ALTER TABLE `foto` DISABLE KEYS */;
INSERT INTO `foto` VALUES
(1,'servicios/1/a66bdfc8b97c428b917c2d2ab19a95c2.jpg','Cabañas Bosque Nativo entre árboles',0,1,'2026-12-16 15:07:27.483503',1,NULL),
(2,'servicios/1/ddf1cf4999294508877318e1d95ce0e7.jpg','Interior Cabaña 2 personas',1,0,'2026-12-16 15:07:27.487796',1,1),
(3,'servicios/1/0e41306b73994f87bffebef44bfdbf7f.jpg','Interior Cabaña 4 personas',2,0,'2026-12-16 15:07:27.491815',1,2),
(4,'servicios/1/4c2a07c67f1b496db059d34fb35cb392.jpg','Interior Cabaña 6 personas',3,0,'2026-12-16 15:07:27.495803',1,3),
(5,'servicios/1/bc0dd9dea8e34830b25cba5ecf3cc2f9.jpg','Interior Cabaña 8 personas',4,0,'2026-12-16 15:07:27.500137',1,4),
(6,'servicios/2/44b7f5c121804b9ca12a7ce9eed88fc2.jpg','Canopy sobre el bosque de Antuco',0,1,'2026-12-16 15:07:27.619429',2,NULL),
(7,'servicios/3/be4bbb7b575f46a7ba15b17cc781f7de.jpg','Camping a orillas del río Biobío',0,1,'2026-12-16 15:07:27.746680',3,NULL);
/*!40000 ALTER TABLE `foto` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `interes`
--

DROP TABLE IF EXISTS `interes`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `interes` (
  `id_interes` int(11) NOT NULL AUTO_INCREMENT,
  `nombre` varchar(60) NOT NULL,
  PRIMARY KEY (`id_interes`),
  UNIQUE KEY `nombre` (`nombre`)
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `interes`
--

LOCK TABLES `interes` WRITE;
/*!40000 ALTER TABLE `interes` DISABLE KEYS */;
INSERT INTO `interes` VALUES
(2,'Aventura'),
(4,'Cultura local'),
(6,'Fotografía'),
(3,'Gastronomía'),
(1,'Naturaleza'),
(5,'Vida de campo');
/*!40000 ALTER TABLE `interes` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `media_emprendimiento`
--

DROP TABLE IF EXISTS `media_emprendimiento`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `media_emprendimiento` (
  `id_media` int(11) NOT NULL AUTO_INCREMENT,
  `tipo` varchar(6) NOT NULL,
  `clave_objeto` varchar(255) NOT NULL,
  `orden` smallint(5) unsigned NOT NULL CHECK (`orden` >= 0),
  `es_portada` tinyint(1) NOT NULL,
  `subido_por` varchar(15) NOT NULL,
  `fecha_subida` datetime(6) NOT NULL,
  `id_emprendimiento` int(11) NOT NULL,
  PRIMARY KEY (`id_media`),
  UNIQUE KEY `clave_objeto` (`clave_objeto`),
  KEY `media_emprendimiento_id_emprendimiento_96035e6d_fk_emprendim` (`id_emprendimiento`),
  CONSTRAINT `media_emprendimiento_id_emprendimiento_96035e6d_fk_emprendim` FOREIGN KEY (`id_emprendimiento`) REFERENCES `emprendimiento` (`id_emprendimiento`),
  CONSTRAINT `chk_media_tipo` CHECK (`tipo` in ('FOTO','VIDEO'))
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `media_emprendimiento`
--

LOCK TABLES `media_emprendimiento` WRITE;
/*!40000 ALTER TABLE `media_emprendimiento` DISABLE KEYS */;
INSERT INTO `media_emprendimiento` VALUES
(1,'FOTO','servicios/1/a66bdfc8b97c428b917c2d2ab19a95c2.jpg',0,1,'BIOTOUR','2026-12-16 15:07:27.801724',4),
(2,'FOTO','servicios/2/44b7f5c121804b9ca12a7ce9eed88fc2.jpg',0,1,'BIOTOUR','2026-12-16 15:07:27.820449',5),
(3,'FOTO','servicios/3/be4bbb7b575f46a7ba15b17cc781f7de.jpg',0,1,'BIOTOUR','2026-12-16 15:07:27.835036',6);
/*!40000 ALTER TABLE `media_emprendimiento` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `modalidad`
--

DROP TABLE IF EXISTS `modalidad`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `modalidad` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `nombre` varchar(120) NOT NULL,
  `descripcion` longtext NOT NULL,
  `caracteristicas` longtext NOT NULL,
  `precio` int(10) unsigned NOT NULL CHECK (`precio` >= 0),
  `tipo_precio` varchar(18) NOT NULL,
  `capacidad_minima` smallint(5) unsigned NOT NULL CHECK (`capacidad_minima` >= 0),
  `capacidad_maxima` smallint(5) unsigned NOT NULL CHECK (`capacidad_maxima` >= 0),
  `duracion_minutos` int(10) unsigned DEFAULT NULL CHECK (`duracion_minutos` >= 0),
  `hora_inicio` time(6) DEFAULT NULL,
  `activo` tinyint(1) NOT NULL,
  `orden` smallint(5) unsigned NOT NULL CHECK (`orden` >= 0),
  `creado_en` datetime(6) NOT NULL,
  `actualizado_en` datetime(6) NOT NULL,
  `emprendimiento_id` bigint(20) NOT NULL,
  PRIMARY KEY (`id`),
  KEY `modalidad_precio_9c1c0df9` (`precio`),
  KEY `mod_emp_activo_idx` (`emprendimiento_id`,`activo`),
  CONSTRAINT `modalidad_emprendimiento_id_b0bb2e97_fk_res_emprendimiento_id` FOREIGN KEY (`emprendimiento_id`) REFERENCES `res_emprendimiento` (`id`),
  CONSTRAINT `mod_precio_positivo` CHECK (`precio` > 0),
  CONSTRAINT `mod_capacidad_valida` CHECK (`capacidad_minima` <= `capacidad_maxima`)
) ENGINE=InnoDB AUTO_INCREMENT=13 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `modalidad`
--

LOCK TABLES `modalidad` WRITE;
/*!40000 ALTER TABLE `modalidad` DISABLE KEYS */;
INSERT INTO `modalidad` VALUES
(1,'Cabaña 2 personas','Cabaña equipada para 2 personas con cocina y terraza.','',45000,'POR_NOCHE',1,2,NULL,NULL,1,0,'2026-12-16 15:07:27.458005','2026-12-16 15:07:27.458020',1),
(2,'Cabaña 4 personas','Cabaña equipada para 4 personas con cocina y terraza.','',65000,'POR_NOCHE',1,4,NULL,NULL,1,1,'2026-12-16 15:07:27.460166','2026-12-16 15:07:27.460185',1),
(3,'Cabaña 6 personas','Cabaña equipada para 6 personas con cocina y terraza.','',85000,'POR_NOCHE',1,6,NULL,NULL,1,2,'2026-12-16 15:07:27.461507','2026-12-16 15:07:27.461521',1),
(4,'Cabaña 8 personas','Cabaña equipada para 8 personas con cocina y terraza.','',110000,'POR_NOCHE',1,8,NULL,NULL,1,3,'2026-12-16 15:07:27.462675','2026-12-16 15:07:27.462687',1),
(5,'Circuito 200 m','Recorrido de 200 metros con 4 plataformas.','',12000,'POR_PERSONA',1,10,30,'10:00:00.000000',1,0,'2026-12-16 15:07:27.609573','2026-12-16 15:07:27.609586',2),
(6,'Circuito 300 m','Recorrido de 300 metros con 6 plataformas.','',18000,'POR_PERSONA',1,10,45,'10:00:00.000000',1,1,'2026-12-16 15:07:27.611403','2026-12-16 15:07:27.611415',2),
(7,'Circuito 500 m','Recorrido de 500 metros con 10 plataformas.','',25000,'POR_PERSONA',1,10,75,'10:00:00.000000',1,2,'2026-12-16 15:07:27.612729','2026-12-16 15:07:27.612739',2),
(8,'Sitio de camping N°1','Sitio para carpa con mesa y punto de luz.','',12000,'POR_PERSONA_NOCHE',1,6,NULL,NULL,1,1,'2026-12-16 15:07:27.738011','2026-12-16 15:07:27.738029',3),
(9,'Sitio de camping N°2','Sitio para carpa con mesa y punto de luz.','',12000,'POR_PERSONA_NOCHE',1,6,NULL,NULL,1,2,'2026-12-16 15:07:27.739910','2026-12-16 15:07:27.739925',3),
(10,'Sitio de camping N°3','Sitio para carpa con mesa y punto de luz.','',12000,'POR_PERSONA_NOCHE',1,6,NULL,NULL,1,3,'2026-12-16 15:07:27.741205','2026-12-16 15:07:27.741218',3),
(11,'Cabaña para 4 personas','Dato de ejemplo para la demostración; el emprendedor lo reemplaza en su Espacio Emprendedor.','',45000,'POR_NOCHE',1,4,NULL,NULL,1,0,'2026-12-16 16:47:32.588042','2026-12-16 16:47:32.588068',5),
(12,'Cabaña para 4 personas','Dato de ejemplo para la demostración; el emprendedor lo reemplaza en su Espacio Emprendedor.','',45000,'POR_NOCHE',1,4,NULL,NULL,1,0,'2026-12-16 16:47:32.595554','2026-12-16 16:47:32.595571',4);
/*!40000 ALTER TABLE `modalidad` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `notificacion`
--

DROP TABLE IF EXISTS `notificacion`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `notificacion` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `destinatario_rol` varchar(15) NOT NULL,
  `tipo` varchar(40) NOT NULL,
  `titulo` varchar(150) NOT NULL,
  `mensaje` longtext NOT NULL,
  `enlace` varchar(255) NOT NULL,
  `datos` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL CHECK (json_valid(`datos`)),
  `leida` tinyint(1) NOT NULL,
  `creado_en` datetime(6) NOT NULL,
  `destinatario_id` int(11) DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `notif_usuario_idx` (`destinatario_id`,`leida`,`creado_en` DESC),
  KEY `notif_rol_idx` (`destinatario_rol`,`leida`,`creado_en` DESC),
  CONSTRAINT `notificacion_destinatario_id_20ab7bfa_fk_usuario_id_usuario` FOREIGN KEY (`destinatario_id`) REFERENCES `usuario` (`id_usuario`),
  CONSTRAINT `notif_con_destinatario` CHECK (`destinatario_id` is not null or `destinatario_rol` <> '')
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `notificacion`
--

LOCK TABLES `notificacion` WRITE;
/*!40000 ALTER TABLE `notificacion` DISABLE KEYS */;
/*!40000 ALTER TABLE `notificacion` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `pago_membresia`
--

DROP TABLE IF EXISTS `pago_membresia`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `pago_membresia` (
  `id_pago` int(11) NOT NULL AUTO_INCREMENT,
  `tipo` varchar(15) NOT NULL,
  `periodo` date NOT NULL,
  `monto` int(10) unsigned NOT NULL CHECK (`monto` >= 0),
  `pasarela` varchar(20) NOT NULL,
  `id_transaccion_pasarela` varchar(60) DEFAULT NULL,
  `estado` varchar(10) NOT NULL,
  `fecha_pago` datetime(6) NOT NULL,
  `id_plan` int(11) NOT NULL,
  `id_suscripcion` int(11) NOT NULL,
  PRIMARY KEY (`id_pago`),
  UNIQUE KEY `id_transaccion_pasarela` (`id_transaccion_pasarela`),
  KEY `idx_pago_estado_periodo` (`estado`,`periodo`),
  KEY `pago_membresia_id_plan_120b64fa_fk_plan_id_plan` (`id_plan`),
  KEY `pago_membresia_id_suscripcion_cd86dc06_fk_suscripci` (`id_suscripcion`),
  CONSTRAINT `pago_membresia_id_plan_120b64fa_fk_plan_id_plan` FOREIGN KEY (`id_plan`) REFERENCES `plan` (`id_plan`),
  CONSTRAINT `pago_membresia_id_suscripcion_cd86dc06_fk_suscripci` FOREIGN KEY (`id_suscripcion`) REFERENCES `suscripcion` (`id_suscripcion`),
  CONSTRAINT `chk_pago_tipo` CHECK (`tipo` in ('NUEVA','RENOVACION','CAMBIO_PLAN')),
  CONSTRAINT `chk_pago_estado` CHECK (`estado` in ('APROBADO','RECHAZADO','PENDIENTE')),
  CONSTRAINT `chk_pago_monto` CHECK (`monto` > 0)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `pago_membresia`
--

LOCK TABLES `pago_membresia` WRITE;
/*!40000 ALTER TABLE `pago_membresia` DISABLE KEYS */;
INSERT INTO `pago_membresia` VALUES
(1,'NUEVA','2026-12-01',24990,'SIMULADA','SIM-939edcf8a286','APROBADO','2026-12-14 02:55:50.999000',1,1);
/*!40000 ALTER TABLE `pago_membresia` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `pago_suscripcion`
--

DROP TABLE IF EXISTS `pago_suscripcion`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `pago_suscripcion` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `periodo_desde` date NOT NULL,
  `periodo_hasta` date NOT NULL,
  `monto` int(10) unsigned NOT NULL CHECK (`monto` >= 0),
  `fecha_pago` date NOT NULL,
  `medio` varchar(30) NOT NULL,
  `observacion` longtext NOT NULL,
  `creado_en` datetime(6) NOT NULL,
  `registrado_por_id` int(11) DEFAULT NULL,
  `suscripcion_id` bigint(20) NOT NULL,
  PRIMARY KEY (`id`),
  KEY `pago_suscripcion_registrado_por_id_97cfc024_fk_usuario_i` (`registrado_por_id`),
  KEY `pago_suscripcion_suscripcion_id_81d0165a_fk_res_suscripcion_id` (`suscripcion_id`),
  CONSTRAINT `pago_suscripcion_registrado_por_id_97cfc024_fk_usuario_i` FOREIGN KEY (`registrado_por_id`) REFERENCES `usuario` (`id_usuario`),
  CONSTRAINT `pago_suscripcion_suscripcion_id_81d0165a_fk_res_suscripcion_id` FOREIGN KEY (`suscripcion_id`) REFERENCES `res_suscripcion` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `pago_suscripcion`
--

LOCK TABLES `pago_suscripcion` WRITE;
/*!40000 ALTER TABLE `pago_suscripcion` DISABLE KEYS */;
INSERT INTO `pago_suscripcion` VALUES
(1,'2026-11-26','2026-12-26',119990,'2026-11-26','transferencia','','2026-12-16 15:07:27.747857',7,1),
(2,'2026-11-26','2026-12-26',24990,'2026-11-26','transferencia','','2026-12-16 15:07:27.750009',7,2),
(3,'2026-11-26','2026-12-26',24990,'2026-11-26','transferencia','','2026-12-16 15:07:27.752877',7,3);
/*!40000 ALTER TABLE `pago_suscripcion` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `perfil_emprendedor`
--

DROP TABLE IF EXISTS `perfil_emprendedor`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `perfil_emprendedor` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `razon_social` varchar(200) NOT NULL,
  `rut` varchar(12) NOT NULL,
  `registro_sernatur` varchar(60) NOT NULL,
  `telefono_contacto` varchar(20) NOT NULL,
  `correo_contacto` varchar(254) NOT NULL,
  `banco` longtext NOT NULL,
  `tipo_cuenta` longtext NOT NULL,
  `numero_cuenta` longtext NOT NULL,
  `titular` longtext NOT NULL,
  `rut_titular` longtext NOT NULL,
  `terminos_prestador_version` varchar(10) NOT NULL,
  `terminos_prestador_aceptados_en` datetime(6) DEFAULT NULL,
  `compromiso_calidad_aceptado_en` datetime(6) DEFAULT NULL,
  `creado_en` datetime(6) NOT NULL,
  `actualizado_en` datetime(6) NOT NULL,
  `usuario_id` int(11) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `usuario_id` (`usuario_id`),
  CONSTRAINT `perfil_emprendedor_usuario_id_cb86aa14_fk_usuario_id_usuario` FOREIGN KEY (`usuario_id`) REFERENCES `usuario` (`id_usuario`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `perfil_emprendedor`
--

LOCK TABLES `perfil_emprendedor` WRITE;
/*!40000 ALTER TABLE `perfil_emprendedor` DISABLE KEYS */;
INSERT INTO `perfil_emprendedor` VALUES
(1,'Cabañas Bosque Nativo SpA','','','+56922222222','cabanas@demo.biotour.cl','gAAAAABrIqkvnwOHkbeo2AD7XSDpJ3YQLc2Rj-_7ZTKgM-2g3BLK1mZMh6M9i-iNY2MjZ8MAxwyOpC5e87SA5ejps9xXEULWKw==','gAAAAABrIqkvi8vrL8c6Mt2wpHHLdPzcqpJBHkWmCqXTgVuASGLxrvHoSsa10cQisXmzeuo8uz28SXbMvkyDeK_JMHn_a7y6jqg5l_ERN7_XMPl0cGaQyOc=','gAAAAABrIqkvaAsu7tV0zJzSNwq6NsteXt2wKDUmZspkzmQzzAMdqblFdmKhe2rNxFc4KzS2gyXw0xnAouskTjrHRGxc4dDOwg==','gAAAAABrIqkvDZ_EAKYRPruGrDi4ygyonNNHsz4O_z_PbcgkV0kpRprYR-Fk0JkU3foY0nQbdgYAc0HIU3wSC70GtrQnbwkA5Q==','gAAAAABrIqkvjcMUNZEh7Kf9S2nbGlhVv9wk8ykUByjI9_5fNJWcF9DVKlCNnfyD22Mqb1a5eZvIKWm-pkle6120pgDxNxrkvQ==','1.0','2026-12-16 15:07:27.452496','2026-12-16 15:07:27.452496','2026-12-16 15:07:27.454305','2026-12-16 15:07:27.454311',10),
(2,'Aventura Antuco Ltda.','','','+56933333333','canopy@demo.biotour.cl','gAAAAABrIqkvb3frjiOJaMJcBZl6iPikHxvVNwibuZHY70UacIWqa5WMSe_DqpByqDebGHFwzf3AIpZxgXWb0-uEJ2Aq_FFbeQ==','gAAAAABrIqkvj-0hIvjOHxP8VsFpkybHpGT94EZeoDYgso4hdBGqkBqDN565TWGz_5hPhjjVZWTOl-wW8e8_pIC7NMP9l7fDYw7vypYpgvUhGcsRJisAtlk=','gAAAAABrIqkvCV5wnYtyouRfGKrGPxH8VApqUC1TgS7AjMY4tOoKAP141NT8_ZTtacNigucz6pfRUrJgPQmNwJ8bTasjUBLWRg==','gAAAAABrIqkviQk8LarYwcxn4OI5lfxUKjY5MCAvGIEFoXaa3FNds0P-6AHaF1Iw3Qe21zX4JJA-i5hHNY2EQLegUZbFcLru7g==','gAAAAABrIqkveyzpn--dQ7i2e1NVavnoKb3NqqVJXsKmricSkBdOKAYNeierSLOddZmOyFCVrxlXy9dXSyrq01ik6SCaxSu5Yg==','1.0','2026-12-16 15:07:27.606505','2026-12-16 15:07:27.606505','2026-12-16 15:07:27.606937','2026-12-16 15:07:27.606942',11),
(3,'Pedro Sandoval','','','+56944444444','camping@demo.biotour.cl','gAAAAABrIqkvGkYXQrF02L9vU7cBYIy0Oz-WfNNyw21X5ybpX7oGRzLpm3t6A44HDRMEmTYV-ZS2jmkzoauNtHZxJKUcpKlaBg==','gAAAAABrIqkv-pW91cvZpWkImp71QDnfTJqOsQhtkknN_u_AMuiceNyk9pm1pkHERB9H2_3VQaABX4qm22bim4nHDnarmqTWjjPjxZSLB1x_xoMs0tfOBBM=','gAAAAABrIqkvTMFGgvHOTKtghiqcFYpExm2nYUl9Ct0MUhw2wZNWW6hpySEREJdn6VSdSS-_Z7I3t-azbAiKvoKsB_3HswXcOQ==','gAAAAABrIqkvA-FjBUWgFGRGQ276n5I38VgypqnvHKJBPHOUYjcEbvm5mARSW8VN6i9QqHZZUEnh26P8Op666dWe5Es14qXhxw==','gAAAAABrIqkvqmr-EkBsITWcidlMpd3VAWw5F9oil6_o6o8CmbiKrJXm3IcR-6B9WzX3AEVs07hwuSwOUXeccjtsQ2MgQJkF7w==','1.0','2026-12-16 15:07:27.735168','2026-12-16 15:07:27.735168','2026-12-16 15:07:27.735536','2026-12-16 15:07:27.735541',12),
(4,'Rosa Muñoz','12.345.678-5','','+56 9 1234 5678','emprendedor1@correo.cl','','','','','','',NULL,NULL,'2026-12-16 15:07:28.415799','2026-12-16 15:07:28.415820',3),
(5,'Marta Fuentes','15.432.876-9','','+56 9 7654 3210','emprendedor3@correo.cl','','','','','','',NULL,NULL,'2026-12-16 15:07:28.424870','2026-12-16 15:07:28.424884',4);
/*!40000 ALTER TABLE `perfil_emprendedor` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `plan`
--

DROP TABLE IF EXISTS `plan`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `plan` (
  `id_plan` int(11) NOT NULL AUTO_INCREMENT,
  `codigo` varchar(2) NOT NULL,
  `nombre` varchar(40) NOT NULL,
  `precio_mensual` int(10) unsigned DEFAULT NULL CHECK (`precio_mensual` >= 0),
  `dias_prueba` smallint(5) unsigned NOT NULL CHECK (`dias_prueba` >= 0),
  `descripcion` longtext DEFAULT NULL,
  `activo` tinyint(1) NOT NULL,
  PRIMARY KEY (`id_plan`),
  UNIQUE KEY `codigo` (`codigo`),
  UNIQUE KEY `nombre` (`nombre`),
  CONSTRAINT `chk_plan_precio` CHECK (`precio_mensual` is null or `precio_mensual` > 0)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `plan`
--

LOCK TABLES `plan` WRITE;
/*!40000 ALTER TABLE `plan` DISABLE KEYS */;
INSERT INTO `plan` VALUES
(1,'P1','Presencia Digital',24990,15,'Perfil completo, gestión de reservas y mayor visibilidad. Sin costo de comisión.',1),
(2,'P2','Impulso BioTour',119990,15,'Todo lo del Plan 1 más un video mensual de difusión en las redes de BioTour.',1),
(3,'P3','BioTour a tu Medida',NULL,15,'Solución personalizada que se conversa con BioTour.',1);
/*!40000 ALTER TABLE `plan` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `politica_cancelacion`
--

DROP TABLE IF EXISTS `politica_cancelacion`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `politica_cancelacion` (
  `id_politica` int(11) NOT NULL AUTO_INCREMENT,
  `nombre` varchar(20) NOT NULL,
  `descripcion` longtext DEFAULT NULL,
  PRIMARY KEY (`id_politica`),
  UNIQUE KEY `nombre` (`nombre`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `politica_cancelacion`
--

LOCK TABLES `politica_cancelacion` WRITE;
/*!40000 ALTER TABLE `politica_cancelacion` DISABLE KEYS */;
INSERT INTO `politica_cancelacion` VALUES
(1,'Flexible','Mayor flexibilidad para el viajero, favoreciendo la confianza y la decisión de reserva.'),
(2,'Moderada','Equilibrio entre la flexibilidad del viajero y la planificación del prestador turístico.'),
(3,'Estricta','Mayor protección para el prestador turístico frente a cancelaciones cercanas a la fecha reservada.');
/*!40000 ALTER TABLE `politica_cancelacion` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `registro_actividad`
--

DROP TABLE IF EXISTS `registro_actividad`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `registro_actividad` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `rol` varchar(15) NOT NULL,
  `accion` varchar(60) NOT NULL,
  `entidad` varchar(40) NOT NULL,
  `entidad_id` bigint(20) unsigned DEFAULT NULL CHECK (`entidad_id` >= 0),
  `detalle` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL CHECK (json_valid(`detalle`)),
  `ip` char(39) DEFAULT NULL,
  `fecha` datetime(6) NOT NULL,
  `usuario_id` int(11) DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `registro_actividad_usuario_id_0ed607e9_fk_usuario_id_usuario` (`usuario_id`),
  KEY `actividad_accion_idx` (`accion`,`fecha` DESC),
  KEY `actividad_entidad_idx` (`entidad`,`entidad_id`),
  CONSTRAINT `registro_actividad_usuario_id_0ed607e9_fk_usuario_id_usuario` FOREIGN KEY (`usuario_id`) REFERENCES `usuario` (`id_usuario`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `registro_actividad`
--

LOCK TABLES `registro_actividad` WRITE;
/*!40000 ALTER TABLE `registro_actividad` DISABLE KEYS */;
/*!40000 ALTER TABLE `registro_actividad` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `registro_busqueda`
--

DROP TABLE IF EXISTS `registro_busqueda`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `registro_busqueda` (
  `id_busqueda` bigint(20) NOT NULL AUTO_INCREMENT,
  `intereses` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL CHECK (json_valid(`intereses`)),
  `presupuesto_max` int(10) unsigned DEFAULT NULL CHECK (`presupuesto_max` >= 0),
  `personas` smallint(5) unsigned DEFAULT NULL CHECK (`personas` >= 0),
  `cantidad_resultados` int(10) unsigned NOT NULL CHECK (`cantidad_resultados` >= 0),
  `fecha_hora` datetime(6) NOT NULL,
  `id_categoria` int(11) DEFAULT NULL,
  `id_comuna` int(11) DEFAULT NULL,
  PRIMARY KEY (`id_busqueda`),
  KEY `registro_busqueda_id_categoria_0f759de0_fk_categoria` (`id_categoria`),
  KEY `registro_busqueda_id_comuna_5dd6826a_fk_comuna_id_comuna` (`id_comuna`),
  KEY `registro_busqueda_fecha_hora_1b505068` (`fecha_hora`),
  CONSTRAINT `registro_busqueda_id_categoria_0f759de0_fk_categoria` FOREIGN KEY (`id_categoria`) REFERENCES `categoria` (`id_categoria`),
  CONSTRAINT `registro_busqueda_id_comuna_5dd6826a_fk_comuna_id_comuna` FOREIGN KEY (`id_comuna`) REFERENCES `comuna` (`id_comuna`)
) ENGINE=InnoDB AUTO_INCREMENT=15 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `registro_busqueda`
--

LOCK TABLES `registro_busqueda` WRITE;
/*!40000 ALTER TABLE `registro_busqueda` DISABLE KEYS */;
INSERT INTO `registro_busqueda` VALUES
(1,'[\"Aventura\", \"Naturaleza\"]',60000,3,0,'2026-12-13 21:50:27.530000',NULL,NULL),
(2,'[\"Aventura\", \"Naturaleza\"]',60000,3,1,'2026-12-13 22:11:01.786000',NULL,NULL),
(3,'[]',NULL,NULL,1,'2026-12-13 22:12:12.989000',1,1),
(4,'[\"Naturaleza\"]',NULL,2,1,'2026-12-14 02:54:51.411000',NULL,NULL),
(5,'[\"Naturaleza\"]',NULL,2,1,'2026-12-14 02:55:05.242000',NULL,NULL),
(6,'[\"Naturaleza\"]',NULL,2,1,'2026-12-14 02:55:13.893000',NULL,NULL),
(7,'[]',NULL,NULL,0,'2026-12-14 20:06:47.980000',NULL,NULL),
(8,'[]',NULL,NULL,1,'2026-12-14 20:26:06.595000',NULL,3),
(9,'[]',NULL,NULL,0,'2026-12-14 20:26:18.565000',NULL,NULL),
(10,'[]',NULL,NULL,1,'2026-12-14 20:26:34.032000',NULL,3),
(11,'[\"Vida de campo\"]',50000,NULL,2,'2026-12-16 16:39:54.204125',NULL,3),
(12,'[\"Vida de campo\"]',NULL,NULL,3,'2026-12-16 16:39:54.222443',NULL,NULL),
(13,'[\"Aventura\"]',NULL,NULL,1,'2026-12-16 16:39:54.227194',NULL,NULL),
(14,'[\"Vida de campo\"]',50000,2,2,'2026-12-16 16:41:37.494232',NULL,3);
/*!40000 ALTER TABLE `registro_busqueda` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `registro_visita`
--

DROP TABLE IF EXISTS `registro_visita`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `registro_visita` (
  `id_visita` bigint(20) NOT NULL AUTO_INCREMENT,
  `idioma` varchar(2) DEFAULT NULL,
  `fecha_hora` datetime(6) NOT NULL,
  `id_comuna` int(11) DEFAULT NULL,
  `id_emprendimiento` int(11) DEFAULT NULL,
  PRIMARY KEY (`id_visita`),
  KEY `registro_visita_id_comuna_831ca66e_fk_comuna_id_comuna` (`id_comuna`),
  KEY `registro_visita_id_emprendimiento_874cd7fc_fk_emprendim` (`id_emprendimiento`),
  KEY `registro_visita_fecha_hora_25d52e03` (`fecha_hora`),
  CONSTRAINT `registro_visita_id_comuna_831ca66e_fk_comuna_id_comuna` FOREIGN KEY (`id_comuna`) REFERENCES `comuna` (`id_comuna`),
  CONSTRAINT `registro_visita_id_emprendimiento_874cd7fc_fk_emprendim` FOREIGN KEY (`id_emprendimiento`) REFERENCES `emprendimiento` (`id_emprendimiento`)
) ENGINE=InnoDB AUTO_INCREMENT=19 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `registro_visita`
--

LOCK TABLES `registro_visita` WRITE;
/*!40000 ALTER TABLE `registro_visita` DISABLE KEYS */;
INSERT INTO `registro_visita` VALUES
(1,'es','2026-12-13 22:12:10.148000',1,1),
(2,'es','2026-12-14 04:53:29.130000',1,1),
(3,'es','2026-12-14 06:03:19.311000',1,1),
(4,'es','2026-12-14 19:38:48.658000',1,1),
(5,'es','2026-12-14 20:10:21.103000',1,1),
(6,'es','2026-12-14 20:26:35.078000',3,2),
(7,'es','2026-12-14 20:49:03.745000',1,3),
(8,'es','2026-12-14 20:49:27.927000',1,3),
(9,'es','2026-12-14 21:04:00.536000',1,3),
(10,'es','2026-12-14 21:05:34.872000',1,3),
(11,'es','2026-12-14 21:06:20.970000',1,3),
(12,'es','2026-12-15 01:35:28.303000',1,3),
(13,'es','2026-12-15 01:37:25.894000',1,3),
(14,'es','2026-12-15 01:37:39.449000',1,3),
(15,'es','2026-12-15 02:44:52.812000',1,1),
(16,'es','2026-12-16 15:11:14.966360',3,6),
(17,'es','2026-12-16 16:47:50.366607',1,1),
(18,'es','2026-12-16 16:48:16.519523',1,1);
/*!40000 ALTER TABLE `registro_visita` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `res_emprendimiento`
--

DROP TABLE IF EXISTS `res_emprendimiento`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `res_emprendimiento` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `nombre` varchar(150) NOT NULL,
  `descripcion` longtext NOT NULL,
  `tipo` varchar(12) NOT NULL,
  `categoria` varchar(20) NOT NULL,
  `comuna` varchar(25) NOT NULL,
  `sector` varchar(120) NOT NULL,
  `direccion_exacta` varchar(255) NOT NULL,
  `latitud` decimal(9,6) DEFAULT NULL,
  `longitud` decimal(9,6) DEFAULT NULL,
  `indicaciones_acceso` longtext NOT NULL,
  `hora_ingreso` time(6) NOT NULL,
  `hora_salida` time(6) NOT NULL,
  `incluye` longtext NOT NULL,
  `no_incluye` longtext NOT NULL,
  `restricciones` longtext NOT NULL,
  `requisitos_participacion` longtext NOT NULL,
  `condiciones_seguridad` longtext NOT NULL,
  `normas` longtext NOT NULL,
  `politica_cancelacion` varchar(10) NOT NULL,
  `accesible` tinyint(1) NOT NULL,
  `accesibilidad_detalle` longtext NOT NULL,
  `estado` varchar(24) NOT NULL,
  `calificacion_promedio` decimal(3,2) DEFAULT NULL,
  `cantidad_evaluaciones` int(10) unsigned NOT NULL CHECK (`cantidad_evaluaciones` >= 0),
  `estado_permanencia` varchar(18) NOT NULL,
  `en_seguimiento_hasta` date DEFAULT NULL,
  `precio_desde` int(10) unsigned DEFAULT NULL CHECK (`precio_desde` >= 0),
  `google_place_id` varchar(255) NOT NULL,
  `creado_en` datetime(6) NOT NULL,
  `actualizado_en` datetime(6) NOT NULL,
  `emprendedor_id` int(11) NOT NULL,
  `id_emprendimiento_portal` int(11) DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `id_emprendimiento_portal` (`id_emprendimiento_portal`),
  KEY `res_emprendimiento_categoria_6bdebc18` (`categoria`),
  KEY `res_emprendimiento_comuna_6aadb371` (`comuna`),
  KEY `res_emprendimiento_estado_e4e48407` (`estado`),
  KEY `res_emprendimiento_precio_desde_18c6c925` (`precio_desde`),
  KEY `res_emprendimiento_emprendedor_id_b88c8a56_fk_usuario_id_usuario` (`emprendedor_id`),
  KEY `emp_estado_comuna_idx` (`estado`,`comuna`),
  KEY `emp_estado_categoria_idx` (`estado`,`categoria`),
  KEY `emp_estado_calif_idx` (`estado`,`calificacion_promedio`),
  CONSTRAINT `res_emprendimiento_emprendedor_id_b88c8a56_fk_usuario_id_usuario` FOREIGN KEY (`emprendedor_id`) REFERENCES `usuario` (`id_usuario`),
  CONSTRAINT `res_emprendimiento_id_emprendimiento_po_a09699aa_fk_emprendim` FOREIGN KEY (`id_emprendimiento_portal`) REFERENCES `emprendimiento` (`id_emprendimiento`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `res_emprendimiento`
--

LOCK TABLES `res_emprendimiento` WRITE;
/*!40000 ALTER TABLE `res_emprendimiento` DISABLE KEYS */;
INSERT INTO `res_emprendimiento` VALUES
(1,'Cabañas Bosque Nativo','Complejo de cabañas rodeado de bosque nativo, a pasos del río.','ALOJAMIENTO','CABANAS','SANTA_JUANA','Sector Tanahuillín','Camino a Tanahuillín km 4,5',-37.170000,-72.940000,'Desde la plaza de Santa Juana, 4,5 km por camino de ripio.','15:00:00.000000','12:00:00.000000','Ropa de cama, toallas, leña para la estufa, estacionamiento.','Alimentación (salvo desayuno adicional).','','','','No se permiten fiestas. Silencio desde las 23:00.','MODERADA',1,'Cabaña 2p con rampa y baño adaptado.','PUBLICADO',4.67,3,'ACTIVO_DESTACADO',NULL,45000,'','2026-12-16 15:07:27.455114','2026-12-16 15:07:27.802201',10,4),
(2,'Canopy Valle de Antuco','Circuitos de canopy sobre el bosque con vista al volcán Antuco.','EXPERIENCIA','CANOPY','ANTUCO','Ruta Q-45','Ruta Q-45 km 82',NULL,NULL,'Portón verde a la derecha.','15:00:00.000000','12:00:00.000000','','','','Edad mínima 8 años. Peso máximo 110 kg.','Arnés certificado, casco y guía en cada plataforma.','','FLEXIBLE',0,'','PUBLICADO',4.50,2,'ACTIVO_DESTACADO',NULL,12000,'','2026-12-16 15:07:27.607579','2026-12-16 15:07:27.820873',11,5),
(3,'Camping Ribera del Biobío','Sitios de camping a orillas del río Biobío, con baños y quinchos.','ALOJAMIENTO','CAMPING','SANTA_BARBARA','Ribera norte','Camino Santa Bárbara–Quilaco km 3',NULL,NULL,'','15:00:00.000000','12:00:00.000000','','','','','','','ESTRICTA',0,'','PUBLICADO',NULL,0,'NUEVO',NULL,12000,'','2026-12-16 15:07:27.736086','2026-12-16 15:07:27.835376',12,6),
(4,'Refugio Volcán Antuco','Cabañas al pie del volcán','ALOJAMIENTO','HOSPEDAJE','ANTUCO','','Camino Antuco km 34',NULL,NULL,'','15:00:00.000000','12:00:00.000000','','','','','','','MODERADA',0,'','PUBLICADO',NULL,0,'NUEVO',NULL,45000,'','2026-12-16 15:07:28.416721','2026-12-16 16:47:32.598430',3,1),
(5,'Hostal Las Araucarias','Hostal familiar con 6 habitaciones y desayuno casero, a pasos del río Biobío.','ALOJAMIENTO','HOSPEDAJE','SANTA_BARBARA','','Calle Los Robles 345, Santa Bárbara',NULL,NULL,'','15:00:00.000000','12:00:00.000000','','','','','','','MODERADA',0,'','PUBLICADO',NULL,0,'NUEVO',NULL,45000,'','2026-12-16 15:07:28.426516','2026-12-16 16:47:32.591941',4,2);
/*!40000 ALTER TABLE `res_emprendimiento` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `res_plan`
--

DROP TABLE IF EXISTS `res_plan`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `res_plan` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `nombre` varchar(80) NOT NULL,
  `descripcion` longtext NOT NULL,
  `beneficios` longtext NOT NULL,
  `precio_mensual` int(10) unsigned DEFAULT NULL CHECK (`precio_mensual` >= 0),
  `activo` tinyint(1) NOT NULL,
  `orden` smallint(5) unsigned NOT NULL CHECK (`orden` >= 0),
  PRIMARY KEY (`id`),
  UNIQUE KEY `nombre` (`nombre`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `res_plan`
--

LOCK TABLES `res_plan` WRITE;
/*!40000 ALTER TABLE `res_plan` DISABLE KEYS */;
INSERT INTO `res_plan` VALUES
(1,'Presencia Digital','Tu emprendimiento visible, reservable y siempre disponible en BioTour.','Perfil completo: galería de fotos, descripción, servicios, ubicación y más.\nGestiona tus reservas: recibe, confirma y administra tus reservas desde tu calendario.\nMayor visibilidad: sé parte de la red turística de BioTour y llega a más viajeros.\nSin costo de comisión: recibe el 100 % del valor de tus reservas.',24990,1,1),
(2,'Impulso BioTour','Presencia en la plataforma + difusión mensual para atraer más reservas y visitantes.','Todo lo del Plan 1: tu perfil, gestión de reservas, calendario y 0 % de comisión.\n1 video mensual: producción y difusión de tu emprendimiento en las redes de BioTour (Instagram, Facebook, YouTube y TikTok).\nMayor alcance y reservas: aumenta tu visibilidad, genera confianza y atrae más clientes.',119990,1,2),
(3,'BioTour a tu Medida','Una solución integral, flexible y personalizada para potenciar al máximo tu emprendimiento.','Estrategia personalizada: diseñamos junto a ti un plan según tus objetivos y temporada.\nMayor producción audiovisual: más videos, reels o coberturas especiales (según tus necesidades).\nCampañas de alto impacto: difusión destacada en la plataforma y en nuestras redes.\nAcompañamiento continuo: asesoría estratégica y seguimiento para mejorar tus resultados.',NULL,1,3);
/*!40000 ALTER TABLE `res_plan` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `res_suscripcion`
--

DROP TABLE IF EXISTS `res_suscripcion`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `res_suscripcion` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `precio_acordado` int(10) unsigned NOT NULL CHECK (`precio_acordado` >= 0),
  `fecha_activacion` date NOT NULL,
  `dia_renovacion` smallint(5) unsigned NOT NULL CHECK (`dia_renovacion` >= 0),
  `proximo_vencimiento` date NOT NULL,
  `estado` varchar(24) NOT NULL,
  `renovacion_automatica` tinyint(1) NOT NULL,
  `cancelacion_solicitada_en` datetime(6) DEFAULT NULL,
  `creado_en` datetime(6) NOT NULL,
  `emprendedor_id` int(11) NOT NULL,
  `plan_id` bigint(20) NOT NULL,
  PRIMARY KEY (`id`),
  KEY `res_suscripcion_emprendedor_id_846dc7c0_fk_usuario_id_usuario` (`emprendedor_id`),
  KEY `res_suscripcion_plan_id_a6fe3022_fk_res_plan_id` (`plan_id`),
  KEY `res_suscripcion_proximo_vencimiento_6808d319` (`proximo_vencimiento`),
  KEY `res_suscripcion_estado_b2c0ffa0` (`estado`),
  CONSTRAINT `res_suscripcion_emprendedor_id_846dc7c0_fk_usuario_id_usuario` FOREIGN KEY (`emprendedor_id`) REFERENCES `usuario` (`id_usuario`),
  CONSTRAINT `res_suscripcion_plan_id_a6fe3022_fk_res_plan_id` FOREIGN KEY (`plan_id`) REFERENCES `res_plan` (`id`),
  CONSTRAINT `susc_dia_renovacion_valido` CHECK (`dia_renovacion` >= 1 and `dia_renovacion` <= 31)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `res_suscripcion`
--

LOCK TABLES `res_suscripcion` WRITE;
/*!40000 ALTER TABLE `res_suscripcion` DISABLE KEYS */;
INSERT INTO `res_suscripcion` VALUES
(1,119990,'2026-11-26',26,'2026-12-26','ACTIVA',1,NULL,'2026-12-16 15:07:27.747211',10,2),
(2,24990,'2026-11-26',26,'2026-12-26','ACTIVA',1,NULL,'2026-12-16 15:07:27.749543',11,1),
(3,24990,'2026-11-26',26,'2026-12-26','ACTIVA',1,NULL,'2026-12-16 15:07:27.752405',12,1);
/*!40000 ALTER TABLE `res_suscripcion` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `resena`
--

DROP TABLE IF EXISTS `resena`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `resena` (
  `id_resena` int(11) NOT NULL AUTO_INCREMENT,
  `id_reserva_externa` varchar(40) NOT NULL,
  `nombre_viajero` varchar(60) NOT NULL,
  `calificacion` smallint(5) unsigned NOT NULL CHECK (`calificacion` >= 0),
  `comentario` longtext NOT NULL,
  `estado` varchar(10) NOT NULL,
  `motivo_rechazo` varchar(200) DEFAULT NULL,
  `fecha_recepcion` datetime(6) NOT NULL,
  `fecha_moderacion` datetime(6) DEFAULT NULL,
  `id_admin_moderador` int(11) DEFAULT NULL,
  `id_emprendimiento` int(11) NOT NULL,
  PRIMARY KEY (`id_resena`),
  UNIQUE KEY `id_reserva_externa` (`id_reserva_externa`),
  KEY `resena_id_admin_moderador_45433de8_fk_usuario_id_usuario` (`id_admin_moderador`),
  KEY `resena_id_emprendimiento_71f2ee05_fk_emprendim` (`id_emprendimiento`),
  KEY `idx_resena_estado_fecha` (`estado`,`fecha_recepcion`),
  CONSTRAINT `resena_id_admin_moderador_45433de8_fk_usuario_id_usuario` FOREIGN KEY (`id_admin_moderador`) REFERENCES `usuario` (`id_usuario`),
  CONSTRAINT `resena_id_emprendimiento_71f2ee05_fk_emprendim` FOREIGN KEY (`id_emprendimiento`) REFERENCES `emprendimiento` (`id_emprendimiento`),
  CONSTRAINT `chk_resena_calificacion` CHECK (`calificacion` >= 1 and `calificacion` <= 5),
  CONSTRAINT `chk_resena_estado` CHECK (`estado` in ('PENDIENTE','PUBLICADA','RECHAZADA'))
) ENGINE=InnoDB AUTO_INCREMENT=14 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `resena`
--

LOCK TABLES `resena` WRITE;
/*!40000 ALTER TABLE `resena` DISABLE KEYS */;
INSERT INTO `resena` VALUES
(1,'RES-178171-1','Camila Torres',5,'Cabaña limpia y muy buena atención. Volveremos.','PUBLICADA',NULL,'2026-12-14 04:22:58.181000','2026-12-14 04:53:17.955000',1,1),
(2,'RES-178171-11','Jorge Muñoz',1,'La cabaña estaba sucia y nadie nos recibió al llegar.','PUBLICADA',NULL,'2026-12-14 04:23:09.834000','2026-12-14 19:38:31.709000',1,1),
(3,'RES-178171-12','Valentina Soto',2,'No había agua caliente y el desayuno no era lo ofrecido.','PUBLICADA',NULL,'2026-12-14 04:23:09.863000','2026-12-14 19:38:21.249000',1,1),
(4,'RES-178171-13','Matías Pérez',1,'Cancelaron nuestra actividad sin aviso y no respondieron.','PUBLICADA',NULL,'2026-12-14 04:23:09.890000','2026-12-14 19:38:11.658000',1,1),
(5,'RES-178171-20','Usuario anónimo',3,'Pésimos, unos ladrones. Escríbanme al +56 9 1234 5678 y les cuento todo.','RECHAZADA','Lenguaje ofensivo y datos personales (número de teléfono)','2026-12-14 04:52:40.859000','2026-12-14 04:53:02.078000',1,1),
(6,'RES-178171-14','Daniela Rojas',1,'Nos cobraron un servicio que no se entregó y nadie respondió los mensajes.','PUBLICADA',NULL,'2026-12-14 19:39:03.682000','2026-12-14 19:39:16.165000',1,1),
(8,'RES-11','Camila',3,'Bien, aunque el camino estaba difícil.','PENDIENTE',NULL,'2026-12-16 15:07:27.804777',NULL,NULL,4),
(9,'RES-10','Alex',5,'','PUBLICADA',NULL,'2026-12-16 15:07:27.805820','2026-12-16 15:07:27.754458',NULL,4),
(10,'RES-9','Camila',4,'Muy limpio y tranquilo.','PUBLICADA',NULL,'2026-12-16 15:07:27.807071','2026-12-16 15:07:27.754458',NULL,4),
(11,'RES-8','Alex',5,'Hermoso lugar, la tinaja fue lo mejor.','PUBLICADA',NULL,'2026-12-16 15:07:27.808170','2026-12-16 15:07:27.754458',NULL,4),
(12,'RES-13','Camila',4,'Corto pero entretenido.','PUBLICADA',NULL,'2026-12-16 15:07:27.823113','2026-12-16 15:07:27.754458',NULL,5),
(13,'RES-12','Alex',5,'Adrenalina pura y guías muy atentos.','PUBLICADA',NULL,'2026-12-16 15:07:27.824451','2026-12-16 15:07:27.754458',NULL,5);
/*!40000 ALTER TABLE `resena` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `reserva`
--

DROP TABLE IF EXISTS `reserva`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `reserva` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `codigo` varchar(20) NOT NULL,
  `fecha_inicio` date NOT NULL,
  `fecha_fin` date NOT NULL,
  `cantidad_personas` smallint(5) unsigned NOT NULL CHECK (`cantidad_personas` >= 0),
  `precio_unitario` int(10) unsigned NOT NULL CHECK (`precio_unitario` >= 0),
  `tipo_precio` varchar(18) NOT NULL,
  `politica_cancelacion` varchar(10) NOT NULL,
  `hora_inicio_servicio` time(6) NOT NULL,
  `subtotal_modalidad` int(10) unsigned NOT NULL CHECK (`subtotal_modalidad` >= 0),
  `total_adicionales` int(10) unsigned NOT NULL CHECK (`total_adicionales` >= 0),
  `total_estimado` int(10) unsigned NOT NULL CHECK (`total_estimado` >= 0),
  `mensaje_viajero` varchar(500) NOT NULL,
  `estado` varchar(20) NOT NULL,
  `motivo_rechazo` longtext NOT NULL,
  `respondida_en` datetime(6) DEFAULT NULL,
  `cancelada_en` datetime(6) DEFAULT NULL,
  `motivo_cancelacion` longtext NOT NULL,
  `porcentaje_devolucion` smallint(5) unsigned DEFAULT NULL CHECK (`porcentaje_devolucion` >= 0),
  `estado_reembolso` varchar(10) NOT NULL,
  `reembolso_marcado_en` datetime(6) DEFAULT NULL,
  `pago_recibido` tinyint(1) NOT NULL,
  `pago_recibido_en` datetime(6) DEFAULT NULL,
  `creada_en` datetime(6) NOT NULL,
  `actualizada_en` datetime(6) NOT NULL,
  `modalidad_id` bigint(20) NOT NULL,
  `viajero_id` int(11) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `codigo` (`codigo`),
  KEY `res_modalidad_estado_idx` (`modalidad_id`,`estado`),
  KEY `res_viajero_creada_idx` (`viajero_id`,`creada_en`),
  KEY `res_estado_inicio_idx` (`estado`,`fecha_inicio`),
  CONSTRAINT `reserva_modalidad_id_18635f56_fk_modalidad_id` FOREIGN KEY (`modalidad_id`) REFERENCES `modalidad` (`id`),
  CONSTRAINT `reserva_viajero_id_3deb29c4_fk_usuario_id_usuario` FOREIGN KEY (`viajero_id`) REFERENCES `usuario` (`id_usuario`),
  CONSTRAINT `res_fechas_validas` CHECK (`fecha_fin` >= `fecha_inicio`),
  CONSTRAINT `res_personas_positivas` CHECK (`cantidad_personas` >= 1),
  CONSTRAINT `res_porcentaje_valido` CHECK (`porcentaje_devolucion` is null or `porcentaje_devolucion` in (0,50,100))
) ENGINE=InnoDB AUTO_INCREMENT=15 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `reserva`
--

LOCK TABLES `reserva` WRITE;
/*!40000 ALTER TABLE `reserva` DISABLE KEYS */;
INSERT INTO `reserva` VALUES
(1,'BT-2026-001','2026-12-31','2027-01-02',4,65000,'POR_NOCHE','MODERADA','15:00:00.000000',130000,15000,145000,'Llegamos cerca de las 18:00.','PENDIENTE','',NULL,NULL,'',NULL,'NO_APLICA',NULL,0,NULL,'2026-12-16 15:07:27.760617','2026-12-16 15:07:27.760649',2,8),
(2,'BT-2026-002','2027-01-01','2027-01-03',3,65000,'POR_NOCHE','MODERADA','15:00:00.000000',130000,0,130000,'','PENDIENTE','',NULL,NULL,'',NULL,'NO_APLICA',NULL,0,NULL,'2026-12-16 15:07:27.762520','2026-12-16 15:07:27.762533',2,9),
(3,'BT-2026-003','2027-01-15','2027-01-17',2,45000,'POR_NOCHE','MODERADA','15:00:00.000000',90000,35000,125000,'','ACEPTADA','','2026-12-16 15:07:27.754458',NULL,'',NULL,'NO_APLICA',NULL,1,'2026-12-16 15:07:27.754458','2026-12-16 15:07:27.763844','2026-12-16 15:07:27.763850',1,8),
(4,'BT-2026-004','2026-12-26','2026-12-26',2,18000,'POR_PERSONA','FLEXIBLE','10:00:00.000000',36000,8000,44000,'','ACEPTADA','','2026-12-16 15:07:27.754458',NULL,'',NULL,'NO_APLICA',NULL,0,NULL,'2026-12-16 15:07:27.767383','2026-12-16 15:07:27.767390',6,9),
(5,'BT-2026-005','2027-01-05','2027-01-08',2,12000,'POR_PERSONA_NOCHE','ESTRICTA','15:00:00.000000',72000,0,72000,'','RECHAZADA','Ese fin de semana el camping está cerrado por mantención.','2026-12-16 15:07:27.754458',NULL,'',NULL,'NO_APLICA',NULL,0,NULL,'2026-12-16 15:07:27.768994','2026-12-16 15:07:27.768999',8,8),
(6,'BT-2026-006','2027-01-25','2027-01-26',2,45000,'POR_NOCHE','MODERADA','15:00:00.000000',45000,0,45000,'','CANCELADA_VIAJERO','',NULL,'2026-12-16 15:07:27.754458','',NULL,'NO_APLICA',NULL,0,NULL,'2026-12-16 15:07:27.769855','2026-12-16 15:07:27.769860',1,9),
(7,'BT-2026-007','2026-12-21','2026-12-21',3,12000,'POR_PERSONA','FLEXIBLE','10:00:00.000000',36000,0,36000,'','CANCELADA_PRESTADOR','',NULL,'2026-12-16 15:07:27.754458','Alerta meteorológica por viento.',100,'PENDIENTE',NULL,0,NULL,'2026-12-16 15:07:27.770699','2026-12-16 15:07:27.770705',5,8),
(8,'BT-2026-008','2026-11-26','2026-11-28',4,65000,'POR_NOCHE','MODERADA','15:00:00.000000',130000,0,130000,'','ACEPTADA','','2026-12-16 15:07:27.754458',NULL,'',NULL,'NO_APLICA',NULL,1,'2026-12-16 15:07:27.754458','2026-12-16 15:07:27.771686','2026-12-16 15:07:27.771690',2,8),
(9,'BT-2026-009','2026-11-06','2026-11-07',2,45000,'POR_NOCHE','MODERADA','15:00:00.000000',45000,0,45000,'','ACEPTADA','','2026-12-16 15:07:27.754458',NULL,'',NULL,'NO_APLICA',NULL,1,'2026-12-16 15:07:27.754458','2026-12-16 15:07:27.774393','2026-12-16 15:07:27.774398',1,9),
(10,'BT-2026-010','2026-10-17','2026-10-19',2,45000,'POR_NOCHE','MODERADA','15:00:00.000000',90000,0,90000,'','ACEPTADA','','2026-12-16 15:07:27.754458',NULL,'',NULL,'NO_APLICA',NULL,1,'2026-12-16 15:07:27.754458','2026-12-16 15:07:27.777068','2026-12-16 15:07:27.777073',1,8),
(11,'BT-2026-011','2026-12-08','2026-12-09',3,65000,'POR_NOCHE','MODERADA','15:00:00.000000',65000,0,65000,'','ACEPTADA','','2026-12-16 15:07:27.754458',NULL,'',NULL,'NO_APLICA',NULL,1,'2026-12-16 15:07:27.754458','2026-12-16 15:07:27.779726','2026-12-16 15:07:27.779731',2,9),
(12,'BT-2026-012','2026-12-01','2026-12-01',2,18000,'POR_PERSONA','FLEXIBLE','10:00:00.000000',36000,0,36000,'','ACEPTADA','','2026-12-16 15:07:27.754458',NULL,'',NULL,'NO_APLICA',NULL,1,'2026-12-16 15:07:27.754458','2026-12-16 15:07:27.781769','2026-12-16 15:07:27.781775',6,8),
(13,'BT-2026-013','2026-11-21','2026-11-21',2,12000,'POR_PERSONA','FLEXIBLE','10:00:00.000000',24000,0,24000,'','ACEPTADA','','2026-12-16 15:07:27.754458',NULL,'',NULL,'NO_APLICA',NULL,1,'2026-12-16 15:07:27.754458','2026-12-16 15:07:27.784146','2026-12-16 15:07:27.784152',5,9),
(14,'BT-2026-014','2026-12-13','2026-12-14',2,65000,'POR_NOCHE','MODERADA','15:00:00.000000',65000,0,65000,'','ACEPTADA','','2026-12-16 15:07:27.754458',NULL,'',NULL,'NO_APLICA',NULL,0,NULL,'2026-12-16 15:07:27.786827','2026-12-16 15:07:27.786833',2,9);
/*!40000 ALTER TABLE `reserva` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `reserva_adicional`
--

DROP TABLE IF EXISTS `reserva_adicional`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `reserva_adicional` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `cantidad` smallint(5) unsigned NOT NULL CHECK (`cantidad` >= 0),
  `precio_unitario` int(10) unsigned NOT NULL CHECK (`precio_unitario` >= 0),
  `tipo_cobro` varchar(18) NOT NULL,
  `subtotal` int(10) unsigned NOT NULL CHECK (`subtotal` >= 0),
  `adicional_id` bigint(20) NOT NULL,
  `reserva_id` bigint(20) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `resadic_uniq` (`reserva_id`,`adicional_id`),
  KEY `reserva_adicional_adicional_id_89073875_fk_servicio_adicional_id` (`adicional_id`),
  CONSTRAINT `reserva_adicional_adicional_id_89073875_fk_servicio_adicional_id` FOREIGN KEY (`adicional_id`) REFERENCES `servicio_adicional` (`id`),
  CONSTRAINT `reserva_adicional_reserva_id_f97e1a77_fk_reserva_id` FOREIGN KEY (`reserva_id`) REFERENCES `reserva` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `reserva_adicional`
--

LOCK TABLES `reserva_adicional` WRITE;
/*!40000 ALTER TABLE `reserva_adicional` DISABLE KEYS */;
INSERT INTO `reserva_adicional` VALUES
(1,1,15000,'POR_RESERVA',15000,1,1),
(2,1,15000,'POR_RESERVA',15000,1,3),
(3,1,5000,'POR_PERSONA_NOCHE',20000,2,3),
(4,1,8000,'POR_UNIDAD',8000,3,4);
/*!40000 ALTER TABLE `reserva_adicional` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `seguimiento_calidad`
--

DROP TABLE IF EXISTS `seguimiento_calidad`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `seguimiento_calidad` (
  `id_seguimiento` int(11) NOT NULL AUTO_INCREMENT,
  `calificacion_detectada` decimal(2,1) NOT NULL,
  `fecha_inicio` date NOT NULL,
  `fecha_limite` date NOT NULL,
  `estado` varchar(15) NOT NULL,
  `observacion` longtext DEFAULT NULL,
  `id_emprendimiento` int(11) NOT NULL,
  PRIMARY KEY (`id_seguimiento`),
  KEY `seguimiento_calidad_id_emprendimiento_b3d2c131_fk_emprendim` (`id_emprendimiento`),
  CONSTRAINT `seguimiento_calidad_id_emprendimiento_b3d2c131_fk_emprendim` FOREIGN KEY (`id_emprendimiento`) REFERENCES `emprendimiento` (`id_emprendimiento`),
  CONSTRAINT `chk_seguimiento_estado` CHECK (`estado` in ('EN_SEGUIMIENTO','RECUPERADO','DADO_DE_BAJA')),
  CONSTRAINT `chk_seguimiento_fechas` CHECK (`fecha_limite` >= `fecha_inicio`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `seguimiento_calidad`
--

LOCK TABLES `seguimiento_calidad` WRITE;
/*!40000 ALTER TABLE `seguimiento_calidad` DISABLE KEYS */;
INSERT INTO `seguimiento_calidad` VALUES
(1,2.0,'2026-12-14','2027-01-13','EN_SEGUIMIENTO',NULL,1);
/*!40000 ALTER TABLE `seguimiento_calidad` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `servicio_adicional`
--

DROP TABLE IF EXISTS `servicio_adicional`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `servicio_adicional` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `nombre` varchar(120) NOT NULL,
  `descripcion` longtext NOT NULL,
  `precio` int(10) unsigned NOT NULL CHECK (`precio` >= 0),
  `tipo_cobro` varchar(18) NOT NULL,
  `cantidad_maxima` smallint(5) unsigned DEFAULT NULL CHECK (`cantidad_maxima` >= 0),
  `activo` tinyint(1) NOT NULL,
  `creado_en` datetime(6) NOT NULL,
  `actualizado_en` datetime(6) NOT NULL,
  `emprendimiento_id` bigint(20) NOT NULL,
  PRIMARY KEY (`id`),
  KEY `servicio_adicional_emprendimiento_id_83103aef_fk_res_empre` (`emprendimiento_id`),
  CONSTRAINT `servicio_adicional_emprendimiento_id_83103aef_fk_res_empre` FOREIGN KEY (`emprendimiento_id`) REFERENCES `res_emprendimiento` (`id`),
  CONSTRAINT `adic_precio_positivo` CHECK (`precio` > 0)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `servicio_adicional`
--

LOCK TABLES `servicio_adicional` WRITE;
/*!40000 ALTER TABLE `servicio_adicional` DISABLE KEYS */;
INSERT INTO `servicio_adicional` VALUES
(1,'Tinaja caliente','',15000,'POR_RESERVA',NULL,1,'2026-12-16 15:07:27.463995','2026-12-16 15:07:27.464017',1),
(2,'Desayuno campestre','',5000,'POR_PERSONA_NOCHE',NULL,1,'2026-12-16 15:07:27.464453','2026-12-16 15:07:27.464461',1),
(3,'Arriendo de equipo GoPro','',8000,'POR_UNIDAD',3,1,'2026-12-16 15:07:27.613983','2026-12-16 15:07:27.613993',2);
/*!40000 ALTER TABLE `servicio_adicional` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `solicitud_afiliacion`
--

DROP TABLE IF EXISTS `solicitud_afiliacion`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `solicitud_afiliacion` (
  `id_solicitud` int(11) NOT NULL AUTO_INCREMENT,
  `situacion_tributaria` varchar(12) NOT NULL,
  `tipo_persona` varchar(10) NOT NULL,
  `rut_solicitante` varchar(12) NOT NULL,
  `nombre_responsable` varchar(100) NOT NULL,
  `nombre_emprendimiento` varchar(120) NOT NULL,
  `telefono_privado` varchar(20) NOT NULL,
  `whatsapp` varchar(20) DEFAULT NULL,
  `email_contacto` varchar(150) NOT NULL,
  `direccion_exacta` varchar(200) NOT NULL,
  `registro_sernatur` varchar(30) DEFAULT NULL,
  `descripcion_propuesta` longtext DEFAULT NULL,
  `acepta_terminos` tinyint(1) NOT NULL,
  `acepta_compromiso_calidad` tinyint(1) NOT NULL,
  `estado` varchar(12) NOT NULL,
  `modalidad_aprobada` varchar(10) DEFAULT NULL,
  `motivo_resolucion` longtext DEFAULT NULL,
  `campos_observados` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL CHECK (json_valid(`campos_observados`)),
  `fecha_postulacion` datetime(6) NOT NULL,
  `fecha_resolucion` datetime(6) DEFAULT NULL,
  `id_admin_revisor` int(11) DEFAULT NULL,
  `id_categoria` int(11) NOT NULL,
  `id_comuna` int(11) NOT NULL,
  `id_plan` int(11) NOT NULL,
  PRIMARY KEY (`id_solicitud`),
  KEY `idx_solicitud_estado_fecha` (`estado`,`fecha_postulacion`),
  KEY `solicitud_afiliacion_id_admin_revisor_7b283ad8_fk_usuario_i` (`id_admin_revisor`),
  KEY `solicitud_afiliacion_id_categoria_c6f24355_fk_categoria` (`id_categoria`),
  KEY `solicitud_afiliacion_id_comuna_d4b5921f_fk_comuna_id_comuna` (`id_comuna`),
  KEY `solicitud_afiliacion_id_plan_b0dd54b9_fk_plan_id_plan` (`id_plan`),
  CONSTRAINT `solicitud_afiliacion_id_admin_revisor_7b283ad8_fk_usuario_i` FOREIGN KEY (`id_admin_revisor`) REFERENCES `usuario` (`id_usuario`),
  CONSTRAINT `solicitud_afiliacion_id_categoria_c6f24355_fk_categoria` FOREIGN KEY (`id_categoria`) REFERENCES `categoria` (`id_categoria`),
  CONSTRAINT `solicitud_afiliacion_id_comuna_d4b5921f_fk_comuna_id_comuna` FOREIGN KEY (`id_comuna`) REFERENCES `comuna` (`id_comuna`),
  CONSTRAINT `solicitud_afiliacion_id_plan_b0dd54b9_fk_plan_id_plan` FOREIGN KEY (`id_plan`) REFERENCES `plan` (`id_plan`),
  CONSTRAINT `chk_solicitud_situacion` CHECK (`situacion_tributaria` in ('CON_INICIO','SIN_INICIO','EN_TRAMITE')),
  CONSTRAINT `chk_solicitud_tipo_persona` CHECK (`tipo_persona` in ('NATURAL','EMPRESA')),
  CONSTRAINT `chk_solicitud_estado` CHECK (`estado` in ('PENDIENTE','OBSERVADA','REENVIADA','APROBADA','RECHAZADA')),
  CONSTRAINT `chk_solicitud_modalidad` CHECK (`modalidad_aprobada` is null or `modalidad_aprobada` in ('FORMAL','INFORMAL')),
  CONSTRAINT `chk_solicitud_formal_con_inicio` CHECK (`modalidad_aprobada` <> 'FORMAL' or `modalidad_aprobada` is null or `situacion_tributaria` = 'CON_INICIO'),
  CONSTRAINT `chk_solicitud_acepta_condiciones` CHECK (`acepta_terminos` = 0x01 and `acepta_compromiso_calidad` = 0x01)
) ENGINE=InnoDB AUTO_INCREMENT=8 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `solicitud_afiliacion`
--

LOCK TABLES `solicitud_afiliacion` WRITE;
/*!40000 ALTER TABLE `solicitud_afiliacion` DISABLE KEYS */;
INSERT INTO `solicitud_afiliacion` VALUES
(1,'CON_INICIO','EMPRESA','12.345.678-5','Rosa Muñoz','Refugio Volcán Antuco','+56 9 1234 5678','+56 9 1234 5678','emprendedor1@correo.cl','Camino Antuco km 34',NULL,'Cabañas al pie del volcán',1,1,'APROBADA','FORMAL','','[]','2026-12-13 18:57:25.000000','2026-12-13 19:09:06.706000',1,1,1,1),
(2,'SIN_INICIO','NATURAL','12.345.678-5','Pedro Sandoval','Cabañas Río Laja','+56 9 8765 4321','+56 9 1234 5678','emprendedor2@correo.cl','Camino a Laguna del Laja km 12',NULL,'Cabañas familiares a orillas del río Laja',1,1,'RECHAZADA',NULL,'Las fotografías no corresponden al emprendimiento declarado','[]','2026-12-13 19:21:28.000000','2026-12-14 20:16:05.079000',1,1,1,1),
(3,'CON_INICIO','NATURAL','15.432.876-9','Marta Fuentes','Hostal Las Araucarias','+56 9 7654 3210','+56 9 7654 3210','emprendedor3@correo.cl','Calle Los Robles 345, Santa Bárbara',NULL,'Hostal familiar con 6 habitaciones y desayuno casero, a pasos del río Biobío.',1,1,'APROBADA','FORMAL',NULL,'[]','2026-12-13 21:51:57.388000','2026-12-14 20:15:42.638000',1,1,3,1),
(4,'SIN_INICIO','NATURAL','17.345.678-6','Luis Carrasco','Cabalgatas Los Robles','+56 9 8123 4567','+56 9 8123 4567','emprendedor4@correo.cl','Camino a Los Barros km 8, Antuco',NULL,'Cabalgatas guiadas por senderos del valle de Antuco, con vista al volcán.',1,1,'APROBADA','INFORMAL',NULL,'[]','2026-12-14 20:48:37.324000','2026-12-14 20:48:50.297000',1,6,1,3),
(5,'CON_INICIO','EMPRESA','SIN-RUT-1','Rosa Fuentealba','Cabañas Bosque Nativo','+56922222222',NULL,'cabanas@demo.biotour.cl','Camino a Tanahuillín km 4,5',NULL,'Ficha creada por el emprendedor desde su Espacio Emprendedor.',1,1,'APROBADA','FORMAL',NULL,'[]','2026-12-16 15:07:27.798531','2026-12-16 15:07:27.796598',NULL,1,6,1),
(6,'CON_INICIO','EMPRESA','SIN-RUT-2','Diego Muñoz','Canopy Valle de Antuco','+56933333333',NULL,'canopy@demo.biotour.cl','Ruta Q-45 km 82',NULL,'Ficha creada por el emprendedor desde su Espacio Emprendedor.',1,1,'APROBADA','FORMAL',NULL,'[]','2026-12-16 15:07:27.817186','2026-12-16 15:07:27.816036',NULL,6,1,1),
(7,'CON_INICIO','EMPRESA','SIN-RUT-3','Pedro Sandoval','Camping Ribera del Biobío','+56944444444',NULL,'camping@demo.biotour.cl','Camino Santa Bárbara–Quilaco km 3',NULL,'Ficha creada por el emprendedor desde su Espacio Emprendedor.',1,1,'APROBADA','FORMAL',NULL,'[]','2026-12-16 15:07:27.832444','2026-12-16 15:07:27.831325',NULL,1,3,1);
/*!40000 ALTER TABLE `solicitud_afiliacion` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `solicitud_cambio`
--

DROP TABLE IF EXISTS `solicitud_cambio`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `solicitud_cambio` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `tipo` varchar(20) NOT NULL,
  `datos_actuales` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`datos_actuales`)),
  `datos_nuevos` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL CHECK (json_valid(`datos_nuevos`)),
  `comentario_emprendedor` longtext NOT NULL,
  `estado` varchar(10) NOT NULL,
  `comentario_admin` longtext NOT NULL,
  `creado_en` datetime(6) NOT NULL,
  `revisado_en` datetime(6) DEFAULT NULL,
  `emprendedor_id` int(11) NOT NULL,
  `emprendimiento_id` bigint(20) DEFAULT NULL,
  `modalidad_id` bigint(20) DEFAULT NULL,
  `revisado_por_id` int(11) DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `solicitud_cambio_emprendimiento_id_c5dce2c9_fk_res_empre` (`emprendimiento_id`),
  KEY `solicitud_cambio_modalidad_id_58aca874_fk_modalidad_id` (`modalidad_id`),
  KEY `solicitud_cambio_revisado_por_id_173c0011_fk_usuario_id_usuario` (`revisado_por_id`),
  KEY `cambio_estado_idx` (`estado`,`creado_en` DESC),
  KEY `cambio_emprendedor_idx` (`emprendedor_id`,`tipo`,`estado`),
  CONSTRAINT `solicitud_cambio_emprendedor_id_08bd7b6c_fk_usuario_id_usuario` FOREIGN KEY (`emprendedor_id`) REFERENCES `usuario` (`id_usuario`),
  CONSTRAINT `solicitud_cambio_emprendimiento_id_c5dce2c9_fk_res_empre` FOREIGN KEY (`emprendimiento_id`) REFERENCES `res_emprendimiento` (`id`),
  CONSTRAINT `solicitud_cambio_modalidad_id_58aca874_fk_modalidad_id` FOREIGN KEY (`modalidad_id`) REFERENCES `modalidad` (`id`),
  CONSTRAINT `solicitud_cambio_revisado_por_id_173c0011_fk_usuario_id_usuario` FOREIGN KEY (`revisado_por_id`) REFERENCES `usuario` (`id_usuario`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `solicitud_cambio`
--

LOCK TABLES `solicitud_cambio` WRITE;
/*!40000 ALTER TABLE `solicitud_cambio` DISABLE KEYS */;
/*!40000 ALTER TABLE `solicitud_cambio` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `suscripcion`
--

DROP TABLE IF EXISTS `suscripcion`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `suscripcion` (
  `id_suscripcion` int(11) NOT NULL AUTO_INCREMENT,
  `precio_acordado` int(10) unsigned DEFAULT NULL CHECK (`precio_acordado` >= 0),
  `estado` varchar(12) NOT NULL,
  `fecha_inicio_prueba` date NOT NULL,
  `fecha_fin_prueba` date NOT NULL,
  `fecha_activacion` date DEFAULT NULL,
  `proximo_vencimiento` date DEFAULT NULL,
  `id_suscripcion_pasarela` varchar(60) DEFAULT NULL,
  `fecha_baja` date DEFAULT NULL,
  `motivo_baja` varchar(60) DEFAULT NULL,
  `id_admin_baja` int(11) DEFAULT NULL,
  `id_emprendimiento` int(11) NOT NULL,
  `id_plan` int(11) NOT NULL,
  PRIMARY KEY (`id_suscripcion`),
  UNIQUE KEY `id_emprendimiento` (`id_emprendimiento`),
  KEY `idx_suscripcion_estado_venc` (`estado`,`proximo_vencimiento`),
  KEY `suscripcion_id_admin_baja_88bd58d9_fk_usuario_id_usuario` (`id_admin_baja`),
  KEY `suscripcion_id_plan_f2896d17_fk_plan_id_plan` (`id_plan`),
  CONSTRAINT `suscripcion_id_admin_baja_88bd58d9_fk_usuario_id_usuario` FOREIGN KEY (`id_admin_baja`) REFERENCES `usuario` (`id_usuario`),
  CONSTRAINT `suscripcion_id_emprendimiento_2484d41b_fk_emprendim` FOREIGN KEY (`id_emprendimiento`) REFERENCES `emprendimiento` (`id_emprendimiento`),
  CONSTRAINT `suscripcion_id_plan_f2896d17_fk_plan_id_plan` FOREIGN KEY (`id_plan`) REFERENCES `plan` (`id_plan`),
  CONSTRAINT `chk_suscripcion_estado` CHECK (`estado` in ('EN_PRUEBA','ACTIVA','VENCIDA','OCULTA','CANCELADA')),
  CONSTRAINT `chk_suscripcion_prueba` CHECK (`fecha_fin_prueba` >= `fecha_inicio_prueba`)
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `suscripcion`
--

LOCK TABLES `suscripcion` WRITE;
/*!40000 ALTER TABLE `suscripcion` DISABLE KEYS */;
INSERT INTO `suscripcion` VALUES
(1,NULL,'ACTIVA','2026-12-13','2026-12-28','2026-12-13','2027-01-28',NULL,NULL,NULL,1,1,1),
(2,NULL,'EN_PRUEBA','2026-12-14','2026-12-29',NULL,NULL,NULL,NULL,NULL,NULL,2,1),
(3,NULL,'EN_PRUEBA','2026-12-14','2026-12-29',NULL,NULL,NULL,NULL,NULL,NULL,3,3),
(4,NULL,'ACTIVA','2026-11-26','2026-11-26','2026-11-26','2026-12-26',NULL,NULL,NULL,NULL,4,2),
(5,NULL,'ACTIVA','2026-11-26','2026-11-26','2026-11-26','2026-12-26',NULL,NULL,NULL,NULL,6,1),
(6,NULL,'ACTIVA','2026-11-26','2026-11-26','2026-11-26','2026-12-26',NULL,NULL,NULL,NULL,5,1);
/*!40000 ALTER TABLE `suscripcion` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `token_blacklist_blacklistedtoken`
--

DROP TABLE IF EXISTS `token_blacklist_blacklistedtoken`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `token_blacklist_blacklistedtoken` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `blacklisted_at` datetime(6) NOT NULL,
  `token_id` bigint(20) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `token_id` (`token_id`),
  CONSTRAINT `token_blacklist_blacklistedtoken_token_id_3cc7fe56_fk` FOREIGN KEY (`token_id`) REFERENCES `token_blacklist_outstandingtoken` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `token_blacklist_blacklistedtoken`
--

LOCK TABLES `token_blacklist_blacklistedtoken` WRITE;
/*!40000 ALTER TABLE `token_blacklist_blacklistedtoken` DISABLE KEYS */;
/*!40000 ALTER TABLE `token_blacklist_blacklistedtoken` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `token_blacklist_outstandingtoken`
--

DROP TABLE IF EXISTS `token_blacklist_outstandingtoken`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `token_blacklist_outstandingtoken` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `token` longtext NOT NULL,
  `created_at` datetime(6) DEFAULT NULL,
  `expires_at` datetime(6) NOT NULL,
  `user_id` int(11) DEFAULT NULL,
  `jti` varchar(255) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `token_blacklist_outstandingtoken_jti_hex_d9bdf6f7_uniq` (`jti`),
  KEY `token_blacklist_outs_user_id_83bc629a_fk_usuario_i` (`user_id`),
  CONSTRAINT `token_blacklist_outs_user_id_83bc629a_fk_usuario_i` FOREIGN KEY (`user_id`) REFERENCES `usuario` (`id_usuario`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `token_blacklist_outstandingtoken`
--

LOCK TABLES `token_blacklist_outstandingtoken` WRITE;
/*!40000 ALTER TABLE `token_blacklist_outstandingtoken` DISABLE KEYS */;
INSERT INTO `token_blacklist_outstandingtoken` VALUES
(4,'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJ0b2tlbl90eXBlIjoicmVmcmVzaCIsImV4cCI6MTc5NzUyNjI2MCwiaWF0IjoxNzk3NDM5ODYwLCJqdGkiOiI2ZTExNzM4N2JiOGM0Njk1YjYxOTRiMDAwNDE1MTkwNyIsInVzZXJfaWQiOiI4In0.oXvS32yA3m9-DwaM5rKQ-SqPJtAaRLIrgOtsjV2znOw','2026-12-16 16:51:00.398760','2026-12-17 16:51:00.000000',8,'6e117387bb8c4695b6194b0004151907');
/*!40000 ALTER TABLE `token_blacklist_outstandingtoken` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `tramo_cancelacion`
--

DROP TABLE IF EXISTS `tramo_cancelacion`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `tramo_cancelacion` (
  `id_tramo` int(11) NOT NULL AUTO_INCREMENT,
  `horas_antes` int(10) unsigned NOT NULL CHECK (`horas_antes` >= 0),
  `porcentaje_reembolso` smallint(5) unsigned NOT NULL CHECK (`porcentaje_reembolso` >= 0),
  `id_politica` int(11) NOT NULL,
  PRIMARY KEY (`id_tramo`),
  UNIQUE KEY `uq_tramo_politica_horas` (`id_politica`,`horas_antes`),
  CONSTRAINT `tramo_cancelacion_id_politica_b3fdae35_fk_politica_` FOREIGN KEY (`id_politica`) REFERENCES `politica_cancelacion` (`id_politica`),
  CONSTRAINT `chk_tramo_porcentaje` CHECK (`porcentaje_reembolso` >= 0 and `porcentaje_reembolso` <= 100)
) ENGINE=InnoDB AUTO_INCREMENT=9 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `tramo_cancelacion`
--

LOCK TABLES `tramo_cancelacion` WRITE;
/*!40000 ALTER TABLE `tramo_cancelacion` DISABLE KEYS */;
INSERT INTO `tramo_cancelacion` VALUES
(1,24,100,1),
(2,0,0,1),
(3,120,100,2),
(4,24,50,2),
(5,0,0,2),
(6,336,100,3),
(7,168,50,3),
(8,0,0,3);
/*!40000 ALTER TABLE `tramo_cancelacion` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `usuario`
--

DROP TABLE IF EXISTS `usuario`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `usuario` (
  `last_login` datetime(6) DEFAULT NULL,
  `id_usuario` int(11) NOT NULL AUTO_INCREMENT,
  `password_hash` varchar(255) NOT NULL,
  `nombre` varchar(100) NOT NULL,
  `email` varchar(150) NOT NULL,
  `google_id` varchar(100) DEFAULT NULL,
  `rol` varchar(15) NOT NULL,
  `correo_verificado` tinyint(1) NOT NULL,
  `idioma_preferido` varchar(2) NOT NULL,
  `acepta_terminos` tinyint(1) NOT NULL,
  `fecha_aceptacion_terminos` datetime(6) DEFAULT NULL,
  `bloqueado` tinyint(1) NOT NULL,
  `motivo_bloqueo` varchar(200) DEFAULT NULL,
  `activo` tinyint(1) NOT NULL,
  `fecha_creacion` datetime(6) NOT NULL,
  `bloqueado_en` datetime(6) DEFAULT NULL,
  `debe_cambiar_password` tinyint(1) NOT NULL,
  `declara_mayor_edad` tinyint(1) NOT NULL,
  `eliminado_en` datetime(6) DEFAULT NULL,
  `privacidad_aceptada_en` datetime(6) DEFAULT NULL,
  `telefono` varchar(20) NOT NULL,
  `terminos_aceptados_en` datetime(6) DEFAULT NULL,
  `terminos_version` varchar(10) NOT NULL,
  `ultimo_acceso` datetime(6) DEFAULT NULL,
  PRIMARY KEY (`id_usuario`),
  UNIQUE KEY `email` (`email`),
  UNIQUE KEY `google_id` (`google_id`),
  KEY `usuario_rol_7df0c658` (`rol`),
  CONSTRAINT `chk_usuario_rol` CHECK (`rol` in ('ADMINISTRADOR','EMPRENDEDOR','VIAJERO')),
  CONSTRAINT `chk_usuario_idioma` CHECK (`idioma_preferido` in ('es','en','pt'))
) ENGINE=InnoDB AUTO_INCREMENT=15 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `usuario`
--

LOCK TABLES `usuario` WRITE;
/*!40000 ALTER TABLE `usuario` DISABLE KEYS */;
INSERT INTO `usuario` VALUES
('2026-12-16 18:06:27.669942',1,'argon2$argon2id$v=19$m=102400,t=2,p=8$d0J2RUpHUnNVWTdJZ3ViTjVtWWJtOA$ceskTcXqIugUBMyygIQdCQVk21LkgIAA0O7ZxSoY74k','Administrador BioTour','admin@biotour.cl',NULL,'ADMINISTRADOR',1,'es',1,NULL,0,NULL,1,'2026-12-11 04:53:19.098000',NULL,0,0,NULL,NULL,'',NULL,'',NULL),
(NULL,2,'argon2$argon2id$v=19$m=102400,t=2,p=8$RlR5RHhUaENhWEVDdnFkZzhvZU1oaA$ibiSn2V8zbf7DmYaGyHj+r3i/b7OrDZUP/r6lxtsCfY','Rosario Rojas','viajero1@correo.cl',NULL,'VIAJERO',1,'es',1,'2026-12-12 01:01:25.769000',0,NULL,1,'2026-12-12 01:01:25.769000',NULL,0,0,NULL,NULL,'',NULL,'',NULL),
('2026-12-14 03:55:31.012000',3,'argon2$argon2id$v=19$m=102400,t=2,p=8$cDNkb01PQlJVVXhicjNkTzI3WHVZSw$GqB9B/P+7rrgolTZmLpOPA5CXTz442oN3LsknglfQKQ','Rosa Muñoz','emprendedor1@correo.cl',NULL,'EMPRENDEDOR',0,'es',1,'2026-12-13 18:57:25.000000',0,NULL,1,'2026-12-13 19:09:06.709000',NULL,0,0,NULL,NULL,'',NULL,'',NULL),
(NULL,4,'!xnoj9GB2Dv7Z1vjAz190UnGxunkxTUmBsl3bkMSA','Marta Fuentes','emprendedor3@correo.cl',NULL,'EMPRENDEDOR',0,'es',1,'2026-12-13 21:51:57.388000',0,NULL,1,'2026-12-14 20:15:42.643000',NULL,0,0,NULL,NULL,'',NULL,'',NULL),
(NULL,5,'!0EUHeCTIYOPBWqgkmwYWocrGxgWxgFk8AKcCjLho','Luis Carrasco','emprendedor4@correo.cl',NULL,'EMPRENDEDOR',0,'es',1,'2026-12-14 20:48:37.324000',0,NULL,1,'2026-12-14 20:48:50.299000',NULL,0,0,NULL,NULL,'',NULL,'',NULL),
('2026-12-14 21:06:20.908000',6,'argon2$argon2id$v=19$m=102400,t=2,p=8$cVlEcVFVcFlobEplRlpKTk1JNUlBTw$Oa7V7KJXNMAx959q/SbaT1P+Xo8DrHU+P2pbH8sKIP8','Camila Reyes','camila.viajera@correo.cl',NULL,'VIAJERO',1,'es',1,'2026-12-14 21:04:23.600000',0,NULL,1,'2026-12-14 21:04:23.600000',NULL,0,0,NULL,NULL,'',NULL,'',NULL),
(NULL,7,'argon2$argon2id$v=19$m=102400,t=2,p=8$TGpxZFEzczdqVjlmbVlJVDVCWEtObw$o/mMgvjLWtq7kUzttQlyamN9bzWHnWEVC3KPWR3rZcs','Administración BioTour','admin@demo.biotour.cl',NULL,'ADMINISTRADOR',1,'es',1,'2026-12-16 15:07:27.008845',0,NULL,1,'2026-12-16 15:07:27.008906',NULL,0,1,NULL,'2026-12-16 15:07:27.008845','','2026-12-16 15:07:27.008845','1.0',NULL),
('2026-12-16 16:51:00.224285',8,'argon2$argon2id$v=19$m=102400,t=2,p=8$RUE1VVNocEd5bVN6ZjluTERHam1TYg$sRhvOpn4vqJPvi1BBDHePCj5zDette0uMUg9xUBBrRM','Alex Valdés','alex@demo.biotour.cl',NULL,'VIAJERO',1,'es',1,'2026-12-16 15:07:27.133607',0,NULL,1,'2026-12-16 15:07:27.133690',NULL,0,1,NULL,'2026-12-16 15:07:27.133607','+56911111111','2026-12-16 15:07:27.133607','1.0',NULL),
(NULL,9,'argon2$argon2id$v=19$m=102400,t=2,p=8$MUJMTU5LdjlmSXJ3ODJXU2xXQlpyUQ$1JP6Zu5g5AcQE9YTYTFzRFg83PyXrlA41NsD3YMJvys','Camila Rojas','camila@demo.biotour.cl',NULL,'VIAJERO',1,'es',1,'2026-12-16 15:07:27.237959',0,NULL,1,'2026-12-16 15:07:27.238017',NULL,0,1,NULL,'2026-12-16 15:07:27.237959','','2026-12-16 15:07:27.237959','1.0',NULL),
(NULL,10,'argon2$argon2id$v=19$m=102400,t=2,p=8$WGVRemdEQjZOY2g1Y3VPU1RDZ0d5bA$gV0yec0t32mOnnoKM9oEZSMi5nLVRLzoyMStZ4mCZVE','Rosa Fuentealba','cabanas@demo.biotour.cl',NULL,'EMPRENDEDOR',1,'es',1,'2026-12-16 15:07:27.345092',0,NULL,1,'2026-12-16 15:07:27.345139',NULL,0,1,NULL,'2026-12-16 15:07:27.345092','','2026-12-16 15:07:27.345092','1.0',NULL),
(NULL,11,'argon2$argon2id$v=19$m=102400,t=2,p=8$QUcyQm44MWF4NGFzd3ZPYmtIb011RA$OYMJjNaJ060ZuQMIhG4zUibQ4LygP92NQC+Q+kLAyOo','Diego Muñoz','canopy@demo.biotour.cl',NULL,'EMPRENDEDOR',1,'es',1,'2026-12-16 15:07:27.500464',0,NULL,1,'2026-12-16 15:07:27.500519',NULL,0,1,NULL,'2026-12-16 15:07:27.500464','','2026-12-16 15:07:27.500464','1.0',NULL),
(NULL,12,'argon2$argon2id$v=19$m=102400,t=2,p=8$Q0U0Z2RXbFlvclVaSzVqWUNCN3Z1NQ$nhGeGHvQaDIYs6zhyrRdQN/8y8f5dC5kVVDWb+4JVN4','Pedro Sandoval','camping@demo.biotour.cl',NULL,'EMPRENDEDOR',1,'es',1,'2026-12-16 15:07:27.619714',0,NULL,1,'2026-12-16 15:07:27.619762',NULL,0,1,NULL,'2026-12-16 15:07:27.619714','','2026-12-16 15:07:27.619714','1.0',NULL);
/*!40000 ALTER TABLE `usuario` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed
