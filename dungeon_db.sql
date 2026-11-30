/*M!999999\- enable the sandbox mode */ 
-- MariaDB dump 10.19-11.8.6-MariaDB, for debian-linux-gnu (x86_64)
--
-- Host: localhost    Database: asterisk
-- ------------------------------------------------------
-- Server version	11.8.6-MariaDB-5ubuntu0.1 from Ubuntu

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
-- Table structure for table `cdr`
--

DROP TABLE IF EXISTS `cdr`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `cdr` (
  `calldate` datetime DEFAULT NULL,
  `clid` varchar(80) NOT NULL DEFAULT '',
  `src` varchar(80) NOT NULL DEFAULT '',
  `dst` varchar(80) NOT NULL DEFAULT '',
  `dcontext` varchar(80) NOT NULL DEFAULT '',
  `channel` varchar(80) NOT NULL DEFAULT '',
  `dstchannel` varchar(80) NOT NULL DEFAULT '',
  `lastapp` varchar(80) NOT NULL DEFAULT '',
  `lastdata` varchar(80) NOT NULL DEFAULT '',
  `duration` int(11) NOT NULL DEFAULT 0,
  `billsec` int(11) NOT NULL DEFAULT 0,
  `disposition` varchar(45) NOT NULL DEFAULT '',
  `amaflags` int(11) NOT NULL DEFAULT 0,
  `accountcode` varchar(20) NOT NULL DEFAULT '',
  `uniqueid` varchar(32) NOT NULL DEFAULT '',
  `userfield` varchar(255) NOT NULL DEFAULT '',
  `did` varchar(50) NOT NULL DEFAULT '00',
  `recordingfile` varchar(255) NOT NULL DEFAULT '00',
  `start` datetime DEFAULT NULL,
  `company` varchar(255) DEFAULT NULL,
  `call_type` varchar(255) DEFAULT NULL,
  `note` longtext DEFAULT NULL,
  KEY `calldate` (`calldate`),
  KEY `dst` (`dst`),
  KEY `accountcode` (`accountcode`)
) ENGINE=MyISAM DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `cdr`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `cdr` WRITE;
/*!40000 ALTER TABLE `cdr` DISABLE KEYS */;
/*!40000 ALTER TABLE `cdr` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `cid_track`
--

DROP TABLE IF EXISTS `cid_track`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `cid_track` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `cid` varchar(20) NOT NULL,
  `block` tinyint(1) NOT NULL DEFAULT 0,
  `last_seen` varchar(45) DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `id_UNIQUE` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=10 DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `cid_track`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `cid_track` WRITE;
/*!40000 ALTER TABLE `cid_track` DISABLE KEYS */;
INSERT INTO `cid_track` VALUES
(4,'8445131935',1,'2022-09-28 13:48:51'),
(5,'8773114842',1,'2022-09-29 17:23:20'),
(6,'14011234567',1,'2022-09-30 11:31:14'),
(7,'8774040295',1,'2022-10-11 15:24:47'),
(8,'8663220329',1,'2022-10-13 10:18:07'),
(9,'8664211048',1,'2022-10-14 17:24:58');
/*!40000 ALTER TABLE `cid_track` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `monster`
--

DROP TABLE IF EXISTS `monster`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `monster` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `monster_key` int(11) DEFAULT NULL,
  `monster_health` int(11) DEFAULT 0,
  `monster_attack` int(11) DEFAULT 0,
  `monster_agil` int(11) DEFAULT 0,
  `monster_name` varchar(20) DEFAULT NULL,
  `monster_poison` varchar(14) DEFAULT '0',
  `monster_points` int(11) DEFAULT 0,
  `monster_level` int(11) NOT NULL,
  `monster_item` varchar(45) DEFAULT NULL,
  `monster_magic` int(11) NOT NULL DEFAULT 0,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=9 DEFAULT CHARSET=latin1 COLLATE=latin1_bin;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `monster`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `monster` WRITE;
/*!40000 ALTER TABLE `monster` DISABLE KEYS */;
INSERT INTO `monster` VALUES
(1,1,20,2,5,'tiny','0',10,1,NULL,0),
(2,2,100,5,10,'Bruiser','0',30,2,NULL,0),
(3,3,200,1,2,'Stinky','100-2-20',10,3,NULL,0),
(4,4,20,1,5,'slime','0',10,1,NULL,0),
(5,5,10,1,1,'Test','0',1,4,NULL,0),
(6,20,5,0,1,'WizardSlime','0',10,1,'8675309',1),
(7,21,5,1,1,'SharpBox','0',50,50,NULL,0),
(8,91,500,30,10,'Slogorth','0',30,100,NULL,0);
/*!40000 ALTER TABLE `monster` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `movement`
--

DROP TABLE IF EXISTS `movement`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `movement` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `yaxis` int(11) DEFAULT 1,
  `xaxis` int(11) DEFAULT 5,
  `paths` varchar(4) DEFAULT NULL,
  `doorway` int(11) DEFAULT 0,
  `monster_key` int(11) DEFAULT 0,
  `item` int(11) DEFAULT 0,
  `trap_key` int(11) DEFAULT 0,
  `thing_key` varchar(9) DEFAULT NULL,
  `mapno` int(11) NOT NULL DEFAULT 0,
  `random_lvl` int(11) NOT NULL DEFAULT 1,
  PRIMARY KEY (`id`),
  UNIQUE KEY `id_UNIQUE` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=68 DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `movement`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `movement` WRITE;
/*!40000 ALTER TABLE `movement` DISABLE KEYS */;
INSERT INTO `movement` VALUES
(18,16,3,'ns',0,91,0,0,NULL,1,1),
(19,15,3,'ns',0,0,0,0,NULL,1,1),
(20,14,4,'w',0,0,0,0,'i2',1,1),
(21,14,3,'nes',0,0,0,0,'S1',1,1),
(22,13,3,'ns',0,0,0,0,NULL,1,1),
(23,12,3,'nw',0,0,0,0,NULL,1,1),
(24,12,2,'esw',0,0,0,0,NULL,1,1),
(25,11,2,'ns',0,0,0,0,NULL,1,1),
(26,10,7,'w',0,0,0,0,NULL,1,1),
(27,10,6,'es',0,0,0,0,NULL,1,1),
(28,10,2,'ns',0,0,0,0,NULL,1,1),
(29,9,6,'ns',0,0,0,0,NULL,1,1),
(30,9,2,'ns',0,0,0,0,NULL,1,1),
(31,8,7,'sw',0,0,0,0,NULL,1,1),
(32,8,6,'new',0,0,0,0,NULL,1,1),
(33,8,5,'esw',0,0,0,0,NULL,1,1),
(34,8,4,'ew',0,0,0,0,NULL,1,1),
(35,8,3,'ew',1,0,0,0,'d1',1,1),
(36,8,2,'ne',0,0,0,0,NULL,1,1),
(37,7,7,'ns',0,0,0,0,NULL,1,1),
(38,7,5,'ns',0,0,0,0,NULL,1,1),
(39,6,7,'ns',0,0,0,0,NULL,1,1),
(40,6,5,'ns',0,0,0,0,NULL,1,1),
(41,5,7,'ns',1,0,0,0,'d1',1,1),
(42,5,5,'ns',0,0,0,0,NULL,1,1),
(43,4,7,'ns',0,0,0,0,'k1',1,1),
(44,4,5,'ns',0,0,0,0,NULL,1,1),
(45,3,7,'ns',0,0,0,0,NULL,1,1),
(46,3,5,'ns',0,0,0,3,'t2',1,1),
(47,3,3,'s',0,0,0,0,NULL,1,1),
(48,2,7,'nw',0,0,0,0,'I3',1,1),
(49,2,6,'ew',0,1,0,0,'m1',1,1),
(50,2,5,'nesw',0,0,0,0,'S2',1,1),
(51,2,4,'ew',0,3,0,0,'m3',1,1),
(52,2,3,'ne',0,0,0,0,NULL,1,1),
(53,1,5,'n',0,0,0,0,'startpos',1,1),
(54,12,1,'es',0,0,0,0,NULL,1,1),
(55,11,1,'ns',0,0,0,0,'i5',1,1),
(56,10,1,'n',0,0,0,2,'t2',1,1),
(58,17,3,'s',0,0,0,0,'z2',1,0),
(59,16,2,'ne',0,0,0,0,'m20',2,2),
(60,16,3,'new',0,0,0,0,'m20',2,2),
(61,16,4,'nw',0,0,0,0,'m21',2,2),
(62,17,2,'nes',0,0,0,0,'m20',2,2),
(63,17,3,'nesw',0,0,0,0,'z1',2,2),
(64,17,4,'nsw',0,0,0,0,'m21',2,2),
(65,18,2,'es',0,0,0,0,'m20',2,2),
(66,18,3,'esw',0,0,0,0,'m21',2,2),
(67,18,4,'sw',0,0,0,0,'m21',2,4);
/*!40000 ALTER TABLE `movement` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `players`
--

DROP TABLE IF EXISTS `players`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `players` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `caller_id` varchar(45) DEFAULT NULL,
  `hero_health` int(11) DEFAULT 100,
  `weapon_name` varchar(45) DEFAULT 'bent_spoon',
  `weapon_mod` int(11) DEFAULT 10,
  `hero_strength` int(11) DEFAULT 50,
  `torch` int(11) DEFAULT 0,
  `doorkeys` int(11) DEFAULT 5,
  `hero_agility` int(11) DEFAULT 10,
  `hero_luck` int(11) DEFAULT 10,
  `items` varchar(45) DEFAULT NULL,
  `hero_spells` varchar(45) NOT NULL DEFAULT '0',
  `hero_spell_power` int(11) NOT NULL DEFAULT 0,
  `last_seen` datetime DEFAULT current_timestamp(),
  PRIMARY KEY (`id`),
  UNIQUE KEY `ID_UNIQUE` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=82 DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `players`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `players` WRITE;
/*!40000 ALTER TABLE `players` DISABLE KEYS */;
INSERT INTO `players` VALUES
(81,'poly-x1234',120,'bent_spoon',10,50,0,5,10,10,NULL,'0',0,'2026-11-13 09:55:35');
/*!40000 ALTER TABLE `players` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `sandbox`
--

DROP TABLE IF EXISTS `sandbox`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `sandbox` (
  `bridgeno` int(11) NOT NULL AUTO_INCREMENT,
  `swing` tinyint(1) NOT NULL DEFAULT 0,
  `sound` varchar(245) DEFAULT NULL,
  PRIMARY KEY (`bridgeno`),
  UNIQUE KEY `index_UNIQUE` (`bridgeno`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `sandbox`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `sandbox` WRITE;
/*!40000 ALTER TABLE `sandbox` DISABLE KEYS */;
INSERT INTO `sandbox` VALUES
(1,0,'creek');
/*!40000 ALTER TABLE `sandbox` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `sessions`
--

DROP TABLE IF EXISTS `sessions`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `sessions` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `caller_id` varchar(15) DEFAULT NULL,
  `gps_ypos` varchar(4) DEFAULT '01',
  `gps_xpos` varchar(4) DEFAULT '05',
  `tombstones` varchar(254) DEFAULT '0',
  `doors` varchar(45) DEFAULT '0',
  `traps` varchar(254) DEFAULT '0',
  `cleared_rooms` varchar(254) DEFAULT '0',
  `mapno` int(11) NOT NULL DEFAULT 1,
  `stepcount` int(11) DEFAULT 0,
  PRIMARY KEY (`id`),
  UNIQUE KEY `idsessions_UNIQUE` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=78 DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `sessions`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `sessions` WRITE;
/*!40000 ALTER TABLE `sessions` DISABLE KEYS */;
INSERT INTO `sessions` VALUES
(77,'poly-x1234','4','5','0m1-x6y2','0','0m1-x05y3m1-x5y3','0',1,7);
/*!40000 ALTER TABLE `sessions` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `spellbook`
--

DROP TABLE IF EXISTS `spellbook`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `spellbook` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `spell_num` int(11) NOT NULL DEFAULT 0,
  `spell_type` int(11) NOT NULL,
  `spell_name` varchar(45) NOT NULL,
  `spell_strength` int(11) NOT NULL,
  `spell_level` int(11) NOT NULL,
  `spell_casting_power` int(11) NOT NULL,
  `spell_sound` varchar(45) NOT NULL,
  UNIQUE KEY `id_UNIQUE` (`id`),
  UNIQUE KEY `spell_num_UNIQUE` (`spell_num`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `spellbook`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `spellbook` WRITE;
/*!40000 ALTER TABLE `spellbook` DISABLE KEYS */;
INSERT INTO `spellbook` VALUES
(1,123456,1,'fatal_blast',500,1,10,'fatal_blast_sound'),
(2,654321,2,'heal_blast',500,1,10,'heal_blast_sound'),
(3,555555,1,'555_deal',25,2,20,'555_deal_sound'),
(4,8675309,1,'slime_magic',10,1,1,'slime_magic_sound');
/*!40000 ALTER TABLE `spellbook` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `storehouse`
--

DROP TABLE IF EXISTS `storehouse`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `storehouse` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `item_upc` int(11) NOT NULL DEFAULT 0,
  `item_name` varchar(45) DEFAULT NULL,
  `item_mod_name` varchar(45) DEFAULT NULL,
  `item_points` int(11) DEFAULT 0,
  `item_type` varchar(45) DEFAULT NULL,
  `item_level` int(11) DEFAULT 0,
  PRIMARY KEY (`id`),
  UNIQUE KEY `id_UNIQUE` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `storehouse`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `storehouse` WRITE;
/*!40000 ALTER TABLE `storehouse` DISABLE KEYS */;
INSERT INTO `storehouse` VALUES
(1,1,'item_torch','torch',10,'torch',1),
(2,2,'item_salve','hero_health',10,'health',1),
(3,3,'rusty_sword','weapon_mod',20,'weapon',1),
(4,4,'item_key','doorkeys',1,'doorkeys',1),
(5,5,'doombringer','weapon_mod',100,'weapon',4),
(6,6,'lichen','hero_health',-20,'health',5);
/*!40000 ALTER TABLE `storehouse` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `traps`
--

DROP TABLE IF EXISTS `traps`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `traps` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `trap_level` int(11) DEFAULT 0,
  `trap_name` varchar(45) DEFAULT '',
  `trap_agil` int(11) DEFAULT 0,
  `trap_strength` int(11) DEFAULT 0,
  `trap_damage` int(11) DEFAULT 0,
  `trap_type` tinyint(4) DEFAULT 0,
  PRIMARY KEY (`id`),
  UNIQUE KEY `id_UNIQUE` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `traps`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `traps` WRITE;
/*!40000 ALTER TABLE `traps` DISABLE KEYS */;
INSERT INTO `traps` VALUES
(1,1,'floorspikes',10,0,10,1),
(2,1,'pit',5,0,500,2),
(3,1,'celing_collapse',3,100,9999,3);
/*!40000 ALTER TABLE `traps` ENABLE KEYS */;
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

-- Dump completed on 2026-11-30 10:09:34
