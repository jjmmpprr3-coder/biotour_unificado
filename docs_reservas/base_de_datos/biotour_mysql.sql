-- BioTour – esquema MySQL/MariaDB generado desde las migraciones de Django.
-- NO editar a mano: la fuente de verdad son los modelos (backend/apps/*/models.py).
-- Uso (otro equipo, sin Django):  mysql -u <usuario> -p biotour < biotour_mysql.sql
-- Generado: 2026-12-10 · Una sola base de datos (MySQL/MariaDB).

/*M!999999\- enable the sandbox mode */ 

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
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `actividad` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `nombre` varchar(80) NOT NULL,
  `activo` tinyint(1) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `nombre` (`nombre`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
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
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `auth_group` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `name` varchar(150) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `name` (`name`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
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
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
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
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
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
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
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
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `django_content_type` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `app_label` varchar(100) NOT NULL,
  `model` varchar(100) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `django_content_type_app_label_model_76bd3d3b_uniq` (`app_label`,`model`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `django_migrations` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `app` varchar(255) NOT NULL,
  `name` varchar(255) NOT NULL,
  `applied` datetime(6) NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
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
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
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
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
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
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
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
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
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
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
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
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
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
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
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
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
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
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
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
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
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
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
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
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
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
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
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
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*M!100616 SET NOTE_VERBOSITY=@OLD_NOTE_VERBOSITY */;

