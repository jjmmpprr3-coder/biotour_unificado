-- BioTour – base completa (31 tablas + datos demo) para importar sin Django.
-- Uso:  mysql -u <usuario> -p -e 'CREATE DATABASE biotour CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci'
--       mysql -u <usuario> -p biotour < biotour_completa_con_demo.sql
-- Cuentas demo: contraseña BioTour.Demo2026 (solo desarrollo). Generado: 2026-12-16.

/*M!999999\- enable the sandbox mode */ 
-- MariaDB dump 10.20-12.3.3-MariaDB, for osx10.20 (arm64)
--
-- Host: 127.0.0.1    Database: biotour
-- ------------------------------------------------------
-- Server version	12.3.3-MariaDB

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

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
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
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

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

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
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
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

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

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `auth_group` WRITE;
/*!40000 ALTER TABLE `auth_group` DISABLE KEYS */;
/*!40000 ALTER TABLE `auth_group` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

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

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `auth_group_permissions` WRITE;
/*!40000 ALTER TABLE `auth_group_permissions` DISABLE KEYS */;
/*!40000 ALTER TABLE `auth_group_permissions` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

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
) ENGINE=InnoDB AUTO_INCREMENT=101 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `auth_permission`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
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
(29,'Can add notificacion',8,'add_notificacion'),
(30,'Can change notificacion',8,'change_notificacion'),
(31,'Can delete notificacion',8,'delete_notificacion'),
(32,'Can view notificacion',8,'view_notificacion'),
(33,'Can add registro actividad',9,'add_registroactividad'),
(34,'Can change registro actividad',9,'change_registroactividad'),
(35,'Can delete registro actividad',9,'delete_registroactividad'),
(36,'Can view registro actividad',9,'view_registroactividad'),
(37,'Can add usuario',10,'add_usuario'),
(38,'Can change usuario',10,'change_usuario'),
(39,'Can delete usuario',10,'delete_usuario'),
(40,'Can view usuario',10,'view_usuario'),
(41,'Can add perfil de emprendedor',11,'add_perfilemprendedor'),
(42,'Can change perfil de emprendedor',11,'change_perfilemprendedor'),
(43,'Can delete perfil de emprendedor',11,'delete_perfilemprendedor'),
(44,'Can view perfil de emprendedor',11,'view_perfilemprendedor'),
(45,'Can add actividad',12,'add_actividad'),
(46,'Can change actividad',12,'change_actividad'),
(47,'Can delete actividad',12,'delete_actividad'),
(48,'Can view actividad',12,'view_actividad'),
(49,'Can add disponibilidad',13,'add_disponibilidad'),
(50,'Can change disponibilidad',13,'change_disponibilidad'),
(51,'Can delete disponibilidad',13,'delete_disponibilidad'),
(52,'Can view disponibilidad',13,'view_disponibilidad'),
(53,'Can add emprendimiento',14,'add_emprendimiento'),
(54,'Can change emprendimiento',14,'change_emprendimiento'),
(55,'Can delete emprendimiento',14,'delete_emprendimiento'),
(56,'Can view emprendimiento',14,'view_emprendimiento'),
(57,'Can add foto',15,'add_foto'),
(58,'Can change foto',15,'change_foto'),
(59,'Can delete foto',15,'delete_foto'),
(60,'Can view foto',15,'view_foto'),
(61,'Can add modalidad',16,'add_modalidad'),
(62,'Can change modalidad',16,'change_modalidad'),
(63,'Can delete modalidad',16,'delete_modalidad'),
(64,'Can view modalidad',16,'view_modalidad'),
(65,'Can add servicio adicional',17,'add_servicioadicional'),
(66,'Can change servicio adicional',17,'change_servicioadicional'),
(67,'Can delete servicio adicional',17,'delete_servicioadicional'),
(68,'Can view servicio adicional',17,'view_servicioadicional'),
(69,'Can add reserva',18,'add_reserva'),
(70,'Can change reserva',18,'change_reserva'),
(71,'Can delete reserva',18,'delete_reserva'),
(72,'Can view reserva',18,'view_reserva'),
(73,'Can add reserva adicional',19,'add_reservaadicional'),
(74,'Can change reserva adicional',19,'change_reservaadicional'),
(75,'Can delete reserva adicional',19,'delete_reservaadicional'),
(76,'Can view reserva adicional',19,'view_reservaadicional'),
(77,'Can add solicitud cambio',20,'add_solicitudcambio'),
(78,'Can change solicitud cambio',20,'change_solicitudcambio'),
(79,'Can delete solicitud cambio',20,'delete_solicitudcambio'),
(80,'Can view solicitud cambio',20,'view_solicitudcambio'),
(81,'Can add evaluación',21,'add_evaluacion'),
(82,'Can change evaluación',21,'change_evaluacion'),
(83,'Can delete evaluación',21,'delete_evaluacion'),
(84,'Can view evaluación',21,'view_evaluacion'),
(85,'Can add plan',22,'add_plan'),
(86,'Can change plan',22,'change_plan'),
(87,'Can delete plan',22,'delete_plan'),
(88,'Can view plan',22,'view_plan'),
(89,'Can add suscripción',23,'add_suscripcion'),
(90,'Can change suscripción',23,'change_suscripcion'),
(91,'Can delete suscripción',23,'delete_suscripcion'),
(92,'Can view suscripción',23,'view_suscripcion'),
(93,'Can add pago suscripcion',24,'add_pagosuscripcion'),
(94,'Can change pago suscripcion',24,'change_pagosuscripcion'),
(95,'Can delete pago suscripcion',24,'delete_pagosuscripcion'),
(96,'Can view pago suscripcion',24,'view_pagosuscripcion'),
(97,'Can add calendario ics',25,'add_calendarioics'),
(98,'Can change calendario ics',25,'change_calendarioics'),
(99,'Can delete calendario ics',25,'delete_calendarioics'),
(100,'Can view calendario ics',25,'view_calendarioics');
/*!40000 ALTER TABLE `auth_permission` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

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
  CONSTRAINT `calendario_ics_emprendimiento_id_8482fd9f_fk_emprendimiento_id` FOREIGN KEY (`emprendimiento_id`) REFERENCES `emprendimiento` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `calendario_ics`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `calendario_ics` WRITE;
/*!40000 ALTER TABLE `calendario_ics` DISABLE KEYS */;
INSERT INTO `calendario_ics` VALUES
(1,'7vq8XqVHJ08dM9tlcOtSB1pKaHH4FM76OmvtMPmBhgo','2026-12-16 10:47:43.061237',NULL,1),
(2,'fIQzS7ty4eng-eOqWmvPfJVVzoVD_a9PR1Qx5n2ntrg','2026-12-16 10:47:43.062316',NULL,2),
(3,'WRrXuaMwaj2yJdzA5iFJXQ5pZ4NbvubpwXKoGW28quc','2026-12-16 10:47:43.063341',NULL,3);
/*!40000 ALTER TABLE `calendario_ics` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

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

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `disponibilidad` WRITE;
/*!40000 ALTER TABLE `disponibilidad` DISABLE KEYS */;
INSERT INTO `disponibilidad` VALUES
(1,'2027-01-15','RESERVADA','RESERVA','2026-12-16 10:47:43.068831',3,1),
(2,'2027-01-16','RESERVADA','RESERVA','2026-12-16 10:47:43.069074',3,1),
(3,'2026-12-26','RESERVADA','RESERVA','2026-12-16 10:47:43.070008',4,6),
(4,'2026-11-26','RESERVADA','RESERVA','2026-12-16 10:47:43.072234',8,2),
(5,'2026-11-27','RESERVADA','RESERVA','2026-12-16 10:47:43.072428',8,2),
(6,'2026-11-06','RESERVADA','RESERVA','2026-12-16 10:47:43.073547',9,1),
(7,'2026-10-17','RESERVADA','RESERVA','2026-12-16 10:47:43.074393',10,1),
(8,'2026-10-18','RESERVADA','RESERVA','2026-12-16 10:47:43.074546',10,1),
(9,'2026-12-08','RESERVADA','RESERVA','2026-12-16 10:47:43.075371',11,2),
(10,'2026-12-01','RESERVADA','RESERVA','2026-12-16 10:47:43.076195',12,6),
(11,'2026-11-21','RESERVADA','RESERVA','2026-12-16 10:47:43.077055',13,5),
(12,'2026-12-13','RESERVADA','RESERVA','2026-12-16 10:47:43.077804',14,2);
/*!40000 ALTER TABLE `disponibilidad` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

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
  `user_id` bigint(20) NOT NULL,
  PRIMARY KEY (`id`),
  KEY `django_admin_log_content_type_id_c4bce8eb_fk_django_co` (`content_type_id`),
  KEY `django_admin_log_user_id_c564eba6_fk_usuario_id` (`user_id`),
  CONSTRAINT `django_admin_log_content_type_id_c4bce8eb_fk_django_co` FOREIGN KEY (`content_type_id`) REFERENCES `django_content_type` (`id`),
  CONSTRAINT `django_admin_log_user_id_c564eba6_fk_usuario_id` FOREIGN KEY (`user_id`) REFERENCES `usuario` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `django_admin_log`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `django_admin_log` WRITE;
/*!40000 ALTER TABLE `django_admin_log` DISABLE KEYS */;
/*!40000 ALTER TABLE `django_admin_log` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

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
) ENGINE=InnoDB AUTO_INCREMENT=26 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `django_content_type`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `django_content_type` WRITE;
/*!40000 ALTER TABLE `django_content_type` DISABLE KEYS */;
INSERT INTO `django_content_type` VALUES
(1,'admin','logentry'),
(3,'auth','group'),
(2,'auth','permission'),
(21,'calificaciones','evaluacion'),
(12,'catalogo','actividad'),
(13,'catalogo','disponibilidad'),
(14,'catalogo','emprendimiento'),
(15,'catalogo','foto'),
(16,'catalogo','modalidad'),
(17,'catalogo','servicioadicional'),
(8,'comun','notificacion'),
(9,'comun','registroactividad'),
(4,'contenttypes','contenttype'),
(20,'emprendedor','solicitudcambio'),
(25,'integraciones','calendarioics'),
(18,'reservas','reserva'),
(19,'reservas','reservaadicional'),
(5,'sessions','session'),
(24,'suscripciones','pagosuscripcion'),
(22,'suscripciones','plan'),
(23,'suscripciones','suscripcion'),
(6,'token_blacklist','blacklistedtoken'),
(7,'token_blacklist','outstandingtoken'),
(11,'usuarios','perfilemprendedor'),
(10,'usuarios','usuario');
/*!40000 ALTER TABLE `django_content_type` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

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
) ENGINE=InnoDB AUTO_INCREMENT=44 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `django_migrations`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `django_migrations` WRITE;
/*!40000 ALTER TABLE `django_migrations` DISABLE KEYS */;
INSERT INTO `django_migrations` VALUES
(1,'contenttypes','0001_initial','2026-12-16 10:47:35.383954'),
(2,'contenttypes','0002_remove_content_type_name','2026-12-16 10:47:35.469025'),
(3,'auth','0001_initial','2026-12-16 10:47:35.744245'),
(4,'auth','0002_alter_permission_name_max_length','2026-12-16 10:47:35.794280'),
(5,'auth','0003_alter_user_email_max_length','2026-12-16 10:47:35.802915'),
(6,'auth','0004_alter_user_username_opts','2026-12-16 10:47:35.806144'),
(7,'auth','0005_alter_user_last_login_null','2026-12-16 10:47:35.809270'),
(8,'auth','0006_require_contenttypes_0002','2026-12-16 10:47:35.809849'),
(9,'auth','0007_alter_validators_add_error_messages','2026-12-16 10:47:35.818777'),
(10,'auth','0008_alter_user_username_max_length','2026-12-16 10:47:35.822049'),
(11,'auth','0009_alter_user_last_name_max_length','2026-12-16 10:47:35.824975'),
(12,'auth','0010_alter_group_name_max_length','2026-12-16 10:47:35.867094'),
(13,'auth','0011_update_proxy_permissions','2026-12-16 10:47:35.873603'),
(14,'auth','0012_alter_user_first_name_max_length','2026-12-16 10:47:35.877098'),
(15,'usuarios','0001_initial','2026-12-16 10:47:36.229282'),
(16,'admin','0001_initial','2026-12-16 10:47:36.339209'),
(17,'admin','0002_logentry_remove_auto_add','2026-12-16 10:47:36.344454'),
(18,'admin','0003_logentry_add_action_flag_choices','2026-12-16 10:47:36.349780'),
(19,'catalogo','0001_initial','2026-12-16 10:47:36.690221'),
(20,'reservas','0001_initial','2026-12-16 10:47:37.298243'),
(21,'calificaciones','0001_initial','2026-12-16 10:47:37.325301'),
(22,'calificaciones','0002_initial','2026-12-16 10:47:37.724408'),
(23,'catalogo','0002_initial','2026-12-16 10:47:38.842234'),
(24,'comun','0001_initial','2026-12-16 10:47:39.167297'),
(25,'emprendedor','0001_initial','2026-12-16 10:47:39.457281'),
(26,'integraciones','0001_initial','2026-12-16 10:47:39.735268'),
(27,'integraciones','0002_quitar_api_google','2026-12-16 10:47:40.059001'),
(28,'reservas','0002_estado_aprobada','2026-12-16 10:47:40.070091'),
(29,'sessions','0001_initial','2026-12-16 10:47:40.127967'),
(30,'suscripciones','0001_initial','2026-12-16 10:47:40.519453'),
(31,'token_blacklist','0001_initial','2026-12-16 10:47:40.683176'),
(32,'token_blacklist','0002_outstandingtoken_jti_hex','2026-12-16 10:47:40.735257'),
(33,'token_blacklist','0003_auto_20171017_2007','2026-12-16 10:47:40.754328'),
(34,'token_blacklist','0004_auto_20171017_2013','2026-12-16 10:47:40.842081'),
(35,'token_blacklist','0005_remove_outstandingtoken_jti','2026-12-16 10:47:40.897126'),
(36,'token_blacklist','0006_auto_20171017_2113','2026-12-16 10:47:40.952165'),
(37,'token_blacklist','0007_auto_20171017_2214','2026-12-16 10:47:41.194332'),
(38,'token_blacklist','0008_migrate_to_bigautofield','2026-12-16 10:47:41.457315'),
(39,'token_blacklist','0010_fix_migrate_to_bigautofield','2026-12-16 10:47:41.478198'),
(40,'token_blacklist','0011_linearizes_history','2026-12-16 10:47:41.479278'),
(41,'token_blacklist','0012_alter_outstandingtoken_user','2026-12-16 10:47:41.489446'),
(42,'token_blacklist','0013_alter_blacklistedtoken_options_and_more','2026-12-16 10:47:41.497602'),
(43,'usuarios','0002_perfilemprendedor','2026-12-16 10:47:41.561858');
/*!40000 ALTER TABLE `django_migrations` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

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

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `django_session` WRITE;
/*!40000 ALTER TABLE `django_session` DISABLE KEYS */;
/*!40000 ALTER TABLE `django_session` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `emprendimiento`
--

DROP TABLE IF EXISTS `emprendimiento`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `emprendimiento` (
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
  `emprendedor_id` bigint(20) NOT NULL,
  PRIMARY KEY (`id`),
  KEY `emprendimiento_categoria_20b4a764` (`categoria`),
  KEY `emprendimiento_comuna_28391265` (`comuna`),
  KEY `emprendimiento_estado_e99c432d` (`estado`),
  KEY `emprendimiento_precio_desde_dcb6ec6d` (`precio_desde`),
  KEY `emprendimiento_emprendedor_id_4a1c158a_fk_usuario_id` (`emprendedor_id`),
  KEY `emp_estado_comuna_idx` (`estado`,`comuna`),
  KEY `emp_estado_categoria_idx` (`estado`,`categoria`),
  KEY `emp_estado_calif_idx` (`estado`,`calificacion_promedio`),
  CONSTRAINT `emprendimiento_emprendedor_id_4a1c158a_fk_usuario_id` FOREIGN KEY (`emprendedor_id`) REFERENCES `usuario` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `emprendimiento`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `emprendimiento` WRITE;
/*!40000 ALTER TABLE `emprendimiento` DISABLE KEYS */;
INSERT INTO `emprendimiento` VALUES
(1,'Cabañas Bosque Nativo','Complejo de cabañas rodeado de bosque nativo, a pasos del río.','ALOJAMIENTO','CABANAS','SANTA_JUANA','Sector Tanahuillín','Camino a Tanahuillín km 4,5',-37.170000,-72.940000,'Desde la plaza de Santa Juana, 4,5 km por camino de ripio.','15:00:00.000000','12:00:00.000000','Ropa de cama, toallas, leña para la estufa, estacionamiento.','Alimentación (salvo desayuno adicional).','','','','No se permiten fiestas. Silencio desde las 23:00.','MODERADA',1,'Cabaña 2p con rampa y baño adaptado.','PUBLICADO',4.67,3,'ACTIVO_DESTACADO',NULL,45000,'','2026-12-16 10:47:42.669897','2026-12-16 10:47:43.078394',4),
(2,'Canopy Valle de Antuco','Circuitos de canopy sobre el bosque con vista al volcán Antuco.','EXPERIENCIA','CANOPY','ANTUCO','Ruta Q-45','Ruta Q-45 km 82',NULL,NULL,'Portón verde a la derecha.','15:00:00.000000','12:00:00.000000','','','','Edad mínima 8 años. Peso máximo 110 kg.','Arnés certificado, casco y guía en cada plataforma.','','FLEXIBLE',0,'','PUBLICADO',4.50,2,'ACTIVO_DESTACADO',NULL,12000,'','2026-12-16 10:47:42.885021','2026-12-16 10:47:43.078970',5),
(3,'Camping Ribera del Biobío','Sitios de camping a orillas del río Biobío, con baños y quinchos.','ALOJAMIENTO','CAMPING','SANTA_BARBARA','Ribera norte','Camino Santa Bárbara–Quilaco km 3',NULL,NULL,'','15:00:00.000000','12:00:00.000000','','','','','','','ESTRICTA',0,'','PUBLICADO',NULL,0,'NUEVO',NULL,12000,'','2026-12-16 10:47:43.050954','2026-12-16 10:47:43.079468',6);
/*!40000 ALTER TABLE `emprendimiento` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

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
  CONSTRAINT `emprendimiento_activ_emprendimiento_id_8f40a0ba_fk_emprendim` FOREIGN KEY (`emprendimiento_id`) REFERENCES `emprendimiento` (`id`),
  CONSTRAINT `emprendimiento_actividad_actividad_id_d6de5f56_fk_actividad_id` FOREIGN KEY (`actividad_id`) REFERENCES `actividad` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=9 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `emprendimiento_actividad`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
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
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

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
  `moderada_por_id` bigint(20) DEFAULT NULL,
  `reserva_id` bigint(20) NOT NULL,
  `viajero_id` bigint(20) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `reserva_id` (`reserva_id`),
  KEY `evaluacion_moderada_por_id_055b0e1f_fk_usuario_id` (`moderada_por_id`),
  KEY `evaluacion_viajero_id_db2e4fe2_fk_usuario_id` (`viajero_id`),
  KEY `eval_emp_estado_idx` (`emprendimiento_id`,`estado_moderacion`),
  KEY `eval_estado_creada_idx` (`estado_moderacion`,`creada_en`),
  CONSTRAINT `evaluacion_emprendimiento_id_6b181360_fk_emprendimiento_id` FOREIGN KEY (`emprendimiento_id`) REFERENCES `emprendimiento` (`id`),
  CONSTRAINT `evaluacion_moderada_por_id_055b0e1f_fk_usuario_id` FOREIGN KEY (`moderada_por_id`) REFERENCES `usuario` (`id`),
  CONSTRAINT `evaluacion_reserva_id_ac8f6a4b_fk_reserva_id` FOREIGN KEY (`reserva_id`) REFERENCES `reserva` (`id`),
  CONSTRAINT `evaluacion_viajero_id_db2e4fe2_fk_usuario_id` FOREIGN KEY (`viajero_id`) REFERENCES `usuario` (`id`),
  CONSTRAINT `eval_general_1_5` CHECK (`calificacion_general` >= 1 and `calificacion_general` <= 5)
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `evaluacion`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `evaluacion` WRITE;
/*!40000 ALTER TABLE `evaluacion` DISABLE KEYS */;
INSERT INTO `evaluacion` VALUES
(1,5,5,4,5,NULL,NULL,'Hermoso lugar, la tinaja fue lo mejor.','PUBLICADA','','2026-12-16 10:47:43.063625',0,'¡Gracias por visitarnos, Alex!','PUBLICADA',NULL,0,'',NULL,'2026-12-16 10:47:43.072680',1,NULL,8,2),
(2,4,4,3,4,NULL,NULL,'Muy limpio y tranquilo.','PUBLICADA','','2026-12-16 10:47:43.063625',0,'','',NULL,0,'',NULL,'2026-12-16 10:47:43.073728',1,NULL,9,3),
(3,5,5,4,5,NULL,NULL,'','PUBLICADA','','2026-12-16 10:47:43.063625',0,'','',NULL,0,'',NULL,'2026-12-16 10:47:43.074721',1,NULL,10,2),
(4,3,3,2,3,NULL,NULL,'Bien, aunque el camino estaba difícil.','PENDIENTE','',NULL,0,'','',NULL,0,'',NULL,'2026-12-16 10:47:43.075545',1,NULL,11,3),
(5,5,5,4,5,NULL,NULL,'Adrenalina pura y guías muy atentos.','PUBLICADA','','2026-12-16 10:47:43.063625',0,'','',NULL,0,'',NULL,'2026-12-16 10:47:43.076370',2,NULL,12,2),
(6,4,4,3,4,NULL,NULL,'Corto pero entretenido.','PUBLICADA','','2026-12-16 10:47:43.063625',0,'','',NULL,0,'',NULL,'2026-12-16 10:47:43.077230',2,NULL,13,3);
/*!40000 ALTER TABLE `evaluacion` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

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
  KEY `foto_emprendimiento_id_01fb0bdd_fk_emprendimiento_id` (`emprendimiento_id`),
  KEY `foto_modalidad_id_67120183_fk_modalidad_id` (`modalidad_id`),
  CONSTRAINT `foto_emprendimiento_id_01fb0bdd_fk_emprendimiento_id` FOREIGN KEY (`emprendimiento_id`) REFERENCES `emprendimiento` (`id`),
  CONSTRAINT `foto_modalidad_id_67120183_fk_modalidad_id` FOREIGN KEY (`modalidad_id`) REFERENCES `modalidad` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=8 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `foto`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `foto` WRITE;
/*!40000 ALTER TABLE `foto` DISABLE KEYS */;
INSERT INTO `foto` VALUES
(1,'servicios/1/484d1d5931d04e9d936ee74dd3e3db66.jpg','Cabañas Bosque Nativo entre árboles',0,1,'2026-12-16 10:47:42.716483',1,NULL),
(2,'servicios/1/ee7dc3bce2434d228bd8edec0aed747c.jpg','Interior Cabaña 2 personas',1,0,'2026-12-16 10:47:42.719011',1,1),
(3,'servicios/1/c1aea5adc74240199f3889016653cb66.jpg','Interior Cabaña 4 personas',2,0,'2026-12-16 10:47:42.721303',1,2),
(4,'servicios/1/bf1f9a62cba5434d9bfbc382041a1635.jpg','Interior Cabaña 6 personas',3,0,'2026-12-16 10:47:42.723252',1,3),
(5,'servicios/1/9cfe924c707d4a4bb7fdd35439d7f983.jpg','Interior Cabaña 8 personas',4,0,'2026-12-16 10:47:42.725150',1,4),
(6,'servicios/2/abe09b5c053147b2b70096c33f977da1.jpg','Canopy sobre el bosque de Antuco',0,1,'2026-12-16 10:47:42.892126',2,NULL),
(7,'servicios/3/e13da58593ca444da0d1032cea5a3eca.jpg','Camping a orillas del río Biobío',0,1,'2026-12-16 10:47:43.059840',3,NULL);
/*!40000 ALTER TABLE `foto` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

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
  CONSTRAINT `modalidad_emprendimiento_id_b0bb2e97_fk_emprendimiento_id` FOREIGN KEY (`emprendimiento_id`) REFERENCES `emprendimiento` (`id`),
  CONSTRAINT `mod_precio_positivo` CHECK (`precio` > 0),
  CONSTRAINT `mod_capacidad_valida` CHECK (`capacidad_minima` <= `capacidad_maxima`)
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `modalidad`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `modalidad` WRITE;
/*!40000 ALTER TABLE `modalidad` DISABLE KEYS */;
INSERT INTO `modalidad` VALUES
(1,'Cabaña 2 personas','Cabaña equipada para 2 personas con cocina y terraza.','',45000,'POR_NOCHE',1,2,NULL,NULL,1,0,'2026-12-16 10:47:42.671857','2026-12-16 10:47:42.671862',1),
(2,'Cabaña 4 personas','Cabaña equipada para 4 personas con cocina y terraza.','',65000,'POR_NOCHE',1,4,NULL,NULL,1,1,'2026-12-16 10:47:42.674431','2026-12-16 10:47:42.674435',1),
(3,'Cabaña 6 personas','Cabaña equipada para 6 personas con cocina y terraza.','',85000,'POR_NOCHE',1,6,NULL,NULL,1,2,'2026-12-16 10:47:42.675407','2026-12-16 10:47:42.675410',1),
(4,'Cabaña 8 personas','Cabaña equipada para 8 personas con cocina y terraza.','',110000,'POR_NOCHE',1,8,NULL,NULL,1,3,'2026-12-16 10:47:42.676209','2026-12-16 10:47:42.676212',1),
(5,'Circuito 200 m','Recorrido de 200 metros con 4 plataformas.','',12000,'POR_PERSONA',1,10,30,'10:00:00.000000',1,0,'2026-12-16 10:47:42.886315','2026-12-16 10:47:42.886318',2),
(6,'Circuito 300 m','Recorrido de 300 metros con 6 plataformas.','',18000,'POR_PERSONA',1,10,45,'10:00:00.000000',1,1,'2026-12-16 10:47:42.887376','2026-12-16 10:47:42.887380',2),
(7,'Circuito 500 m','Recorrido de 500 metros con 10 plataformas.','',25000,'POR_PERSONA',1,10,75,'10:00:00.000000',1,2,'2026-12-16 10:47:42.888276','2026-12-16 10:47:42.888279',2),
(8,'Sitio de camping N°1','Sitio para carpa con mesa y punto de luz.','',12000,'POR_PERSONA_NOCHE',1,6,NULL,NULL,1,1,'2026-12-16 10:47:43.052175','2026-12-16 10:47:43.052178',3),
(9,'Sitio de camping N°2','Sitio para carpa con mesa y punto de luz.','',12000,'POR_PERSONA_NOCHE',1,6,NULL,NULL,1,2,'2026-12-16 10:47:43.053223','2026-12-16 10:47:43.053228',3),
(10,'Sitio de camping N°3','Sitio para carpa con mesa y punto de luz.','',12000,'POR_PERSONA_NOCHE',1,6,NULL,NULL,1,3,'2026-12-16 10:47:43.054081','2026-12-16 10:47:43.054085',3);
/*!40000 ALTER TABLE `modalidad` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `notificacion`
--

DROP TABLE IF EXISTS `notificacion`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `notificacion` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `destinatario_rol` varchar(12) NOT NULL,
  `tipo` varchar(40) NOT NULL,
  `titulo` varchar(150) NOT NULL,
  `mensaje` longtext NOT NULL,
  `enlace` varchar(255) NOT NULL,
  `datos` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL CHECK (json_valid(`datos`)),
  `leida` tinyint(1) NOT NULL,
  `creado_en` datetime(6) NOT NULL,
  `destinatario_id` bigint(20) DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `notif_usuario_idx` (`destinatario_id`,`leida`,`creado_en` DESC),
  KEY `notif_rol_idx` (`destinatario_rol`,`leida`,`creado_en` DESC),
  CONSTRAINT `notificacion_destinatario_id_20ab7bfa_fk_usuario_id` FOREIGN KEY (`destinatario_id`) REFERENCES `usuario` (`id`),
  CONSTRAINT `notif_con_destinatario` CHECK (`destinatario_id` is not null or `destinatario_rol` <> '')
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `notificacion`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `notificacion` WRITE;
/*!40000 ALTER TABLE `notificacion` DISABLE KEYS */;
/*!40000 ALTER TABLE `notificacion` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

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
  `registrado_por_id` bigint(20) DEFAULT NULL,
  `suscripcion_id` bigint(20) NOT NULL,
  PRIMARY KEY (`id`),
  KEY `pago_suscripcion_registrado_por_id_97cfc024_fk_usuario_id` (`registrado_por_id`),
  KEY `pago_suscripcion_suscripcion_id_81d0165a_fk_suscripcion_id` (`suscripcion_id`),
  CONSTRAINT `pago_suscripcion_registrado_por_id_97cfc024_fk_usuario_id` FOREIGN KEY (`registrado_por_id`) REFERENCES `usuario` (`id`),
  CONSTRAINT `pago_suscripcion_suscripcion_id_81d0165a_fk_suscripcion_id` FOREIGN KEY (`suscripcion_id`) REFERENCES `suscripcion` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `pago_suscripcion`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `pago_suscripcion` WRITE;
/*!40000 ALTER TABLE `pago_suscripcion` DISABLE KEYS */;
INSERT INTO `pago_suscripcion` VALUES
(1,'2026-11-26','2026-12-26',119990,'2026-11-26','transferencia','','2026-12-16 10:47:43.060484',1,1),
(2,'2026-11-26','2026-12-26',24990,'2026-11-26','transferencia','','2026-12-16 10:47:43.061776',1,2),
(3,'2026-11-26','2026-12-26',24990,'2026-11-26','transferencia','','2026-12-16 10:47:43.062831',1,3);
/*!40000 ALTER TABLE `pago_suscripcion` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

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
  `usuario_id` bigint(20) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `usuario_id` (`usuario_id`),
  CONSTRAINT `perfil_emprendedor_usuario_id_cb86aa14_fk_usuario_id` FOREIGN KEY (`usuario_id`) REFERENCES `usuario` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `perfil_emprendedor`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `perfil_emprendedor` WRITE;
/*!40000 ALTER TABLE `perfil_emprendedor` DISABLE KEYS */;
INSERT INTO `perfil_emprendedor` VALUES
(1,'Cabañas Bosque Nativo SpA','','','+56922222222','cabanas@demo.biotour.cl','gAAAAABrImxOImJ3boQIw1XfJ5JlnBd5yMPljjNrFisk3mJ5-EbomLBtghwARarTU0lMoATheiWoOBnCyzCTcE0Uwu3hWQP8Ug==','gAAAAABrImxOnDS8KePcJocvjP-ALwxPtMHwWKDLcKLyZySmsA0iVOsFLMmb9XVa9e9aVHbpgNz66Fe2s_kV-5fQQA3n2EIHi7zHt7rHFqdmffhrHsXjYXo=','gAAAAABrImxOfxuqy3jgm7Ap9UV5gfvnyU5QgI_69PYH-_Ry-hdXTNtZBSqiLMDAbeftjH7t1F6LH1DbuGQqqA7DRobKeYN06Q==','gAAAAABrImxOUrkzRH7zJ8WtUFgRHUZg49Hfb1NcwB7UF9SovJ4sGo0SPfeVRA-6mEzlnIH2ZPNZxBYOwm2A86Q7I2I5B5MO3Q==','gAAAAABrImxOjaLYUDUJ_4DebZ-3iWa5iueBVL20RWQOLsULSYn1ovLKab51XoPGEN8xePkyisBl171gChyxXl3fUB8VF3NLJw==','1.0','2026-12-16 10:47:42.660976','2026-12-16 10:47:42.660976','2026-12-16 10:47:42.668411','2026-12-16 10:47:42.668414',4),
(2,'Aventura Antuco Ltda.','','','+56933333333','canopy@demo.biotour.cl','gAAAAABrImxOjZVOStDAglHVTKh-xV24BDWRtOjQn4RaoGd7OqXg9CFg3Uk9RS72Fzv1rrPemtESAsYOvS3MtvIweGmhcC5_lw==','gAAAAABrImxOR7aUb_J9zB13wKohgZhML9DPBqT0g31VgGhUkJwCp_sRh3UN9wkP69nFCkULssi3Wn2kHo20yV6PqX-h-pSDVA7komieBceXBcC7KKOoaeU=','gAAAAABrImxO7mdyUX8n_hymCO_B6TwHk4RZESwcHja_jL96p3d8rIjXVp-pT6cbPooxwz1JlC6FiWHDC0elrv62ETxqowqMog==','gAAAAABrImxOZ5ykrxXK4bQ8R1wCgZ27PCWLpXELHP3LexAsT1Odd8baOy-cwMXuQYfiRmLKTe6vh2EkZVy-TX3rjAV6Z9AMWQ==','gAAAAABrImxOSqEovCrZ1z7ZPKIVhYTGebIQRSem4yJSJ51H8sKCWxVAqnXCrqcUGhGvodBsyfbZK4ruuiCur8C2nSK3TzQFBA==','1.0','2026-12-16 10:47:42.884461','2026-12-16 10:47:42.884461','2026-12-16 10:47:42.884621','2026-12-16 10:47:42.884624',5),
(3,'Pedro Sandoval','','','+56944444444','camping@demo.biotour.cl','gAAAAABrImxPo4wu9nxwHK5IvcHgSr6ouyL8Piba9aAohsxEV6abRnoRTD8XCK9gCTmFbV1eT3bqJEy3axJO1W49aiE0JkT5nQ==','gAAAAABrImxPiWAcwQt9rMXZ-Zj-MRIb7vs9-3ajCaZWfaDbe5IVcVvl3C7pf6C8Qvpo3sphvLyOvLWMpOQh0lTFPU4MqjYe9O9s2x--63DFyUaPAKkJkLg=','gAAAAABrImxPs_vHT3oH4zG5BAYWItZEUcHObm9SvVB1BH65jM3KcKtjlPynQ612YHxwZfc4lgw-JZpf7OHvuOTi3zP0obDaVg==','gAAAAABrImxPSluo_hsD2CCAJ9lTykLD7u-AtjL6PiH3gpG9Z4zusjtPvEUzrSENdFq04puUrhZULZnGPW8IzpOh6Pl5hHeXnw==','gAAAAABrImxPrT86pT9IJaRSq4zYvLiHi3QU7x1TwWtH8VAcHVNPetlAm4a0hk1sJUlHoH0nC-t2ptxO1NstjsDcfOEB_jaZXQ==','1.0','2026-12-16 10:47:43.050496','2026-12-16 10:47:43.050496','2026-12-16 10:47:43.050592','2026-12-16 10:47:43.050594',6);
/*!40000 ALTER TABLE `perfil_emprendedor` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `plan`
--

DROP TABLE IF EXISTS `plan`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `plan` (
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
-- Dumping data for table `plan`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `plan` WRITE;
/*!40000 ALTER TABLE `plan` DISABLE KEYS */;
INSERT INTO `plan` VALUES
(1,'Presencia Digital','Tu emprendimiento visible, reservable y siempre disponible en BioTour.','Perfil completo: galería de fotos, descripción, servicios, ubicación y más.\nGestiona tus reservas: recibe, confirma y administra tus reservas desde tu calendario.\nMayor visibilidad: sé parte de la red turística de BioTour y llega a más viajeros.\nSin costo de comisión: recibe el 100 % del valor de tus reservas.',24990,1,1),
(2,'Impulso BioTour','Presencia en la plataforma + difusión mensual para atraer más reservas y visitantes.','Todo lo del Plan 1: tu perfil, gestión de reservas, calendario y 0 % de comisión.\n1 video mensual: producción y difusión de tu emprendimiento en las redes de BioTour (Instagram, Facebook, YouTube y TikTok).\nMayor alcance y reservas: aumenta tu visibilidad, genera confianza y atrae más clientes.',119990,1,2),
(3,'BioTour a tu Medida','Una solución integral, flexible y personalizada para potenciar al máximo tu emprendimiento.','Estrategia personalizada: diseñamos junto a ti un plan según tus objetivos y temporada.\nMayor producción audiovisual: más videos, reels o coberturas especiales (según tus necesidades).\nCampañas de alto impacto: difusión destacada en la plataforma y en nuestras redes.\nAcompañamiento continuo: asesoría estratégica y seguimiento para mejorar tus resultados.',NULL,1,3);
/*!40000 ALTER TABLE `plan` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `registro_actividad`
--

DROP TABLE IF EXISTS `registro_actividad`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `registro_actividad` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `rol` varchar(12) NOT NULL,
  `accion` varchar(60) NOT NULL,
  `entidad` varchar(40) NOT NULL,
  `entidad_id` bigint(20) unsigned DEFAULT NULL CHECK (`entidad_id` >= 0),
  `detalle` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL CHECK (json_valid(`detalle`)),
  `ip` char(39) DEFAULT NULL,
  `fecha` datetime(6) NOT NULL,
  `usuario_id` bigint(20) DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `registro_actividad_usuario_id_0ed607e9_fk_usuario_id` (`usuario_id`),
  KEY `actividad_accion_idx` (`accion`,`fecha` DESC),
  KEY `actividad_entidad_idx` (`entidad`,`entidad_id`),
  CONSTRAINT `registro_actividad_usuario_id_0ed607e9_fk_usuario_id` FOREIGN KEY (`usuario_id`) REFERENCES `usuario` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `registro_actividad`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `registro_actividad` WRITE;
/*!40000 ALTER TABLE `registro_actividad` DISABLE KEYS */;
/*!40000 ALTER TABLE `registro_actividad` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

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
  `viajero_id` bigint(20) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `codigo` (`codigo`),
  KEY `res_modalidad_estado_idx` (`modalidad_id`,`estado`),
  KEY `res_viajero_creada_idx` (`viajero_id`,`creada_en`),
  KEY `res_estado_inicio_idx` (`estado`,`fecha_inicio`),
  CONSTRAINT `reserva_modalidad_id_18635f56_fk_modalidad_id` FOREIGN KEY (`modalidad_id`) REFERENCES `modalidad` (`id`),
  CONSTRAINT `reserva_viajero_id_3deb29c4_fk_usuario_id` FOREIGN KEY (`viajero_id`) REFERENCES `usuario` (`id`),
  CONSTRAINT `res_fechas_validas` CHECK (`fecha_fin` >= `fecha_inicio`),
  CONSTRAINT `res_personas_positivas` CHECK (`cantidad_personas` >= 1),
  CONSTRAINT `res_porcentaje_valido` CHECK (`porcentaje_devolucion` is null or `porcentaje_devolucion` in (0,50,100))
) ENGINE=InnoDB AUTO_INCREMENT=15 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `reserva`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `reserva` WRITE;
/*!40000 ALTER TABLE `reserva` DISABLE KEYS */;
INSERT INTO `reserva` VALUES
(1,'BT-2026-001','2026-12-31','2027-01-02',4,65000,'POR_NOCHE','MODERADA','15:00:00.000000',130000,15000,145000,'Llegamos cerca de las 18:00.','PENDIENTE','',NULL,NULL,'',NULL,'NO_APLICA',NULL,0,NULL,'2026-12-16 10:47:43.066711','2026-12-16 10:47:43.066715',2,2),
(2,'BT-2026-002','2027-01-01','2027-01-03',3,65000,'POR_NOCHE','MODERADA','15:00:00.000000',130000,0,130000,'','PENDIENTE','',NULL,NULL,'',NULL,'NO_APLICA',NULL,0,NULL,'2026-12-16 10:47:43.067580','2026-12-16 10:47:43.067583',2,3),
(3,'BT-2026-003','2027-01-15','2027-01-17',2,45000,'POR_NOCHE','MODERADA','15:00:00.000000',90000,35000,125000,'','ACEPTADA','','2026-12-16 10:47:43.063625',NULL,'',NULL,'NO_APLICA',NULL,1,'2026-12-16 10:47:43.063625','2026-12-16 10:47:43.068159','2026-12-16 10:47:43.068162',1,2),
(4,'BT-2026-004','2026-12-26','2026-12-26',2,18000,'POR_PERSONA','FLEXIBLE','10:00:00.000000',36000,8000,44000,'','ACEPTADA','','2026-12-16 10:47:43.063625',NULL,'',NULL,'NO_APLICA',NULL,0,NULL,'2026-12-16 10:47:43.069544','2026-12-16 10:47:43.069547',6,3),
(5,'BT-2026-005','2027-01-05','2027-01-08',2,12000,'POR_PERSONA_NOCHE','ESTRICTA','15:00:00.000000',72000,0,72000,'','RECHAZADA','Ese fin de semana el camping está cerrado por mantención.','2026-12-16 10:47:43.063625',NULL,'',NULL,'NO_APLICA',NULL,0,NULL,'2026-12-16 10:47:43.070488','2026-12-16 10:47:43.070491',8,2),
(6,'BT-2026-006','2027-01-25','2027-01-26',2,45000,'POR_NOCHE','MODERADA','15:00:00.000000',45000,0,45000,'','CANCELADA_VIAJERO','',NULL,'2026-12-16 10:47:43.063625','',NULL,'NO_APLICA',NULL,0,NULL,'2026-12-16 10:47:43.070936','2026-12-16 10:47:43.070939',1,3),
(7,'BT-2026-007','2026-12-21','2026-12-21',3,12000,'POR_PERSONA','FLEXIBLE','10:00:00.000000',36000,0,36000,'','CANCELADA_PRESTADOR','',NULL,'2026-12-16 10:47:43.063625','Alerta meteorológica por viento.',100,'PENDIENTE',NULL,0,NULL,'2026-12-16 10:47:43.071317','2026-12-16 10:47:43.071320',5,2),
(8,'BT-2026-008','2026-11-26','2026-11-28',4,65000,'POR_NOCHE','MODERADA','15:00:00.000000',130000,0,130000,'','ACEPTADA','','2026-12-16 10:47:43.063625',NULL,'',NULL,'NO_APLICA',NULL,1,'2026-12-16 10:47:43.063625','2026-12-16 10:47:43.071943','2026-12-16 10:47:43.071945',2,2),
(9,'BT-2026-009','2026-11-06','2026-11-07',2,45000,'POR_NOCHE','MODERADA','15:00:00.000000',45000,0,45000,'','ACEPTADA','','2026-12-16 10:47:43.063625',NULL,'',NULL,'NO_APLICA',NULL,1,'2026-12-16 10:47:43.063625','2026-12-16 10:47:43.073308','2026-12-16 10:47:43.073311',1,3),
(10,'BT-2026-010','2026-10-17','2026-10-19',2,45000,'POR_NOCHE','MODERADA','15:00:00.000000',90000,0,90000,'','ACEPTADA','','2026-12-16 10:47:43.063625',NULL,'',NULL,'NO_APLICA',NULL,1,'2026-12-16 10:47:43.063625','2026-12-16 10:47:43.074175','2026-12-16 10:47:43.074177',1,2),
(11,'BT-2026-011','2026-12-08','2026-12-09',3,65000,'POR_NOCHE','MODERADA','15:00:00.000000',65000,0,65000,'','ACEPTADA','','2026-12-16 10:47:43.063625',NULL,'',NULL,'NO_APLICA',NULL,1,'2026-12-16 10:47:43.063625','2026-12-16 10:47:43.075152','2026-12-16 10:47:43.075154',2,3),
(12,'BT-2026-012','2026-12-01','2026-12-01',2,18000,'POR_PERSONA','FLEXIBLE','10:00:00.000000',36000,0,36000,'','ACEPTADA','','2026-12-16 10:47:43.063625',NULL,'',NULL,'NO_APLICA',NULL,1,'2026-12-16 10:47:43.063625','2026-12-16 10:47:43.075978','2026-12-16 10:47:43.075981',6,2),
(13,'BT-2026-013','2026-11-21','2026-11-21',2,12000,'POR_PERSONA','FLEXIBLE','10:00:00.000000',24000,0,24000,'','ACEPTADA','','2026-12-16 10:47:43.063625',NULL,'',NULL,'NO_APLICA',NULL,1,'2026-12-16 10:47:43.063625','2026-12-16 10:47:43.076835','2026-12-16 10:47:43.076837',5,3),
(14,'BT-2026-014','2026-12-13','2026-12-14',2,65000,'POR_NOCHE','MODERADA','15:00:00.000000',65000,0,65000,'','ACEPTADA','','2026-12-16 10:47:43.063625',NULL,'',NULL,'NO_APLICA',NULL,0,NULL,'2026-12-16 10:47:43.077622','2026-12-16 10:47:43.077625',2,3);
/*!40000 ALTER TABLE `reserva` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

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

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `reserva_adicional` WRITE;
/*!40000 ALTER TABLE `reserva_adicional` DISABLE KEYS */;
INSERT INTO `reserva_adicional` VALUES
(1,1,15000,'POR_RESERVA',15000,1,1),
(2,1,15000,'POR_RESERVA',15000,1,3),
(3,1,5000,'POR_PERSONA_NOCHE',20000,2,3),
(4,1,8000,'POR_UNIDAD',8000,3,4);
/*!40000 ALTER TABLE `reserva_adicional` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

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
  KEY `servicio_adicional_emprendimiento_id_83103aef_fk_emprendim` (`emprendimiento_id`),
  CONSTRAINT `servicio_adicional_emprendimiento_id_83103aef_fk_emprendim` FOREIGN KEY (`emprendimiento_id`) REFERENCES `emprendimiento` (`id`),
  CONSTRAINT `adic_precio_positivo` CHECK (`precio` > 0)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `servicio_adicional`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `servicio_adicional` WRITE;
/*!40000 ALTER TABLE `servicio_adicional` DISABLE KEYS */;
INSERT INTO `servicio_adicional` VALUES
(1,'Tinaja caliente','',15000,'POR_RESERVA',NULL,1,'2026-12-16 10:47:42.676995','2026-12-16 10:47:42.676998',1),
(2,'Desayuno campestre','',5000,'POR_PERSONA_NOCHE',NULL,1,'2026-12-16 10:47:42.677288','2026-12-16 10:47:42.677293',1),
(3,'Arriendo de equipo GoPro','',8000,'POR_UNIDAD',3,1,'2026-12-16 10:47:42.889135','2026-12-16 10:47:42.889139',2);
/*!40000 ALTER TABLE `servicio_adicional` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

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
  `emprendedor_id` bigint(20) NOT NULL,
  `emprendimiento_id` bigint(20) DEFAULT NULL,
  `modalidad_id` bigint(20) DEFAULT NULL,
  `revisado_por_id` bigint(20) DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `solicitud_cambio_emprendimiento_id_c5dce2c9_fk_emprendimiento_id` (`emprendimiento_id`),
  KEY `solicitud_cambio_modalidad_id_58aca874_fk_modalidad_id` (`modalidad_id`),
  KEY `solicitud_cambio_revisado_por_id_173c0011_fk_usuario_id` (`revisado_por_id`),
  KEY `cambio_estado_idx` (`estado`,`creado_en` DESC),
  KEY `cambio_emprendedor_idx` (`emprendedor_id`,`tipo`,`estado`),
  CONSTRAINT `solicitud_cambio_emprendedor_id_08bd7b6c_fk_usuario_id` FOREIGN KEY (`emprendedor_id`) REFERENCES `usuario` (`id`),
  CONSTRAINT `solicitud_cambio_emprendimiento_id_c5dce2c9_fk_emprendimiento_id` FOREIGN KEY (`emprendimiento_id`) REFERENCES `emprendimiento` (`id`),
  CONSTRAINT `solicitud_cambio_modalidad_id_58aca874_fk_modalidad_id` FOREIGN KEY (`modalidad_id`) REFERENCES `modalidad` (`id`),
  CONSTRAINT `solicitud_cambio_revisado_por_id_173c0011_fk_usuario_id` FOREIGN KEY (`revisado_por_id`) REFERENCES `usuario` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `solicitud_cambio`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `solicitud_cambio` WRITE;
/*!40000 ALTER TABLE `solicitud_cambio` DISABLE KEYS */;
/*!40000 ALTER TABLE `solicitud_cambio` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `suscripcion`
--

DROP TABLE IF EXISTS `suscripcion`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `suscripcion` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `precio_acordado` int(10) unsigned NOT NULL CHECK (`precio_acordado` >= 0),
  `fecha_activacion` date NOT NULL,
  `dia_renovacion` smallint(5) unsigned NOT NULL CHECK (`dia_renovacion` >= 0),
  `proximo_vencimiento` date NOT NULL,
  `estado` varchar(24) NOT NULL,
  `renovacion_automatica` tinyint(1) NOT NULL,
  `cancelacion_solicitada_en` datetime(6) DEFAULT NULL,
  `creado_en` datetime(6) NOT NULL,
  `emprendedor_id` bigint(20) NOT NULL,
  `plan_id` bigint(20) NOT NULL,
  PRIMARY KEY (`id`),
  KEY `suscripcion_emprendedor_id_0bd3a3fe_fk_usuario_id` (`emprendedor_id`),
  KEY `suscripcion_plan_id_1321714a_fk_plan_id` (`plan_id`),
  KEY `suscripcion_proximo_vencimiento_7a96ca9b` (`proximo_vencimiento`),
  KEY `suscripcion_estado_b18ca817` (`estado`),
  CONSTRAINT `suscripcion_emprendedor_id_0bd3a3fe_fk_usuario_id` FOREIGN KEY (`emprendedor_id`) REFERENCES `usuario` (`id`),
  CONSTRAINT `suscripcion_plan_id_1321714a_fk_plan_id` FOREIGN KEY (`plan_id`) REFERENCES `plan` (`id`),
  CONSTRAINT `susc_dia_renovacion_valido` CHECK (`dia_renovacion` >= 1 and `dia_renovacion` <= 31)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `suscripcion`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `suscripcion` WRITE;
/*!40000 ALTER TABLE `suscripcion` DISABLE KEYS */;
INSERT INTO `suscripcion` VALUES
(1,119990,'2026-11-26',26,'2026-12-26','ACTIVA',1,NULL,'2026-12-16 10:47:43.060149',4,2),
(2,24990,'2026-11-26',26,'2026-12-26','ACTIVA',1,NULL,'2026-12-16 10:47:43.061546',5,1),
(3,24990,'2026-11-26',26,'2026-12-26','ACTIVA',1,NULL,'2026-12-16 10:47:43.062618',6,1);
/*!40000 ALTER TABLE `suscripcion` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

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

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `token_blacklist_blacklistedtoken` WRITE;
/*!40000 ALTER TABLE `token_blacklist_blacklistedtoken` DISABLE KEYS */;
/*!40000 ALTER TABLE `token_blacklist_blacklistedtoken` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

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
  `user_id` bigint(20) DEFAULT NULL,
  `jti` varchar(255) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `token_blacklist_outstandingtoken_jti_hex_d9bdf6f7_uniq` (`jti`),
  KEY `token_blacklist_outstandingtoken_user_id_83bc629a_fk_usuario_id` (`user_id`),
  CONSTRAINT `token_blacklist_outstandingtoken_user_id_83bc629a_fk_usuario_id` FOREIGN KEY (`user_id`) REFERENCES `usuario` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `token_blacklist_outstandingtoken`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `token_blacklist_outstandingtoken` WRITE;
/*!40000 ALTER TABLE `token_blacklist_outstandingtoken` DISABLE KEYS */;
/*!40000 ALTER TABLE `token_blacklist_outstandingtoken` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `usuario`
--

DROP TABLE IF EXISTS `usuario`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `usuario` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `password` varchar(128) NOT NULL,
  `last_login` datetime(6) DEFAULT NULL,
  `is_superuser` tinyint(1) NOT NULL,
  `email` varchar(254) NOT NULL,
  `nombre` varchar(150) NOT NULL,
  `telefono` varchar(20) NOT NULL,
  `rol` varchar(12) NOT NULL,
  `bloqueado` tinyint(1) NOT NULL,
  `motivo_bloqueo` longtext NOT NULL,
  `bloqueado_en` datetime(6) DEFAULT NULL,
  `debe_cambiar_password` tinyint(1) NOT NULL,
  `declara_mayor_edad` tinyint(1) NOT NULL,
  `terminos_version` varchar(10) NOT NULL,
  `terminos_aceptados_en` datetime(6) DEFAULT NULL,
  `privacidad_aceptada_en` datetime(6) DEFAULT NULL,
  `is_active` tinyint(1) NOT NULL,
  `is_staff` tinyint(1) NOT NULL,
  `creado_en` datetime(6) NOT NULL,
  `ultimo_acceso` datetime(6) DEFAULT NULL,
  `eliminado_en` datetime(6) DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `email` (`email`),
  KEY `usuario_rol_7df0c658` (`rol`)
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `usuario`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `usuario` WRITE;
/*!40000 ALTER TABLE `usuario` DISABLE KEYS */;
INSERT INTO `usuario` VALUES
(1,'pbkdf2_sha256$1000000$tx9YcasLnq05uM4B7LRwAc$/ikEAJUyFT5qgTbHroelxVNsmKmYpyaUzIyaA9EaZHM=',NULL,1,'admin@demo.biotour.cl','Administración BioTour','','ADMIN',0,'',NULL,0,1,'1.0','2026-12-16 10:47:42.025076','2026-12-16 10:47:42.025076',1,1,'2026-12-16 10:47:42.025097',NULL,NULL),
(2,'pbkdf2_sha256$1000000$7ZpB2JxK9qmz9zesZ5RrK0$TofscY+fz4JVDI6ZffQ5YSrvnprlfhIy/5FPXB4R020=',NULL,0,'alex@demo.biotour.cl','Alex Valdés','+56911111111','VIAJERO',0,'',NULL,0,1,'1.0','2026-12-16 10:47:42.187554','2026-12-16 10:47:42.187554',1,0,'2026-12-16 10:47:42.187576',NULL,NULL),
(3,'pbkdf2_sha256$1000000$ZQZ7f55J9qM2DJCkOZeG0d$cQqBbKqaKZbLVPn7aDnMjZEym7ZEaRdAOmSHeIXUBhw=',NULL,0,'camila@demo.biotour.cl','Camila Rojas','','VIAJERO',0,'',NULL,0,1,'1.0','2026-12-16 10:47:42.345676','2026-12-16 10:47:42.345676',1,0,'2026-12-16 10:47:42.345690',NULL,NULL),
(4,'pbkdf2_sha256$1000000$NGhVK4ijlpzIv8hso1OVMh$c+5lt3k286rwekUCW0zfy0yYfag1zHNA5r6pZ66sq+k=',NULL,0,'cabanas@demo.biotour.cl','Rosa Fuentealba','','EMPRENDEDOR',0,'',NULL,0,1,'1.0','2026-12-16 10:47:42.503473','2026-12-16 10:47:42.503473',1,0,'2026-12-16 10:47:42.503486',NULL,NULL),
(5,'pbkdf2_sha256$1000000$l3IQJWTb9N4FDv0VrvS6Mr$osOXlvzB/WGFLvpcmjioedyiOPUABnAQTTUkXuYX7gQ=',NULL,0,'canopy@demo.biotour.cl','Diego Muñoz','','EMPRENDEDOR',0,'',NULL,0,1,'1.0','2026-12-16 10:47:42.725353','2026-12-16 10:47:42.725353',1,0,'2026-12-16 10:47:42.725382',NULL,NULL),
(6,'pbkdf2_sha256$1000000$RMfJI4SAnPcdqhGf6wI2MV$laFlAFCQfko4cA0FkPTkvmSXGx3KOmLjrY7QSAKKYZI=',NULL,0,'camping@demo.biotour.cl','Pedro Sandoval','','EMPRENDEDOR',0,'',NULL,0,1,'1.0','2026-12-16 10:47:42.892330','2026-12-16 10:47:42.892330',1,0,'2026-12-16 10:47:42.892346',NULL,NULL);
/*!40000 ALTER TABLE `usuario` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `usuario_groups`
--

DROP TABLE IF EXISTS `usuario_groups`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `usuario_groups` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `usuario_id` bigint(20) NOT NULL,
  `group_id` int(11) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `usuario_groups_usuario_id_group_id_2e3cd638_uniq` (`usuario_id`,`group_id`),
  KEY `usuario_groups_group_id_c67c8651_fk_auth_group_id` (`group_id`),
  CONSTRAINT `usuario_groups_group_id_c67c8651_fk_auth_group_id` FOREIGN KEY (`group_id`) REFERENCES `auth_group` (`id`),
  CONSTRAINT `usuario_groups_usuario_id_161fc80c_fk_usuario_id` FOREIGN KEY (`usuario_id`) REFERENCES `usuario` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `usuario_groups`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `usuario_groups` WRITE;
/*!40000 ALTER TABLE `usuario_groups` DISABLE KEYS */;
/*!40000 ALTER TABLE `usuario_groups` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `usuario_user_permissions`
--

DROP TABLE IF EXISTS `usuario_user_permissions`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `usuario_user_permissions` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `usuario_id` bigint(20) NOT NULL,
  `permission_id` int(11) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `usuario_user_permissions_usuario_id_permission_id_3db58b8c_uniq` (`usuario_id`,`permission_id`),
  KEY `usuario_user_permiss_permission_id_a8893ce7_fk_auth_perm` (`permission_id`),
  CONSTRAINT `usuario_user_permiss_permission_id_a8893ce7_fk_auth_perm` FOREIGN KEY (`permission_id`) REFERENCES `auth_permission` (`id`),
  CONSTRAINT `usuario_user_permissions_usuario_id_693d9c50_fk_usuario_id` FOREIGN KEY (`usuario_id`) REFERENCES `usuario` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `usuario_user_permissions`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `usuario_user_permissions` WRITE;
/*!40000 ALTER TABLE `usuario_user_permissions` DISABLE KEYS */;
/*!40000 ALTER TABLE `usuario_user_permissions` ENABLE KEYS */;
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

-- Dump completed
