-- MySQL dump 10.13  Distrib 5.7.31, for Linux (x86_64)
--
-- Host: localhost    Database: springbootve5iydcc
-- ------------------------------------------------------
-- Server version	5.7.31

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
-- Current Database: `springbootve5iydcc`
--

/*!40000 DROP DATABASE IF EXISTS `springbootve5iydcc`*/;

CREATE DATABASE /*!32312 IF NOT EXISTS*/ `springbootve5iydcc` /*!40100 DEFAULT CHARACTER SET utf8mb4 */;

USE `springbootve5iydcc`;

--
-- Table structure for table `address`
--

DROP TABLE IF EXISTS `address`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `address` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `userid` bigint(20) NOT NULL COMMENT '用户id',
  `address` varchar(200) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '地址',
  `name` varchar(200) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '收货人',
  `phone` varchar(200) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '电话',
  `isdefault` varchar(200) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '是否默认地址[是/否]',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=9 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='地址';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `address`
--

LOCK TABLES `address` WRITE;
/*!40000 ALTER TABLE `address` DISABLE KEYS */;
INSERT INTO `address` VALUES (1,'2026-02-01 12:10:20',11,'宇宙银河系金星1号','金某','13823888881','是'),(2,'2026-02-01 12:10:20',12,'宇宙银河系木星1号','木某','13823888882','是'),(3,'2026-02-01 12:10:20',13,'宇宙银河系水星1号','水某','13823888883','是'),(4,'2026-02-01 12:10:20',14,'宇宙银河系火星1号','火某','13823888884','是'),(5,'2026-02-01 12:10:20',15,'宇宙银河系土星1号','土某','13823888885','是'),(6,'2026-02-01 12:10:20',16,'宇宙银河系月球1号','月某','13823888886','是'),(7,'2026-02-01 12:10:20',17,'宇宙银河系黑洞1号','黑某','13823888887','是'),(8,'2026-02-01 12:10:20',18,'宇宙银河系地球1号','地某','13823888888','是');
/*!40000 ALTER TABLE `address` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `cart`
--

DROP TABLE IF EXISTS `cart`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `cart` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `tablename` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT 'nongchanpinxinxi' COMMENT '商品表名',
  `userid` bigint(20) NOT NULL COMMENT '用户id',
  `goodid` bigint(20) NOT NULL COMMENT '商品id',
  `goodname` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '名称',
  `picture` longtext COLLATE utf8mb4_unicode_ci COMMENT '图片',
  `buynumber` int(11) NOT NULL COMMENT '购买数量',
  `price` double DEFAULT NULL COMMENT '单价',
  `shangjiazhanghao` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '商户名称',
  `goodtype` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '类型',
  PRIMARY KEY (`id`),
  KEY `price` (`price`),
  CONSTRAINT `cart_ibfk_1` FOREIGN KEY (`price`) REFERENCES `nongchanpinxinxi` (`price`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='购物车表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `cart`
--

LOCK TABLES `cart` WRITE;
/*!40000 ALTER TABLE `cart` DISABLE KEYS */;
/*!40000 ALTER TABLE `cart` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `chanpinfenlei`
--

DROP TABLE IF EXISTS `chanpinfenlei`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `chanpinfenlei` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `chanpinleixing` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '产品类型',
  `chanpinfenlei` varchar(200) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '产品分类',
  PRIMARY KEY (`id`),
  UNIQUE KEY `chanpinfenlei` (`chanpinfenlei`)
) ENGINE=InnoDB AUTO_INCREMENT=10 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='产品分类';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `chanpinfenlei`
--

LOCK TABLES `chanpinfenlei` WRITE;
/*!40000 ALTER TABLE `chanpinfenlei` DISABLE KEYS */;
INSERT INTO `chanpinfenlei` VALUES (1,'2026-02-01 12:10:20','产品类型1','产品分类1'),(2,'2026-02-01 12:10:20','产品类型2','产品分类2'),(3,'2026-02-01 12:10:20','产品类型3','产品分类3'),(4,'2026-02-01 12:10:20','产品类型4','产品分类4'),(5,'2026-02-01 12:10:20','产品类型5','产品分类5'),(6,'2026-02-01 12:10:20','产品类型6','产品分类6'),(7,'2026-02-01 12:10:20','产品类型7','产品分类7'),(8,'2026-02-01 12:10:20','产品类型8','产品分类8'),(9,'2026-02-01 12:19:15','水果','苹果');
/*!40000 ALTER TABLE `chanpinfenlei` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `chanpinleixing`
--

DROP TABLE IF EXISTS `chanpinleixing`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `chanpinleixing` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `chanpinleixing` varchar(16) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '产品类型',
  PRIMARY KEY (`id`),
  UNIQUE KEY `chanpinleixing` (`chanpinleixing`)
) ENGINE=InnoDB AUTO_INCREMENT=10 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='产品类型';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `chanpinleixing`
--

LOCK TABLES `chanpinleixing` WRITE;
/*!40000 ALTER TABLE `chanpinleixing` DISABLE KEYS */;
INSERT INTO `chanpinleixing` VALUES (1,'2026-02-01 12:10:20','水果类'),(2,'2026-02-01 12:10:20','禽蛋制品'),(3,'2026-02-01 12:10:20','食用菌菇'),(4,'2026-02-01 12:10:20','蔬菜类'),(5,'2026-02-01 12:10:20','畜禽肉类'),(6,'2026-02-01 12:10:20','粮食谷物'),(7,'2026-02-01 12:10:20','产品类型7'),(8,'2026-02-01 12:10:20','产品类型8'),(9,'2026-02-01 12:18:48','水果');
/*!40000 ALTER TABLE `chanpinleixing` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `chargerecord`
--

DROP TABLE IF EXISTS `chargerecord`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `chargerecord` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `userid` bigint(20) NOT NULL COMMENT '用户id',
  `username` varchar(200) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '用户名',
  `role` varchar(200) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '角色',
  `amount` double NOT NULL COMMENT '金额',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=9 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='充值记录表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `chargerecord`
--

LOCK TABLES `chargerecord` WRITE;
/*!40000 ALTER TABLE `chargerecord` DISABLE KEYS */;
INSERT INTO `chargerecord` VALUES (1,'2026-02-01 12:10:20',1,'用户名1','角色1',1),(2,'2026-02-01 12:10:20',2,'用户名2','角色2',2),(3,'2026-02-01 12:10:20',3,'用户名3','角色3',3),(4,'2026-02-01 12:10:20',4,'用户名4','角色4',4),(5,'2026-02-01 12:10:20',5,'用户名5','角色5',5),(6,'2026-02-01 12:10:20',6,'用户名6','角色6',6),(7,'2026-02-01 12:10:20',7,'用户名7','角色7',7),(8,'2026-02-01 12:10:20',8,'用户名8','角色8',8);
/*!40000 ALTER TABLE `chargerecord` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `chat`
--

DROP TABLE IF EXISTS `chat`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `chat` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `userid` bigint(20) NOT NULL COMMENT '用户id',
  `adminid` bigint(20) DEFAULT NULL COMMENT '管理员id',
  `ask` longtext COLLATE utf8mb4_unicode_ci COMMENT '提问',
  `reply` longtext COLLATE utf8mb4_unicode_ci COMMENT '回复',
  `isreply` int(11) DEFAULT NULL COMMENT '是否回复',
  `isread` int(11) DEFAULT '0' COMMENT '已读/未读(1:已读,0:未读)',
  `uname` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '用户名',
  `uimage` longtext COLLATE utf8mb4_unicode_ci COMMENT '用户头像',
  `type` int(11) DEFAULT '1' COMMENT '内容类型(1:文本,2:图片,3:视频,4:文件,5:表情)',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=9 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='人工客服';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `chat`
--

LOCK TABLES `chat` WRITE;
/*!40000 ALTER TABLE `chat` DISABLE KEYS */;
INSERT INTO `chat` VALUES (1,'2026-02-01 12:10:20',1,1,'提问1','回复1',1,1,'用户名1','upload/chat_uimage1.jpg,upload/chat_uimage2.jpg,upload/chat_uimage3.jpg',1),(2,'2026-02-01 12:10:20',2,2,'提问2','回复2',2,2,'用户名2','upload/chat_uimage2.jpg,upload/chat_uimage3.jpg,upload/chat_uimage4.jpg',2),(3,'2026-02-01 12:10:20',3,3,'提问3','回复3',3,3,'用户名3','upload/chat_uimage3.jpg,upload/chat_uimage4.jpg,upload/chat_uimage5.jpg',3),(4,'2026-02-01 12:10:20',4,4,'提问4','回复4',4,4,'用户名4','upload/chat_uimage4.jpg,upload/chat_uimage5.jpg,upload/chat_uimage6.jpg',4),(5,'2026-02-01 12:10:20',5,5,'提问5','回复5',5,5,'用户名5','upload/chat_uimage5.jpg,upload/chat_uimage6.jpg,upload/chat_uimage7.jpg',5),(6,'2026-02-01 12:10:20',6,6,'提问6','回复6',6,6,'用户名6','upload/chat_uimage6.jpg,upload/chat_uimage7.jpg,upload/chat_uimage8.jpg',6),(7,'2026-02-01 12:10:20',7,7,'提问7','回复7',7,7,'用户名7','upload/chat_uimage7.jpg,upload/chat_uimage8.jpg,upload/chat_uimage1.jpg',7),(8,'2026-02-01 12:10:20',8,8,'提问8','回复8',8,8,'用户名8','upload/chat_uimage8.jpg,upload/chat_uimage1.jpg,upload/chat_uimage2.jpg',8);
/*!40000 ALTER TABLE `chat` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `chatmessage`
--

DROP TABLE IF EXISTS `chatmessage`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `chatmessage` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `uid` bigint(20) NOT NULL COMMENT '用户ID',
  `fid` bigint(20) NOT NULL COMMENT '好友用户ID',
  `content` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '内容',
  `format` int(11) DEFAULT NULL COMMENT '格式(1:文字，2:图片)',
  `isread` int(11) DEFAULT '0' COMMENT '消息已读(0:未读，1:已读)',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='消息表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `chatmessage`
--

LOCK TABLES `chatmessage` WRITE;
/*!40000 ALTER TABLE `chatmessage` DISABLE KEYS */;
/*!40000 ALTER TABLE `chatmessage` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `config`
--

DROP TABLE IF EXISTS `config`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `config` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `name` varchar(100) NOT NULL COMMENT '配置参数名称',
  `value` varchar(200) DEFAULT NULL COMMENT '配置参数值',
  `url` varchar(500) DEFAULT NULL COMMENT 'url',
  `type` int(11) DEFAULT NULL COMMENT '参数类型',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=33 DEFAULT CHARSET=utf8 COMMENT='配置文件';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `config`
--

LOCK TABLES `config` WRITE;
/*!40000 ALTER TABLE `config` DISABLE KEYS */;
INSERT INTO `config` VALUES (1,'picture1','upload/picture1.jpg',NULL,1),(2,'picture2','upload/picture2.jpg',NULL,1),(3,'picture3','upload/picture3.jpg',NULL,1),(11,'baidu','{\"appId\":\"49214550\",\"apiKey\":\"7Otjpv2kn0ljQk45qXOXh5MO\",\"secretKey\":\"BMfbXRbTIVaB4C3SbRTtGqDv1wHDvyXS\"}',NULL,2),(13,'aliyun','{\"accessKeyId\":\"LTAI5tFUSkPQR7FpEY8U7tY7\",\"accessKeySecret\":\"ZJrNPnyem4IT5HGOWPxl8nx7GRINw9\"}',NULL,2),(21,'bLoginBackgroundImg','',NULL,3),(22,'bRegisterBackgroundImg','',NULL,3),(23,'bIndexBackgroundImg','',NULL,3),(24,'bTopLogo','',NULL,3),(25,'bHomeLogo','',NULL,3),(29,'appLoginBackgroundImg','',NULL,3),(30,'appRegisterBackgroudImg','',NULL,3),(31,'appLoginLogo','',NULL,3),(32,'appRegLogo','',NULL,3);
/*!40000 ALTER TABLE `config` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `discussnongchanpinxinxi`
--

DROP TABLE IF EXISTS `discussnongchanpinxinxi`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `discussnongchanpinxinxi` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `refid` bigint(20) NOT NULL COMMENT '关联表id',
  `userid` bigint(20) NOT NULL COMMENT '用户id',
  `avatarurl` longtext COLLATE utf8mb4_unicode_ci COMMENT '头像',
  `nickname` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '用户名',
  `content` longtext COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '评论内容',
  `reply` longtext COLLATE utf8mb4_unicode_ci COMMENT '回复内容',
  `thumbsupnum` int(11) DEFAULT '0' COMMENT '赞',
  `crazilynum` int(11) DEFAULT '0' COMMENT '踩',
  `istop` int(11) DEFAULT '0' COMMENT '置顶(1:置顶,0:非置顶)',
  `tuserids` longtext COLLATE utf8mb4_unicode_ci COMMENT '赞用户ids',
  `cuserids` longtext COLLATE utf8mb4_unicode_ci COMMENT '踩用户ids',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='农产品信息评论';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `discussnongchanpinxinxi`
--

LOCK TABLES `discussnongchanpinxinxi` WRITE;
/*!40000 ALTER TABLE `discussnongchanpinxinxi` DISABLE KEYS */;
/*!40000 ALTER TABLE `discussnongchanpinxinxi` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `forum`
--

DROP TABLE IF EXISTS `forum`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `forum` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `title` varchar(64) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '帖子标题',
  `content` longtext COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '帖子内容',
  `parentid` bigint(20) DEFAULT NULL COMMENT '父节点id',
  `username` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '用户名',
  `avatarurl` longtext COLLATE utf8mb4_unicode_ci COMMENT '头像',
  `isdone` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '状态',
  `istop` int(11) DEFAULT '0' COMMENT '是否置顶',
  `toptime` datetime DEFAULT NULL COMMENT '置顶时间',
  `cover` longtext COLLATE utf8mb4_unicode_ci COMMENT '封面',
  `isanon` int(11) DEFAULT '0' COMMENT '是否匿名(1:是,0:否)',
  `delflag` int(11) DEFAULT '0' COMMENT '是否删除(1:是,0:否)',
  `userid` bigint(20) DEFAULT NULL COMMENT '用户id',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=9 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='农产品交流';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `forum`
--

LOCK TABLES `forum` WRITE;
/*!40000 ALTER TABLE `forum` DISABLE KEYS */;
INSERT INTO `forum` VALUES (1,'2026-02-01 12:10:20','柑橘专用缓释肥测评，肥效期真的能达到120天吗','帖子内容1',0,'用户名1','upload/forum_avatarurl1.jpg,upload/forum_avatarurl2.jpg,upload/forum_avatarurl3.jpg','开放',0,'2026-02-01 20:10:20','upload/forum_cover1.jpg,upload/forum_cover2.jpg,upload/forum_cover3.jpg',1,0,1),(2,'2026-02-01 12:10:20','大樱桃树苗品种选择，南方种植推荐这几个耐寒品种','帖子内容2',0,'用户名2','upload/forum_avatarurl2.jpg,upload/forum_avatarurl3.jpg,upload/forum_avatarurl4.jpg','开放',0,'2026-02-01 20:10:20','upload/forum_cover2.jpg,upload/forum_cover3.jpg,upload/forum_cover4.jpg',2,0,2),(3,'2026-02-01 12:10:20','农村电商直播带货农产品技巧分享','帖子内容3',0,'用户名3','upload/forum_avatarurl3.jpg,upload/forum_avatarurl4.jpg,upload/forum_avatarurl5.jpg','开放',0,'2026-02-01 20:10:20','upload/forum_cover3.jpg,upload/forum_cover4.jpg,upload/forum_cover5.jpg',3,0,3),(4,'2026-02-01 12:10:20','警惕假冒伪劣种子！教你三招辨别真假包衣种','帖子内容4',0,'用户名4','upload/forum_avatarurl4.jpg,upload/forum_avatarurl5.jpg,upload/forum_avatarurl6.jpg','开放',0,'2026-02-01 20:10:20','upload/forum_cover4.jpg,upload/forum_cover5.jpg,upload/forum_cover6.jpg',4,0,4),(5,'2026-02-01 12:10:20','分享我的大棚草莓高产种植经验','帖子内容5',0,'用户名5','upload/forum_avatarurl5.jpg,upload/forum_avatarurl6.jpg,upload/forum_avatarurl7.jpg','开放',0,'2026-02-01 20:10:20','upload/forum_cover5.jpg,upload/forum_cover6.jpg,upload/forum_cover7.jpg',5,0,5),(6,'2026-02-01 12:10:20','超级稻新品种试种对比，产量提升显著但抗病性存疑','帖子内容6',0,'用户名6','upload/forum_avatarurl6.jpg,upload/forum_avatarurl7.jpg,upload/forum_avatarurl8.jpg','开放',0,'2026-02-01 20:10:20','upload/forum_cover6.jpg,upload/forum_cover7.jpg,upload/forum_cover8.jpg',6,0,6),(7,'2026-02-01 12:10:20','自家果园红心猕猴桃预售开启','帖子内容7',0,'用户名7','upload/forum_avatarurl7.jpg,upload/forum_avatarurl8.jpg,upload/forum_avatarurl1.jpg','开放',0,'2026-02-01 20:10:20','upload/forum_cover7.jpg,upload/forum_cover8.jpg,upload/forum_cover1.jpg',7,0,7),(8,'2026-02-01 12:10:20','讨论今年柑橘病虫害防治难点','帖子内容8',0,'用户名8','upload/forum_avatarurl8.jpg,upload/forum_avatarurl1.jpg,upload/forum_avatarurl2.jpg','开放',0,'2026-02-01 20:10:20','upload/forum_cover8.jpg,upload/forum_cover1.jpg,upload/forum_cover2.jpg',8,0,8);
/*!40000 ALTER TABLE `forum` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `friend`
--

DROP TABLE IF EXISTS `friend`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `friend` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `uid` bigint(20) NOT NULL COMMENT '用户ID',
  `fid` bigint(20) NOT NULL COMMENT '好友用户ID',
  `name` varchar(200) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '名称',
  `picture` longtext COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '图片',
  `role` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '角色',
  `tablename` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '表名',
  `alias` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '别名',
  `type` int(11) DEFAULT '0' COMMENT '类型(0:好友申请，1:好友，2:消息)',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='好友表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `friend`
--

LOCK TABLES `friend` WRITE;
/*!40000 ALTER TABLE `friend` DISABLE KEYS */;
/*!40000 ALTER TABLE `friend` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `news`
--

DROP TABLE IF EXISTS `news`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `news` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `title` varchar(32) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '标题',
  `introduction` longtext COLLATE utf8mb4_unicode_ci COMMENT '简介',
  `picture` longtext COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '图片',
  `content` longtext COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '内容',
  `name` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '发布人',
  `headportrait` longtext COLLATE utf8mb4_unicode_ci COMMENT '头像',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=9 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='农产品资讯';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `news`
--

LOCK TABLES `news` WRITE;
/*!40000 ALTER TABLE `news` DISABLE KEYS */;
INSERT INTO `news` VALUES (1,'2026-02-01 12:10:20','生态养殖鲜活鱼虾产地直供服务上线','手工干货农家自制产品直销公告发布，腐竹粉条芝麻酱一应俱全，无添加更安心','upload/news_picture1.jpg','果园现摘鲜果产地直销对接会将于本周末举办，果农直连采购商，苹果、梨、桃等当季鲜果量大从优，支持长期供货','发布人1','upload/news_headportrait1.jpg'),(2,'2026-02-01 12:10:20','散养土鸡土鸭产地直销优惠政策出炉','社区农产品直销便民点营业时间调整，工作日延长至晚八点，方便上班族采购','upload/news_picture2.jpg','为满足居民生鲜采购需求，本地农产品直销专场明日正式启幕，涵盖露天果蔬、散养禽蛋、农家干货等品类，产地直供无差价，支持现场选购与线上预订','发布人2','upload/news_headportrait2.jpg'),(3,'2026-02-01 12:10:20','当季鲜笋产地直采直供渠道全面开通','生态养殖鲜活鱼虾产地直供服务上线，清晨捕捞午后送达，保证鲜活度','upload/news_picture3.jpg','农家禽蛋直销点增设3个社区便民服务站，当日现捡土鸡蛋、鸭蛋新鲜上架，支持扫码下单、就近自提，解决居民买菜远难题','发布人3','upload/news_headportrait3.jpg'),(4,'2026-02-01 12:10:20','社区农产品直销便民点营业时间调整公告','散养土鸡土鸭直销优惠政策出炉，现杀冷链配送，买满指定金额送农家干货','upload/news_picture4.jpg','纯粮米酒农家自酿产品直销信息公示，传统工艺发酵，口感醇厚甘甜，瓶装散装任选，假一赔十，支持同城配送','发布人4','upload/news_headportrait4.jpg'),(5,'2026-02-01 12:10:20','沙地蜜薯现挖现卖直销活动限时开启','农家禽蛋直销点新增社区站点，当日现捡土鸡蛋就近可购，便民省心','upload/news_picture5.jpg','有机蔬菜直销惠民工程今日落地，精选生菜、油麦菜、菠菜等品种，无农药残留品质认证，社区居民团购满30份免配送费','发布人5','upload/news_headportrait5.jpg'),(6,'2026-02-01 12:10:20','果园现摘鲜果产地直销对接会通知','果园现摘鲜果产地直销对接会即将举办，果农直连采购商，量大从优','upload/news_picture6.jpg','2026年度首批露天果蔬产地直供通道全面开通，精选番茄、黄瓜、甜玉米等当季品种，现摘现发新鲜不隔夜，社区团购满50斤享9折优惠','发布人6','upload/news_headportrait6.jpg'),(7,'2026-02-01 12:10:20','本地农产品直销专场明日启幕','有机蔬菜直销惠民工程落地，无农药残留品质保障，社区居民团购享优惠','upload/news_picture7.jpg','农产品直销无中间商差价活动持续进行，涵盖粮油、生鲜、干货等全品类，每日限量供应500份，先到先得售完即止','发布人7','upload/news_headportrait7.jpg'),(8,'2026-02-01 12:10:20','有机蔬菜直销惠民工程今日落地实施','高山生态大米直销活动启动，生态种植颗粒饱满，整袋订购享批发价','upload/news_picture8.jpg','生态养殖鲜活鱼虾产地直供服务上线，清晨捕捞午后送达，保证鲜活度，鲈鱼、鲫鱼、基围虾等品类齐全，家庭装、餐饮装均有供应','发布人8','upload/news_headportrait8.jpg');
/*!40000 ALTER TABLE `news` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `nongchanpinxinxi`
--

DROP TABLE IF EXISTS `nongchanpinxinxi`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `nongchanpinxinxi` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `chanpinmingcheng` varchar(32) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '产品名称',
  `chanpinleixing` varchar(16) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '产品类型',
  `chanpinfenlei` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '产品分类',
  `chanpintupian` longtext COLLATE utf8mb4_unicode_ci COMMENT '产品图片',
  `chanpinchandi` varchar(32) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '产品产地',
  `chanpinguige` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '产品规格',
  `fabushijian` date DEFAULT NULL COMMENT '发布时间',
  `yingyangchengfen` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '营养成分',
  `baozhiqi` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '保质期',
  `waiguantezheng` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '外观特征',
  `onelimittimes` int(11) DEFAULT '-1' COMMENT '单限',
  `alllimittimes` int(11) DEFAULT '-1' COMMENT '库存',
  `price` double NOT NULL DEFAULT '0' COMMENT '价格',
  `chanpinmiaoshu` longtext COLLATE utf8mb4_unicode_ci COMMENT '产品描述',
  `shangjiazhanghao` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '商家账号',
  `shangjiamingcheng` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '商家名称',
  `sfsh` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT '待审核' COMMENT '是否审核',
  `shhf` longtext COLLATE utf8mb4_unicode_ci COMMENT '审核回复',
  `thumbsupnum` int(11) DEFAULT '0' COMMENT '赞',
  `crazilynum` int(11) DEFAULT '0' COMMENT '踩',
  `clicktime` datetime DEFAULT NULL COMMENT '最近点击时间',
  `clicknum` int(11) DEFAULT '0' COMMENT '点击次数',
  `discussnum` int(11) DEFAULT '0' COMMENT '评论数',
  `onshelves` int(11) DEFAULT '1' COMMENT '是否上架(1:上架，0:下架)',
  `storeupnum` int(11) DEFAULT '0' COMMENT '收藏数',
  PRIMARY KEY (`id`),
  KEY `nongchanpinxinxi_price` (`price`)
) ENGINE=InnoDB AUTO_INCREMENT=9 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='农产品信息';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `nongchanpinxinxi`
--

LOCK TABLES `nongchanpinxinxi` WRITE;
/*!40000 ALTER TABLE `nongchanpinxinxi` DISABLE KEYS */;
INSERT INTO `nongchanpinxinxi` VALUES (1,'2026-02-01 12:10:20','江苏东台西瓜','水果类','水果类','upload/nongchanpinxinxi_江苏东台西瓜1.jpg,upload/nongchanpinxinxi_江苏东台西瓜2.jpg,upload/nongchanpinxinxi_江苏东台西瓜3.jpg','江苏东台','每个8-10斤','2026-02-01','水分、维生素C','常温5天/冷藏10天','果皮翠绿、条纹清晰',1,99,99.9,'果肉鲜红，沙甜多汁','3006','农之源','是','',1,1,'2026-02-01 20:10:20',1,0,1,1),(2,'2026-02-01 12:10:20','山东农家土鸡蛋','禽蛋制品','禽蛋制品','upload/nongchanpinxinxi_山东农家土鸡蛋1.jpg,upload/nongchanpinxinxi_山东农家土鸡蛋2.jpg,upload/nongchanpinxinxi_山东农家土鸡蛋3.jpg','山东潍坊','30个/盒','2026-02-01','优质蛋白、卵磷脂','常温1个月/冷藏2个月','蛋壳厚实、色泽均匀',2,99,99.9,'蛋黄饱满，蛋香浓郁','3008','蔬果汇','是','',2,2,'2026-02-01 20:10:20',2,0,1,2),(3,'2026-02-01 12:10:20','福建古田银耳','食用菌菇','食用菌菇','upload/nongchanpinxinxi_福建古田银耳1.jpg,upload/nongchanpinxinxi_福建古田银耳2.jpg,upload/nongchanpinxinxi_福建古田银耳3.jpg','福建古田','200g/包','2026-02-01','膳食纤维、氨基酸','常温8个月/密封干燥保存','朵形完整、洁白软糯',3,99,99.9,'泡发率高，口感清甜','3005','丰仓','是','',3,3,'2026-02-01 20:10:20',3,0,1,3),(4,'2026-02-01 12:10:20','云南高山小土豆','蔬菜类','蔬菜类','upload/nongchanpinxinxi_云南高山小土豆1.jpg,upload/nongchanpinxinxi_云南高山小土豆2.jpg,upload/nongchanpinxinxi_云南高山小土豆3.jpg','云南曲靖','10斤/袋','2026-02-01','淀粉、钾元素','常温20天/冷藏45天','个头均匀、表皮光滑',4,99,99.9,'沙糯香甜，适合炖炒蒸','3001','果鲜园','是','',4,4,'2026-02-01 20:10:20',4,0,1,4),(5,'2026-02-01 12:10:20','江西赣南脐橙','水果类','水果类','upload/nongchanpinxinxi_江西赣南脐橙1.jpg,upload/nongchanpinxinxi_江西赣南脐橙2.jpg,upload/nongchanpinxinxi_江西赣南脐橙3.jpg','江西赣州','10斤/箱','2026-02-01','维生素C、柠檬酸','常温15天/冷藏30天','果形端正、橙红鲜亮',5,99,99.9,'果肉饱满多汁，酸甜适中','3002','原野农','是','',5,5,'2026-02-01 20:10:20',5,0,1,5),(6,'2026-02-01 12:10:20','内蒙古草原羊肉','畜禽肉类','畜禽肉类','upload/nongchanpinxinxi_内蒙古草原羊肉1.jpg,upload/nongchanpinxinxi_内蒙古草原羊肉2.jpg,upload/nongchanpinxinxi_内蒙古草原羊肉3.jpg','内蒙古锡林郭勒','散装/真空包装','2026-02-01','蛋白质、不饱和脂肪酸','冷藏7天/冷冻6个月','肉质鲜红、脂肪分布均匀',6,99,99.9,'无膻味，肉质鲜嫩','3004','禾田','是','',6,6,'2026-02-01 20:10:20',6,0,1,6),(7,'2026-02-01 12:10:20','河北坝上莜麦','粮食谷物','粮食谷物','upload/nongchanpinxinxi_河北坝上莜麦1.jpg,upload/nongchanpinxinxi_河北坝上莜麦2.jpg,upload/nongchanpinxinxi_河北坝上莜麦3.jpg','河北张家口','15斤/袋','2026-02-01','膳食纤维、蛋白质','常温8个月/密封保存','颗粒均匀、色泽浅黄',7,99,99.9,'口感筋道，适合煮粥磨粉','3007','稻香村','是','',7,7,'2026-02-01 20:10:20',7,0,1,7),(8,'2026-02-01 12:10:20','东北五常大米','粮食谷物','粮食谷物','upload/nongchanpinxinxi_东北五常大米1.jpg,upload/nongchanpinxinxi_东北五常大米2.jpg,upload/nongchanpinxinxi_东北五常大米3.jpg','黑龙江五常','20斤/袋','2026-02-01','碳水化合物、B族维生素','常温6个月/密封保存1年','米粒饱满、色泽洁白',8,98,99.9,'口感软糯弹牙，饭香浓郁','3003','青山农','是','',8,8,'2026-02-01 20:10:20',11,0,1,8);
/*!40000 ALTER TABLE `nongchanpinxinxi` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `orders`
--

DROP TABLE IF EXISTS `orders`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `orders` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `orderid` varchar(200) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '订单编号',
  `goodid` bigint(20) NOT NULL COMMENT '商品id',
  `goodname` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '商品名称',
  `goodtype` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '商品类型',
  `picture` longtext COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '图片',
  `buynumber` int(11) DEFAULT NULL COMMENT '购买数量',
  `price` double DEFAULT NULL COMMENT '单价',
  `total` double DEFAULT NULL COMMENT '总价',
  `type` int(11) DEFAULT NULL COMMENT '支付类型',
  `status` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '订单状态',
  `address` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '地址',
  `tel` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '电话',
  `consignee` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '收货人',
  `remark` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '备注',
  `userid` bigint(20) DEFAULT NULL COMMENT '用户id',
  `tablename` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT 'nongchanpinxinxi' COMMENT '商品表名',
  `logistics` longtext COLLATE utf8mb4_unicode_ci COMMENT '物流',
  `shangjiazhanghao` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '商户名称',
  `sfsh` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT '' COMMENT '是否审核',
  `shhf` longtext COLLATE utf8mb4_unicode_ci COMMENT '审核回复',
  `role` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '用户角色',
  `returnreason` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '退货原因',
  PRIMARY KEY (`id`),
  UNIQUE KEY `orderid` (`orderid`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='订单';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `orders`
--

LOCK TABLES `orders` WRITE;
/*!40000 ALTER TABLE `orders` DISABLE KEYS */;
INSERT INTO `orders` VALUES (1,'2026-02-01 12:22:56','20262120225731914373',8,'东北五常大米','粮食谷物','upload/nongchanpinxinxi_东北五常大米1.jpg',1,99.9,99.9,1,'已支付','宇宙银河系金星1号','13823888881','金某','',11,'nongchanpinxinxi',NULL,'3003','',NULL,'yonghu',NULL);
/*!40000 ALTER TABLE `orders` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `shangjia`
--

DROP TABLE IF EXISTS `shangjia`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `shangjia` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `shangjiazhanghao` varchar(16) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '商家账号',
  `mima` varchar(200) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '密码',
  `shangjiamingcheng` varchar(16) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '商家名称',
  `touxiang` longtext COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '营业执照',
  `fuzeren` varchar(200) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '负责人',
  `lianxidianhua` varchar(32) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '联系电话',
  `sfsh` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT '待审核' COMMENT '是否审核',
  `shhf` longtext COLLATE utf8mb4_unicode_ci COMMENT '审核回复',
  `money` double DEFAULT '0' COMMENT '余额',
  PRIMARY KEY (`id`),
  UNIQUE KEY `shangjiazhanghao` (`shangjiazhanghao`)
) ENGINE=InnoDB AUTO_INCREMENT=29 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='商家';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `shangjia`
--

LOCK TABLES `shangjia` WRITE;
/*!40000 ALTER TABLE `shangjia` DISABLE KEYS */;
INSERT INTO `shangjia` VALUES (21,'2026-02-01 12:10:20','3006','123456','农之源','upload/shangjia_touxiang1.jpg','罗琳','13276543210','是','',200),(22,'2026-02-01 12:10:20','3008','123456','蔬果汇','upload/shangjia_touxiang2.jpg','张鹏','13890123456','是','',200),(23,'2026-02-01 12:10:20','3005','123456','丰仓','upload/shangjia_touxiang3.jpg','宋琳','15187654321','是','',200),(24,'2026-02-01 12:10:20','3001','123456','果鲜园','upload/shangjia_touxiang4.jpg','朱琳','13023456789','是','',200),(25,'2026-02-01 12:10:20','3002','123456','原野农','upload/shangjia_touxiang5.jpg','梁杰','13678901234','是','',200),(26,'2026-02-01 12:10:20','3004','123456','禾田','upload/shangjia_touxiang6.jpg','谢伟','13567890123','是','',200),(27,'2026-02-01 12:10:20','3007','123456','稻香村','upload/shangjia_touxiang7.jpg','郭强','13987654321','是','',200),(28,'2026-02-01 12:10:20','3003','123456','青山农','upload/shangjia_touxiang8.jpg','何敏','15178901234','是','',200);
/*!40000 ALTER TABLE `shangjia` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `smsregistercode`
--

DROP TABLE IF EXISTS `smsregistercode`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `smsregistercode` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `mobile` varchar(200) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '手机',
  `role` varchar(200) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '角色',
  `code` varchar(200) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '验证码',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=9 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='短信验证码';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `smsregistercode`
--

LOCK TABLES `smsregistercode` WRITE;
/*!40000 ALTER TABLE `smsregistercode` DISABLE KEYS */;
INSERT INTO `smsregistercode` VALUES (1,'2026-02-01 12:10:20','手机1','角色1','验证码1'),(2,'2026-02-01 12:10:20','手机2','角色2','验证码2'),(3,'2026-02-01 12:10:20','手机3','角色3','验证码3'),(4,'2026-02-01 12:10:20','手机4','角色4','验证码4'),(5,'2026-02-01 12:10:20','手机5','角色5','验证码5'),(6,'2026-02-01 12:10:20','手机6','角色6','验证码6'),(7,'2026-02-01 12:10:20','手机7','角色7','验证码7'),(8,'2026-02-01 12:10:20','手机8','角色8','验证码8');
/*!40000 ALTER TABLE `smsregistercode` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `storeup`
--

DROP TABLE IF EXISTS `storeup`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `storeup` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `userid` bigint(20) NOT NULL COMMENT '用户id',
  `refid` bigint(20) DEFAULT NULL COMMENT '商品id',
  `tablename` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '表名',
  `name` varchar(200) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '名称',
  `picture` longtext COLLATE utf8mb4_unicode_ci COMMENT '图片',
  `type` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT '1' COMMENT '类型',
  `inteltype` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '推荐类型',
  `remark` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '备注',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='收藏表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `storeup`
--

LOCK TABLES `storeup` WRITE;
/*!40000 ALTER TABLE `storeup` DISABLE KEYS */;
/*!40000 ALTER TABLE `storeup` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `token`
--

DROP TABLE IF EXISTS `token`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `token` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `userid` bigint(20) NOT NULL COMMENT '用户id',
  `username` varchar(100) NOT NULL COMMENT '用户名',
  `tablename` varchar(100) DEFAULT NULL COMMENT '表名',
  `role` varchar(100) DEFAULT NULL COMMENT '角色',
  `token` varchar(255) NOT NULL COMMENT '密码',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '新增时间',
  `expiratedtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '过期时间',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8 COMMENT='token表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `token`
--

LOCK TABLES `token` WRITE;
/*!40000 ALTER TABLE `token` DISABLE KEYS */;
INSERT INTO `token` VALUES (1,11,'101','yonghu','用户','wml69o5tty8bs7agupt7tzhkhwr1ub9g','2026-02-01 12:18:05','2026-02-01 13:22:47'),(2,1,'admin','users','管理员','71hw9no95dver5mfirdhfdmiow45d1ic','2026-02-01 12:18:41','2026-02-01 13:23:09'),(3,25,'3002','shangjia','商家','4fxrl5klhzwyx9oe1td2iwyzkv2f7wrp','2026-02-01 12:19:25','2026-02-01 13:19:26');
/*!40000 ALTER TABLE `token` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `users`
--

DROP TABLE IF EXISTS `users`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `users` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `username` varchar(200) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '用户名',
  `password` varchar(200) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '密码',
  `role` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT '管理员' COMMENT '角色',
  `image` longtext COLLATE utf8mb4_unicode_ci COMMENT '头像',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='管理员';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `users`
--

LOCK TABLES `users` WRITE;
/*!40000 ALTER TABLE `users` DISABLE KEYS */;
INSERT INTO `users` VALUES (1,'2026-02-01 12:10:20','admin','admin','管理员','upload/image1.jpg');
/*!40000 ALTER TABLE `users` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `yonghu`
--

DROP TABLE IF EXISTS `yonghu`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `yonghu` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `yonghuzhanghao` varchar(16) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '用户账号',
  `mima` varchar(200) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '密码',
  `yonghuxingming` varchar(16) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '用户姓名',
  `xingbie` varchar(16) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '性别',
  `nianling` int(11) DEFAULT NULL COMMENT '年龄',
  `touxiang` longtext COLLATE utf8mb4_unicode_ci COMMENT '头像',
  `paypassword` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '支付密码',
  `zhuceshijian` date DEFAULT NULL COMMENT '注册时间',
  `mobile` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '手机号',
  `money` double DEFAULT '0' COMMENT '余额',
  PRIMARY KEY (`id`),
  UNIQUE KEY `yonghuzhanghao` (`yonghuzhanghao`)
) ENGINE=InnoDB AUTO_INCREMENT=19 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='用户';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `yonghu`
--

LOCK TABLES `yonghu` WRITE;
/*!40000 ALTER TABLE `yonghu` DISABLE KEYS */;
INSERT INTO `yonghu` VALUES (11,'2026-02-01 12:10:20','101','123456','赵伟','女',45,'upload/yonghu_touxiang1.jpg','11','2026-02-01','13823888881',100.1),(12,'2026-02-01 12:10:20','105','123456','王磊','女',25,'upload/yonghu_touxiang2.jpg','支付密码2','2026-02-01','13823888882',200),(13,'2026-02-01 12:10:20','106','123456','刘芳','男',41,'upload/yonghu_touxiang3.jpg','支付密码3','2026-02-01','13823888883',200),(14,'2026-02-01 12:10:20','102','123456','赵刚','女',27,'upload/yonghu_touxiang4.jpg','支付密码4','2026-02-01','13823888884',200),(15,'2026-02-01 12:10:20','103','123456','刘敏','男',28,'upload/yonghu_touxiang5.jpg','支付密码5','2026-02-01','13823888885',200),(16,'2026-02-01 12:10:20','108','123456','张雨','女',40,'upload/yonghu_touxiang6.jpg','支付密码6','2026-02-01','13823888886',200),(17,'2026-02-01 12:10:20','104','123456','王明','男',26,'upload/yonghu_touxiang7.jpg','支付密码7','2026-02-01','13823888887',200),(18,'2026-02-01 12:10:20','107','123456','赵敏','男',30,'upload/yonghu_touxiang8.jpg','支付密码8','2026-02-01','13823888888',200);
/*!40000 ALTER TABLE `yonghu` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-02-06 12:30:27
