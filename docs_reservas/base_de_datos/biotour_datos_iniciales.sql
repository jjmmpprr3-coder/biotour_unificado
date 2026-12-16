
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
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*M!100616 SET NOTE_VERBOSITY=@OLD_NOTE_VERBOSITY */;

