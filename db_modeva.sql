-- MySQL dump 10.13  Distrib 8.0.30, for Win64 (x86_64)
--
-- Host: localhost    Database: db_modeva
-- ------------------------------------------------------
-- Server version	8.0.30

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!50503 SET NAMES utf8mb4 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;

--
-- Table structure for table `cache`
--

DROP TABLE IF EXISTS `cache`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `cache` (
  `key` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `value` mediumtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `expiration` bigint NOT NULL,
  PRIMARY KEY (`key`),
  KEY `cache_expiration_index` (`expiration`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `cache`
--

LOCK TABLES `cache` WRITE;
/*!40000 ALTER TABLE `cache` DISABLE KEYS */;
/*!40000 ALTER TABLE `cache` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `cache_locks`
--

DROP TABLE IF EXISTS `cache_locks`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `cache_locks` (
  `key` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `owner` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `expiration` bigint NOT NULL,
  PRIMARY KEY (`key`),
  KEY `cache_locks_expiration_index` (`expiration`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `cache_locks`
--

LOCK TABLES `cache_locks` WRITE;
/*!40000 ALTER TABLE `cache_locks` DISABLE KEYS */;
/*!40000 ALTER TABLE `cache_locks` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `categories`
--

DROP TABLE IF EXISTS `categories`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `categories` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `slug` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `description` text COLLATE utf8mb4_unicode_ci,
  `image` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `is_active` tinyint(1) NOT NULL DEFAULT '1',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `categories_name_unique` (`name`),
  UNIQUE KEY `categories_slug_unique` (`slug`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `categories`
--

LOCK TABLES `categories` WRITE;
/*!40000 ALTER TABLE `categories` DISABLE KEYS */;
INSERT INTO `categories` VALUES (1,'Pakaian','pakaian','Koleksi busana pria dan wanita: blazer, kemeja flanel, jeans, dan padu padan kasual premium.','site/dummy/kategori/pakaian.jpg',1,'2026-12-06 04:30:19','2026-12-06 04:30:19'),(2,'Sepatu','sepatu','Alas kaki bergaya minimalis: sneakers kulit putih, boots, dan sepatu harian yang nyaman.','site/dummy/kategori/sepatu.jpg',1,'2026-12-06 04:30:19','2026-12-06 04:30:19'),(3,'Tas','tas','Tas kulit premium dengan potongan rapi untuk kerja maupun acara santai.','site/dummy/kategori/tas.jpg',1,'2026-12-06 04:30:19','2026-12-06 04:30:19');
/*!40000 ALTER TABLE `categories` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `customers`
--

DROP TABLE IF EXISTS `customers`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `customers` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `user_id` bigint unsigned NOT NULL,
  `phone` varchar(25) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `address` text COLLATE utf8mb4_unicode_ci,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `customers_user_id_unique` (`user_id`),
  CONSTRAINT `customers_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=13 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `customers`
--

LOCK TABLES `customers` WRITE;
/*!40000 ALTER TABLE `customers` DISABLE KEYS */;
INSERT INTO `customers` VALUES (1,7,'081234567890','Jl. Kemang Raya No. 18, Jakarta Selatan','2026-12-06 04:30:19','2026-12-06 04:30:19'),(2,8,'081298765432','Jl. Melati No. 5, Depok','2026-12-06 04:30:19','2026-12-06 04:30:19'),(3,9,'081345678901','Jl. Dago Pakar Barat No. 42, Bandung','2026-12-06 04:30:19','2026-12-06 04:30:19'),(4,10,'081567890123','Jl. Darmo Permai Selatan No. 12, Surabaya','2026-12-06 04:30:19','2026-12-06 04:30:19'),(5,11,'081789012345','Jl. Malioboro No. 88, Yogyakarta','2026-12-06 04:30:19','2026-12-06 04:30:19'),(6,12,'081890123456','Jl. Sudirman No. 105, Jakarta Pusat','2026-12-06 04:30:19','2026-12-06 04:30:19'),(7,13,'082112233445','Jl. Pandanaran No. 27, Semarang','2026-12-06 04:30:19','2026-12-06 04:30:19'),(8,14,'082233445566','Jl. Raya Puputan No. 64, Denpasar','2026-12-06 04:30:19','2026-12-06 04:30:19'),(9,15,'085211223344','Jl. Ijen Boulevard No. 9, Malang','2026-12-06 04:30:19','2026-12-06 04:30:19'),(10,16,'085344556677','Jl. Ahmad Yani No. 73, Bekasi','2026-12-06 04:30:19','2026-12-06 04:30:19'),(11,17,'087812345678','Jl. Pajajaran No. 31, Bogor','2026-12-06 04:30:19','2026-12-06 04:30:19'),(12,18,'089612345678','Jl. Sisingamangaraja No. 15, Medan','2026-12-06 04:30:19','2026-12-06 04:30:19');
/*!40000 ALTER TABLE `customers` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `failed_jobs`
--

DROP TABLE IF EXISTS `failed_jobs`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `failed_jobs` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `uuid` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `connection` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `queue` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `payload` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `exception` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `failed_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `failed_jobs_uuid_unique` (`uuid`),
  KEY `failed_jobs_connection_queue_failed_at_index` (`connection`,`queue`,`failed_at`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `failed_jobs`
--

LOCK TABLES `failed_jobs` WRITE;
/*!40000 ALTER TABLE `failed_jobs` DISABLE KEYS */;
/*!40000 ALTER TABLE `failed_jobs` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `job_batches`
--

DROP TABLE IF EXISTS `job_batches`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `job_batches` (
  `id` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `total_jobs` int NOT NULL,
  `pending_jobs` int NOT NULL,
  `failed_jobs` int NOT NULL,
  `failed_job_ids` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `options` mediumtext COLLATE utf8mb4_unicode_ci,
  `cancelled_at` int DEFAULT NULL,
  `created_at` int NOT NULL,
  `finished_at` int DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `job_batches`
--

LOCK TABLES `job_batches` WRITE;
/*!40000 ALTER TABLE `job_batches` DISABLE KEYS */;
/*!40000 ALTER TABLE `job_batches` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `jobs`
--

DROP TABLE IF EXISTS `jobs`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `jobs` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `queue` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `payload` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `attempts` smallint unsigned NOT NULL,
  `reserved_at` int unsigned DEFAULT NULL,
  `available_at` int unsigned NOT NULL,
  `created_at` int unsigned NOT NULL,
  PRIMARY KEY (`id`),
  KEY `jobs_queue_index` (`queue`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `jobs`
--

LOCK TABLES `jobs` WRITE;
/*!40000 ALTER TABLE `jobs` DISABLE KEYS */;
/*!40000 ALTER TABLE `jobs` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `migrations`
--

DROP TABLE IF EXISTS `migrations`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `migrations` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `migration` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `batch` int NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=13 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `migrations`
--

LOCK TABLES `migrations` WRITE;
/*!40000 ALTER TABLE `migrations` DISABLE KEYS */;
INSERT INTO `migrations` VALUES (1,'0001_01_01_000000_create_users_table',1),(2,'0001_01_01_000001_create_cache_table',1),(3,'0001_01_01_000002_create_jobs_table',1),(4,'2026_11_24_000001_create_categories_table',1),(5,'2026_11_24_000002_create_payments_table',1),(6,'2026_11_25_000001_create_customers_table',1),(7,'2026_11_25_000002_create_orders_table',1),(8,'2026_11_25_000003_create_order_items_table',1),(9,'2026_11_26_150518_create_products_table',1),(10,'2026_11_26_150519_create_product_variants_table',1),(11,'2026_11_28_000001_create_shipments_table',1),(12,'2026_11_28_000002_add_site_photo_support',1);
/*!40000 ALTER TABLE `migrations` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `order_items`
--

DROP TABLE IF EXISTS `order_items`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `order_items` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `order_id` bigint unsigned NOT NULL,
  `product_id` bigint unsigned DEFAULT NULL,
  `product_name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `variant` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `quantity` int unsigned NOT NULL,
  `price` bigint unsigned NOT NULL,
  `subtotal` bigint unsigned NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `order_items_order_id_foreign` (`order_id`),
  KEY `order_items_product_id_index` (`product_id`),
  CONSTRAINT `order_items_order_id_foreign` FOREIGN KEY (`order_id`) REFERENCES `orders` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=70 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `order_items`
--

LOCK TABLES `order_items` WRITE;
/*!40000 ALTER TABLE `order_items` DISABLE KEYS */;
INSERT INTO `order_items` VALUES (1,1,NULL,'Kemeja Linen Anak Laki-Laki Pasir','Krem · 8 Tahun',2,225000,450000,'2026-12-06 04:30:19','2026-12-06 04:30:19'),(2,1,NULL,'Celana Chino Anak Katun Twill','Khaki · 8 Tahun',1,200000,200000,'2026-12-06 04:30:19','2026-12-06 04:30:19'),(3,2,NULL,'Dress Midi Linen Kopi','Cokelat Kopi · M',1,690000,690000,'2026-12-06 04:30:19','2026-12-06 04:30:19'),(4,2,NULL,'Blazer Wol Oversize Malam','Hitam · M',1,1200000,1200000,'2026-12-06 04:30:19','2026-12-06 04:30:19'),(5,3,NULL,'Kaos Polo Rajut Dewasa Pria','Navy · L',1,420000,420000,'2026-12-06 04:30:19','2026-12-06 04:30:19'),(6,4,NULL,'Setelan Linen Pasir Dewasa','Krem · M',1,550000,550000,'2026-12-06 04:30:19','2026-12-06 04:30:19'),(7,4,NULL,'Gaun Katun Anak Perempuan Bunga','Sage · 6 Tahun',1,300000,300000,'2026-12-06 04:30:19','2026-12-06 04:30:19'),(8,5,NULL,'Sneakers Kulit Putih Pagi','Putih · 38',1,850000,850000,'2026-12-06 04:30:19','2026-12-06 04:30:19'),(9,5,NULL,'Cardigan Rajut Anak Hangat','Oatmeal · 10 Tahun',2,300000,600000,'2026-12-06 04:30:19','2026-12-06 04:30:19'),(10,6,1,'Blazer Wol Oversize','Arang · S',1,895000,895000,'2026-12-06 04:30:19','2026-12-06 04:30:19'),(11,7,2,'Jeans Denim Lurus','Biru · 30',2,525000,1050000,'2026-12-06 04:30:19','2026-12-06 04:30:19'),(12,7,4,'Boots Suede Coklat','Coklat · 42',3,975000,2925000,'2026-12-06 04:30:19','2026-12-06 04:30:19'),(13,8,3,'Kemeja Flanel Kotak','Coklat · L',3,385000,1155000,'2026-12-06 04:30:19','2026-12-06 04:30:19'),(14,8,5,'Sneakers Kulit Putih','Putih · 38',1,745000,745000,'2026-12-06 04:30:19','2026-12-06 04:30:19'),(15,8,1,'Blazer Wol Oversize','Arang · M',2,895000,1790000,'2026-12-06 04:30:19','2026-12-06 04:30:19'),(16,9,4,'Boots Suede Coklat','Coklat · 40',1,975000,975000,'2026-12-06 04:30:19','2026-12-06 04:30:19'),(17,10,5,'Sneakers Kulit Putih','Putih · 40',2,745000,1490000,'2026-12-06 04:30:19','2026-12-06 04:30:19'),(18,10,1,'Blazer Wol Oversize','Arang · L',3,895000,2685000,'2026-12-06 04:30:19','2026-12-06 04:30:19'),(19,11,6,'Tas Kulit Camel','Camel · Satu Ukuran',3,796000,2388000,'2026-12-06 04:30:19','2026-12-06 04:30:19'),(20,11,2,'Jeans Denim Lurus','Biru · 28',1,525000,525000,'2026-12-06 04:30:19','2026-12-06 04:30:19'),(21,11,4,'Boots Suede Coklat','Coklat · 41',2,975000,1950000,'2026-12-06 04:30:19','2026-12-06 04:30:19'),(22,12,1,'Blazer Wol Oversize','Arang · S',1,895000,895000,'2026-12-06 04:30:19','2026-12-06 04:30:19'),(23,13,2,'Jeans Denim Lurus','Biru · 30',2,525000,1050000,'2026-12-06 04:30:19','2026-12-06 04:30:19'),(24,13,4,'Boots Suede Coklat','Coklat · 42',3,975000,2925000,'2026-12-06 04:30:19','2026-12-06 04:30:19'),(25,14,3,'Kemeja Flanel Kotak','Coklat · L',3,385000,1155000,'2026-12-06 04:30:19','2026-12-06 04:30:19'),(26,14,5,'Sneakers Kulit Putih','Putih · 38',1,745000,745000,'2026-12-06 04:30:19','2026-12-06 04:30:19'),(27,14,1,'Blazer Wol Oversize','Arang · M',2,895000,1790000,'2026-12-06 04:30:19','2026-12-06 04:30:19'),(28,15,4,'Boots Suede Coklat','Coklat · 40',1,975000,975000,'2026-12-06 04:30:19','2026-12-06 04:30:19'),(29,16,5,'Sneakers Kulit Putih','Putih · 40',2,745000,1490000,'2026-12-06 04:30:19','2026-12-06 04:30:19'),(30,16,1,'Blazer Wol Oversize','Arang · L',3,895000,2685000,'2026-12-06 04:30:19','2026-12-06 04:30:19'),(31,17,6,'Tas Kulit Camel','Camel · Satu Ukuran',3,796000,2388000,'2026-12-06 04:30:19','2026-12-06 04:30:19'),(32,17,2,'Jeans Denim Lurus','Biru · 28',1,525000,525000,'2026-12-06 04:30:19','2026-12-06 04:30:19'),(33,17,4,'Boots Suede Coklat','Coklat · 41',2,975000,1950000,'2026-12-06 04:30:19','2026-12-06 04:30:19'),(34,18,1,'Blazer Wol Oversize','Arang · S',1,895000,895000,'2026-12-06 04:30:19','2026-12-06 04:30:19'),(35,19,2,'Jeans Denim Lurus','Biru · 30',2,525000,1050000,'2026-12-06 04:30:19','2026-12-06 04:30:19'),(36,19,4,'Boots Suede Coklat','Coklat · 42',3,975000,2925000,'2026-12-06 04:30:19','2026-12-06 04:30:19'),(37,20,3,'Kemeja Flanel Kotak','Coklat · L',3,385000,1155000,'2026-12-06 04:30:19','2026-12-06 04:30:19'),(38,20,5,'Sneakers Kulit Putih','Putih · 38',1,745000,745000,'2026-12-06 04:30:19','2026-12-06 04:30:19'),(39,20,1,'Blazer Wol Oversize','Arang · M',2,895000,1790000,'2026-12-06 04:30:19','2026-12-06 04:30:19'),(40,21,4,'Boots Suede Coklat','Coklat · 40',1,975000,975000,'2026-12-06 04:30:19','2026-12-06 04:30:19'),(41,22,5,'Sneakers Kulit Putih','Putih · 40',2,745000,1490000,'2026-12-06 04:30:19','2026-12-06 04:30:19'),(42,22,1,'Blazer Wol Oversize','Arang · L',3,895000,2685000,'2026-12-06 04:30:19','2026-12-06 04:30:19'),(43,23,6,'Tas Kulit Camel','Camel · Satu Ukuran',3,796000,2388000,'2026-12-06 04:30:19','2026-12-06 04:30:19'),(44,23,2,'Jeans Denim Lurus','Biru · 28',1,525000,525000,'2026-12-06 04:30:19','2026-12-06 04:30:19'),(45,23,4,'Boots Suede Coklat','Coklat · 41',2,975000,1950000,'2026-12-06 04:30:19','2026-12-06 04:30:19'),(46,24,1,'Blazer Wol Oversize','Arang · S',1,895000,895000,'2026-12-06 04:30:19','2026-12-06 04:30:19'),(47,25,2,'Jeans Denim Lurus','Biru · 30',2,525000,1050000,'2026-12-06 04:30:19','2026-12-06 04:30:19'),(48,25,4,'Boots Suede Coklat','Coklat · 42',3,975000,2925000,'2026-12-06 04:30:19','2026-12-06 04:30:19'),(49,26,3,'Kemeja Flanel Kotak','Coklat · L',3,385000,1155000,'2026-12-06 04:30:19','2026-12-06 04:30:19'),(50,26,5,'Sneakers Kulit Putih','Putih · 38',1,745000,745000,'2026-12-06 04:30:19','2026-12-06 04:30:19'),(51,26,1,'Blazer Wol Oversize','Arang · M',2,895000,1790000,'2026-12-06 04:30:19','2026-12-06 04:30:19'),(52,27,4,'Boots Suede Coklat','Coklat · 40',1,975000,975000,'2026-12-06 04:30:19','2026-12-06 04:30:19'),(53,28,5,'Sneakers Kulit Putih','Putih · 40',2,745000,1490000,'2026-12-06 04:30:19','2026-12-06 04:30:19'),(54,28,1,'Blazer Wol Oversize','Arang · L',3,895000,2685000,'2026-12-06 04:30:19','2026-12-06 04:30:19'),(55,29,6,'Tas Kulit Camel','Camel · Satu Ukuran',3,796000,2388000,'2026-12-06 04:30:19','2026-12-06 04:30:19'),(56,29,2,'Jeans Denim Lurus','Biru · 28',1,525000,525000,'2026-12-06 04:30:19','2026-12-06 04:30:19'),(57,29,4,'Boots Suede Coklat','Coklat · 41',2,975000,1950000,'2026-12-06 04:30:20','2026-12-06 04:30:20'),(58,30,1,'Blazer Wol Oversize','Arang · S',1,895000,895000,'2026-12-06 04:30:20','2026-12-06 04:30:20'),(59,31,2,'Jeans Denim Lurus','Biru · 30',2,525000,1050000,'2026-12-06 04:30:20','2026-12-06 04:30:20'),(60,31,4,'Boots Suede Coklat','Coklat · 42',3,975000,2925000,'2026-12-06 04:30:20','2026-12-06 04:30:20'),(61,32,3,'Kemeja Flanel Kotak','Coklat · L',3,385000,1155000,'2026-12-06 04:30:20','2026-12-06 04:30:20'),(62,32,5,'Sneakers Kulit Putih','Putih · 38',1,745000,745000,'2026-12-06 04:30:20','2026-12-06 04:30:20'),(63,32,1,'Blazer Wol Oversize','Arang · M',2,895000,1790000,'2026-12-06 04:30:20','2026-12-06 04:30:20'),(64,33,4,'Boots Suede Coklat','Coklat · 40',1,975000,975000,'2026-12-06 04:30:20','2026-12-06 04:30:20'),(65,34,5,'Sneakers Kulit Putih','Putih · 40',2,745000,1490000,'2026-12-06 04:30:20','2026-12-06 04:30:20'),(66,34,1,'Blazer Wol Oversize','Arang · L',3,895000,2685000,'2026-12-06 04:30:20','2026-12-06 04:30:20'),(67,35,6,'Tas Kulit Camel','Camel · Satu Ukuran',3,796000,2388000,'2026-12-06 04:30:20','2026-12-06 04:30:20'),(68,35,2,'Jeans Denim Lurus','Biru · 28',1,525000,525000,'2026-12-06 04:30:20','2026-12-06 04:30:20'),(69,35,4,'Boots Suede Coklat','Coklat · 41',2,975000,1950000,'2026-12-06 04:30:20','2026-12-06 04:30:20');
/*!40000 ALTER TABLE `order_items` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `orders`
--

DROP TABLE IF EXISTS `orders`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `orders` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `order_number` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `user_id` bigint unsigned NOT NULL,
  `shipping_address` text COLLATE utf8mb4_unicode_ci,
  `total` bigint unsigned NOT NULL,
  `status` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'menunggu_pembayaran',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `orders_order_number_unique` (`order_number`),
  KEY `orders_user_id_foreign` (`user_id`),
  KEY `orders_status_index` (`status`),
  CONSTRAINT `orders_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=36 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `orders`
--

LOCK TABLES `orders` WRITE;
/*!40000 ALTER TABLE `orders` DISABLE KEYS */;
INSERT INTO `orders` VALUES (1,'MDV-250607',13,'Jl. Pandanaran No. 27, Semarang',650000,'menunggu_pembayaran','2026-12-06 04:30:19','2026-12-06 04:30:19'),(2,'MDV-250608',12,'Jl. Sudirman No. 105, Jakarta Pusat',1890000,'verifikasi_pembayaran','2026-12-06 04:30:19','2026-12-06 04:30:19'),(3,'MDV-250609',11,'Jl. Malioboro No. 88, Yogyakarta',420000,'diproses','2026-12-06 04:30:19','2026-12-06 04:30:19'),(4,'MDV-250610',10,'Jl. Darmo Permai Selatan No. 12, Surabaya',850000,'dikirim','2026-12-06 04:30:19','2026-12-06 04:30:19'),(5,'MDV-250611',9,'Jl. Dago Pakar Barat No. 42, Bandung',1450000,'selesai','2026-12-06 04:30:19','2026-12-06 04:30:19'),(6,'MDV-TRX-001',7,'Jl. Contoh No. 10, Karawang, Jawa Barat',895000,'selesai','2026-10-23 01:00:00','2026-10-23 01:00:00'),(7,'MDV-TRX-002',7,'Jl. Contoh No. 11, Karawang, Jawa Barat',3975000,'selesai','2026-10-25 06:11:00','2026-10-25 06:11:00'),(8,'MDV-TRX-003',7,'Jl. Contoh No. 12, Karawang, Jawa Barat',3690000,'dikirim','2026-10-26 11:22:00','2026-10-26 11:22:00'),(9,'MDV-TRX-004',11,'Jl. Contoh No. 13, Karawang, Jawa Barat',975000,'diproses','2026-10-28 04:33:00','2026-10-28 04:33:00'),(10,'MDV-TRX-005',12,'Jl. Contoh No. 14, Karawang, Jawa Barat',4175000,'dibatalkan','2026-10-29 09:44:00','2026-10-29 09:44:00'),(11,'MDV-TRX-006',13,'Jl. Contoh No. 15, Karawang, Jawa Barat',4863000,'selesai','2026-10-31 02:55:00','2026-10-31 02:55:00'),(12,'MDV-TRX-007',14,'Jl. Contoh No. 16, Karawang, Jawa Barat',895000,'selesai','2026-11-01 07:06:00','2026-11-01 07:06:00'),(13,'MDV-TRX-008',15,'Jl. Contoh No. 17, Karawang, Jawa Barat',3975000,'diproses','2026-11-03 12:17:00','2026-11-03 12:17:00'),(14,'MDV-TRX-009',17,'Jl. Contoh No. 18, Karawang, Jawa Barat',3690000,'menunggu_pembayaran','2026-11-04 05:28:00','2026-11-04 05:28:00'),(15,'MDV-TRX-010',18,'Jl. Contoh No. 19, Karawang, Jawa Barat',975000,'selesai','2026-11-06 10:39:00','2026-11-06 10:39:00'),(16,'MDV-TRX-011',7,'Jl. Contoh No. 20, Karawang, Jawa Barat',4175000,'selesai','2026-11-07 03:50:00','2026-11-07 03:50:00'),(17,'MDV-TRX-012',9,'Jl. Contoh No. 21, Karawang, Jawa Barat',4863000,'dikirim','2026-11-09 08:01:00','2026-11-09 08:01:00'),(18,'MDV-TRX-013',10,'Jl. Contoh No. 22, Karawang, Jawa Barat',895000,'verifikasi_pembayaran','2026-11-10 01:12:00','2026-11-10 01:12:00'),(19,'MDV-TRX-014',11,'Jl. Contoh No. 23, Karawang, Jawa Barat',3975000,'selesai','2026-11-12 06:23:00','2026-11-12 06:23:00'),(20,'MDV-TRX-015',12,'Jl. Contoh No. 24, Karawang, Jawa Barat',3690000,'selesai','2026-11-13 11:34:00','2026-11-13 11:34:00'),(21,'MDV-TRX-016',13,'Jl. Contoh No. 25, Karawang, Jawa Barat',975000,'dikirim','2026-11-15 04:45:00','2026-11-15 04:45:00'),(22,'MDV-TRX-017',14,'Jl. Contoh No. 26, Karawang, Jawa Barat',4175000,'verifikasi_pembayaran','2026-11-16 09:56:00','2026-11-16 09:56:00'),(23,'MDV-TRX-018',15,'Jl. Contoh No. 27, Karawang, Jawa Barat',4863000,'dibatalkan','2026-11-18 02:07:00','2026-11-18 02:07:00'),(24,'MDV-TRX-019',17,'Jl. Contoh No. 28, Karawang, Jawa Barat',895000,'selesai','2026-11-19 07:18:00','2026-11-19 07:18:00'),(25,'MDV-TRX-020',18,'Jl. Contoh No. 29, Karawang, Jawa Barat',3975000,'selesai','2026-11-21 12:29:00','2026-11-21 12:29:00'),(26,'MDV-TRX-021',7,'Jl. Contoh No. 30, Karawang, Jawa Barat',3690000,'diproses','2026-11-22 05:40:00','2026-11-22 05:40:00'),(27,'MDV-TRX-022',9,'Jl. Contoh No. 31, Karawang, Jawa Barat',975000,'menunggu_pembayaran','2026-11-24 10:51:00','2026-11-24 10:51:00'),(28,'MDV-TRX-023',10,'Jl. Contoh No. 32, Karawang, Jawa Barat',4175000,'selesai','2026-11-25 03:02:00','2026-11-25 03:02:00'),(29,'MDV-TRX-024',11,'Jl. Contoh No. 33, Karawang, Jawa Barat',4863000,'selesai','2026-11-27 08:13:00','2026-11-27 08:13:00'),(30,'MDV-TRX-025',12,'Jl. Contoh No. 34, Karawang, Jawa Barat',895000,'diproses','2026-11-28 01:24:00','2026-11-28 01:24:00'),(31,'MDV-TRX-026',13,'Jl. Contoh No. 35, Karawang, Jawa Barat',3975000,'menunggu_pembayaran','2026-11-30 06:35:00','2026-11-30 06:35:00'),(32,'MDV-TRX-027',14,'Jl. Contoh No. 36, Karawang, Jawa Barat',3690000,'selesai','2026-12-01 11:46:00','2026-12-01 11:46:00'),(33,'MDV-TRX-028',15,'Jl. Contoh No. 37, Karawang, Jawa Barat',975000,'selesai','2026-12-03 04:57:00','2026-12-03 04:57:00'),(34,'MDV-TRX-029',17,'Jl. Contoh No. 38, Karawang, Jawa Barat',4175000,'dikirim','2026-12-04 09:08:00','2026-12-04 09:08:00'),(35,'MDV-TRX-030',18,'Jl. Contoh No. 39, Karawang, Jawa Barat',4863000,'verifikasi_pembayaran','2026-12-06 02:19:00','2026-12-06 02:19:00');
/*!40000 ALTER TABLE `orders` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `password_reset_tokens`
--

DROP TABLE IF EXISTS `password_reset_tokens`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `password_reset_tokens` (
  `email` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `token` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`email`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `password_reset_tokens`
--

LOCK TABLES `password_reset_tokens` WRITE;
/*!40000 ALTER TABLE `password_reset_tokens` DISABLE KEYS */;
/*!40000 ALTER TABLE `password_reset_tokens` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `payments`
--

DROP TABLE IF EXISTS `payments`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `payments` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `order_id` bigint unsigned NOT NULL,
  `method` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'transfer',
  `bank_name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `sender_name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `amount` bigint unsigned NOT NULL,
  `proof_path` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `status` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'belum_dibayar',
  `rejection_reason` text COLLATE utf8mb4_unicode_ci,
  `uploaded_at` timestamp NULL DEFAULT NULL,
  `verified_by` bigint unsigned DEFAULT NULL,
  `verified_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `payments_verified_by_foreign` (`verified_by`),
  KEY `payments_order_id_index` (`order_id`),
  KEY `payments_status_index` (`status`),
  CONSTRAINT `payments_verified_by_foreign` FOREIGN KEY (`verified_by`) REFERENCES `users` (`id`) ON DELETE SET NULL
) ENGINE=InnoDB AUTO_INCREMENT=36 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `payments`
--

LOCK TABLES `payments` WRITE;
/*!40000 ALTER TABLE `payments` DISABLE KEYS */;
INSERT INTO `payments` VALUES (1,1,'transfer','BCA','Bagas Wicaksono',650000,NULL,'menunggu_verifikasi',NULL,'2026-12-06 02:30:20',NULL,NULL,'2026-12-06 04:30:20','2026-12-06 04:30:20'),(2,2,'transfer','BCA','Siti Nurhaliza',1890000,NULL,'menunggu_verifikasi',NULL,'2026-12-06 02:30:20',NULL,NULL,'2026-12-06 04:30:20','2026-12-06 04:30:20'),(3,3,'transfer','BCA','Rizky Pratama',420000,NULL,'terverifikasi',NULL,'2026-12-06 02:30:20',1,'2026-12-06 04:30:20','2026-12-06 04:30:20','2026-12-06 04:30:20'),(4,4,'transfer','BCA','Maya Lestari',850000,NULL,'terverifikasi',NULL,'2026-12-06 02:30:20',1,'2026-12-06 04:30:20','2026-12-06 04:30:20','2026-12-06 04:30:20'),(5,5,'transfer','BCA','Anindya Putri',1450000,NULL,'terverifikasi',NULL,'2026-12-06 02:30:20',1,'2026-12-06 04:30:20','2026-12-06 04:30:20','2026-12-06 04:30:20'),(6,6,'transfer','BCA','Pelanggan Modeva',895000,NULL,'belum_dibayar',NULL,NULL,NULL,NULL,'2026-12-06 04:30:20','2026-12-06 04:30:20'),(7,7,'transfer','BCA','Pelanggan Modeva',3975000,NULL,'menunggu_verifikasi',NULL,'2026-12-06 02:30:20',NULL,NULL,'2026-12-06 04:30:20','2026-12-06 04:30:20'),(8,8,'transfer','BCA','Pelanggan Modeva',3690000,NULL,'ditolak','Bukti transfer tidak jelas/buram.','2026-12-06 02:30:20',NULL,NULL,'2026-12-06 04:30:20','2026-12-06 04:30:20'),(9,9,'transfer','BCA','Rizky Pratama',975000,NULL,'terverifikasi',NULL,'2026-12-06 02:30:20',1,'2026-12-06 04:30:20','2026-12-06 04:30:20','2026-12-06 04:30:20'),(10,10,'transfer','BCA','Siti Nurhaliza',4175000,NULL,'ditolak','Bukti transfer tidak jelas/buram.','2026-12-06 02:30:20',NULL,NULL,'2026-12-06 04:30:20','2026-12-06 04:30:20'),(11,11,'transfer','BCA','Bagas Wicaksono',4863000,NULL,'terverifikasi',NULL,'2026-12-06 02:30:20',1,'2026-12-06 04:30:20','2026-12-06 04:30:20','2026-12-06 04:30:20'),(12,12,'transfer','BCA','Dewi Lestari',895000,NULL,'terverifikasi',NULL,'2026-12-06 02:30:20',1,'2026-12-06 04:30:20','2026-12-06 04:30:20','2026-12-06 04:30:20'),(13,13,'transfer','BCA','Eko Prasetyo',3975000,NULL,'terverifikasi',NULL,'2026-12-06 02:30:20',1,'2026-12-06 04:30:20','2026-12-06 04:30:20','2026-12-06 04:30:20'),(14,14,'transfer','BCA','Gita Savitri',3690000,NULL,'terverifikasi',NULL,'2026-12-06 02:30:20',1,'2026-12-06 04:30:20','2026-12-06 04:30:20','2026-12-06 04:30:20'),(15,15,'transfer','BCA','Hendra Gunawan',975000,NULL,'terverifikasi',NULL,'2026-12-06 02:30:20',1,'2026-12-06 04:30:20','2026-12-06 04:30:20','2026-12-06 04:30:20'),(16,16,'transfer','BCA','Pelanggan Modeva',4175000,NULL,'terverifikasi',NULL,'2026-12-06 02:30:20',1,'2026-12-06 04:30:20','2026-12-06 04:30:20','2026-12-06 04:30:20'),(17,17,'transfer','BCA','Anindya Putri',4863000,NULL,'terverifikasi',NULL,'2026-12-06 02:30:20',1,'2026-12-06 04:30:20','2026-12-06 04:30:20','2026-12-06 04:30:20'),(18,18,'transfer','BCA','Maya Lestari',895000,NULL,'menunggu_verifikasi',NULL,'2026-12-06 02:30:20',NULL,NULL,'2026-12-06 04:30:20','2026-12-06 04:30:20'),(19,19,'transfer','BCA','Rizky Pratama',3975000,NULL,'terverifikasi',NULL,'2026-12-06 02:30:20',1,'2026-12-06 04:30:20','2026-12-06 04:30:20','2026-12-06 04:30:20'),(20,20,'transfer','BCA','Siti Nurhaliza',3690000,NULL,'terverifikasi',NULL,'2026-12-06 02:30:20',1,'2026-12-06 04:30:20','2026-12-06 04:30:20','2026-12-06 04:30:20'),(21,21,'transfer','BCA','Bagas Wicaksono',975000,NULL,'terverifikasi',NULL,'2026-12-06 02:30:20',1,'2026-12-06 04:30:20','2026-12-06 04:30:20','2026-12-06 04:30:20'),(22,22,'transfer','BCA','Dewi Lestari',4175000,NULL,'menunggu_verifikasi',NULL,'2026-12-06 02:30:20',NULL,NULL,'2026-12-06 04:30:20','2026-12-06 04:30:20'),(23,23,'transfer','BCA','Eko Prasetyo',4863000,NULL,'ditolak','Bukti transfer tidak jelas/buram.','2026-12-06 02:30:20',NULL,NULL,'2026-12-06 04:30:20','2026-12-06 04:30:20'),(24,24,'transfer','BCA','Gita Savitri',895000,NULL,'terverifikasi',NULL,'2026-12-06 02:30:20',1,'2026-12-06 04:30:20','2026-12-06 04:30:20','2026-12-06 04:30:20'),(25,25,'transfer','BCA','Hendra Gunawan',3975000,NULL,'terverifikasi',NULL,'2026-12-06 02:30:20',1,'2026-12-06 04:30:20','2026-12-06 04:30:20','2026-12-06 04:30:20'),(26,26,'transfer','BCA','Pelanggan Modeva',3690000,NULL,'terverifikasi',NULL,'2026-12-06 02:30:20',1,'2026-12-06 04:30:20','2026-12-06 04:30:20','2026-12-06 04:30:20'),(27,27,'transfer','BCA','Anindya Putri',975000,NULL,'ditolak','Bukti transfer tidak jelas/buram.','2026-12-06 02:30:20',NULL,NULL,'2026-12-06 04:30:20','2026-12-06 04:30:20'),(28,28,'transfer','BCA','Maya Lestari',4175000,NULL,'terverifikasi',NULL,'2026-12-06 02:30:20',1,'2026-12-06 04:30:20','2026-12-06 04:30:20','2026-12-06 04:30:20'),(29,29,'transfer','BCA','Rizky Pratama',4863000,NULL,'terverifikasi',NULL,'2026-12-06 02:30:20',1,'2026-12-06 04:30:20','2026-12-06 04:30:20','2026-12-06 04:30:20'),(30,30,'transfer','BCA','Siti Nurhaliza',895000,NULL,'terverifikasi',NULL,'2026-12-06 02:30:20',1,'2026-12-06 04:30:20','2026-12-06 04:30:20','2026-12-06 04:30:20'),(31,31,'transfer','BCA','Bagas Wicaksono',3975000,NULL,'ditolak','Bukti transfer tidak jelas/buram.','2026-12-06 02:30:20',NULL,NULL,'2026-12-06 04:30:20','2026-12-06 04:30:20'),(32,32,'transfer','BCA','Dewi Lestari',3690000,NULL,'terverifikasi',NULL,'2026-12-06 02:30:20',1,'2026-12-06 04:30:20','2026-12-06 04:30:20','2026-12-06 04:30:20'),(33,33,'transfer','BCA','Eko Prasetyo',975000,NULL,'terverifikasi',NULL,'2026-12-06 02:30:20',1,'2026-12-06 04:30:20','2026-12-06 04:30:20','2026-12-06 04:30:20'),(34,34,'transfer','BCA','Gita Savitri',4175000,NULL,'terverifikasi',NULL,'2026-12-06 02:30:20',1,'2026-12-06 04:30:20','2026-12-06 04:30:20','2026-12-06 04:30:20'),(35,35,'transfer','BCA','Hendra Gunawan',4863000,NULL,'menunggu_verifikasi',NULL,'2026-12-06 02:30:20',NULL,NULL,'2026-12-06 04:30:20','2026-12-06 04:30:20');
/*!40000 ALTER TABLE `payments` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `product_variants`
--

DROP TABLE IF EXISTS `product_variants`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `product_variants` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `product_id` bigint unsigned NOT NULL,
  `color` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `size` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `stock` int unsigned NOT NULL DEFAULT '0',
  `low_stock_threshold` int unsigned NOT NULL DEFAULT '5',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `product_variants_product_id_color_size_unique` (`product_id`,`color`,`size`),
  CONSTRAINT `product_variants_product_id_foreign` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=17 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `product_variants`
--

LOCK TABLES `product_variants` WRITE;
/*!40000 ALTER TABLE `product_variants` DISABLE KEYS */;
INSERT INTO `product_variants` VALUES (1,1,'Arang','S',6,5,'2026-12-06 04:30:19','2026-12-06 04:30:19'),(2,1,'Arang','M',9,5,'2026-12-06 04:30:19','2026-12-06 04:30:19'),(3,1,'Arang','L',3,5,'2026-12-06 04:30:19','2026-12-06 04:30:19'),(4,2,'Biru','28',7,5,'2026-12-06 04:30:19','2026-12-06 04:30:19'),(5,2,'Biru','30',12,5,'2026-12-06 04:30:19','2026-12-06 04:30:19'),(6,2,'Biru','32',0,5,'2026-12-06 04:30:19','2026-12-06 04:30:19'),(7,3,'Coklat','S',10,5,'2026-12-06 04:30:19','2026-12-06 04:30:19'),(8,3,'Coklat','M',8,5,'2026-12-06 04:30:19','2026-12-06 04:30:19'),(9,3,'Coklat','L',4,5,'2026-12-06 04:30:19','2026-12-06 04:30:19'),(10,4,'Coklat','40',5,5,'2026-12-06 04:30:19','2026-12-06 04:30:19'),(11,4,'Coklat','41',6,5,'2026-12-06 04:30:19','2026-12-06 04:30:19'),(12,4,'Coklat','42',2,5,'2026-12-06 04:30:19','2026-12-06 04:30:19'),(13,5,'Putih','38',8,5,'2026-12-06 04:30:19','2026-12-06 04:30:19'),(14,5,'Putih','40',11,5,'2026-12-06 04:30:19','2026-12-06 04:30:19'),(15,5,'Putih','42',0,5,'2026-12-06 04:30:19','2026-12-06 04:30:19'),(16,6,'Camel','Satu Ukuran',9,5,'2026-12-06 04:30:19','2026-12-06 04:30:19');
/*!40000 ALTER TABLE `product_variants` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `products`
--

DROP TABLE IF EXISTS `products`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `products` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `category_id` bigint unsigned NOT NULL,
  `sku` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `slug` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `brand` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `description` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `price` decimal(12,2) unsigned NOT NULL,
  `image` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `is_active` tinyint(1) NOT NULL DEFAULT '1',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `products_sku_unique` (`sku`),
  UNIQUE KEY `products_slug_unique` (`slug`),
  KEY `products_category_id_foreign` (`category_id`),
  CONSTRAINT `products_category_id_foreign` FOREIGN KEY (`category_id`) REFERENCES `categories` (`id`) ON DELETE RESTRICT
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `products`
--

LOCK TABLES `products` WRITE;
/*!40000 ALTER TABLE `products` DISABLE KEYS */;
INSERT INTO `products` VALUES (1,1,'MDV-PAK-001','Blazer Wol Oversize','blazer-wol-oversize','Kala Studio','Blazer wol berpotongan oversize dengan dua kancing, nyaman untuk kerja maupun tampilan santai.',895000.00,'site/dummy/produk/blazer.jpg',1,'2026-12-06 04:30:19','2026-12-06 04:30:19'),(2,1,'MDV-PAK-002','Jeans Denim Lurus','jeans-denim-lurus','Arunika','Jeans denim potongan lurus dengan warna biru medium yang mudah dipadukan.',525000.00,'site/dummy/produk/jeans-biru.jpg',1,'2026-12-06 04:30:19','2026-12-06 04:30:19'),(3,1,'MDV-PAK-003','Kemeja Flanel Kotak','kemeja-flanel-kotak','Nusantara Atelier','Kemeja flanel motif kotak hangat dengan saku dada, bisa dipakai sebagai outer.',385000.00,'site/dummy/produk/kemeja-flannel.jpg',1,'2026-12-06 04:30:19','2026-12-06 04:30:19'),(4,2,'MDV-SPT-001','Boots Suede Coklat','boots-suede-coklat','Lumen','Boots berbahan suede dengan sol tebal yang kuat, cocok untuk aktivitas harian.',975000.00,'site/dummy/produk/boots-coklat.jpg',1,'2026-12-06 04:30:19','2026-12-06 04:30:19'),(5,2,'MDV-SPT-002','Sneakers Kulit Putih','sneakers-kulit-putih','Sora','Sneakers kulit putih minimalis yang serasi untuk gaya kasual maupun semi formal.',745000.00,'site/dummy/produk/sepatu-putih.jpg',1,'2026-12-06 04:30:19','2026-12-06 04:30:19'),(6,3,'MDV-TAS-001','Tas Kulit Camel','tas-kulit-camel','Kala Studio','Tas tangan kulit warna camel dengan penutup berkait emas dan tali panjang yang bisa dilepas.',796000.00,'site/dummy/produk/tas-kulit.jpg',1,'2026-12-06 04:30:19','2026-12-06 04:30:19');
/*!40000 ALTER TABLE `products` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `sessions`
--

DROP TABLE IF EXISTS `sessions`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `sessions` (
  `id` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `user_id` bigint unsigned DEFAULT NULL,
  `ip_address` varchar(45) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `user_agent` text COLLATE utf8mb4_unicode_ci,
  `payload` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `last_activity` int NOT NULL,
  PRIMARY KEY (`id`),
  KEY `sessions_user_id_index` (`user_id`),
  KEY `sessions_last_activity_index` (`last_activity`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `sessions`
--

LOCK TABLES `sessions` WRITE;
/*!40000 ALTER TABLE `sessions` DISABLE KEYS */;
/*!40000 ALTER TABLE `sessions` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `shipments`
--

DROP TABLE IF EXISTS `shipments`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `shipments` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `order_id` bigint unsigned NOT NULL,
  `courier` varchar(80) COLLATE utf8mb4_unicode_ci NOT NULL,
  `tracking_number` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `shipped_at` timestamp NULL DEFAULT NULL,
  `delivered_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `shipments_order_id_unique` (`order_id`),
  CONSTRAINT `shipments_order_id_foreign` FOREIGN KEY (`order_id`) REFERENCES `orders` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=19 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `shipments`
--

LOCK TABLES `shipments` WRITE;
/*!40000 ALTER TABLE `shipments` DISABLE KEYS */;
INSERT INTO `shipments` VALUES (1,6,'JNE','MDV00700000','2026-10-24 01:00:00','2026-10-26 01:00:00','2026-12-06 04:30:19','2026-12-06 04:30:19'),(2,7,'J&T Express','MDV00700001','2026-10-26 06:11:00','2026-10-28 06:11:00','2026-12-06 04:30:19','2026-12-06 04:30:19'),(3,8,'SiCepat','MDV00700002','2026-10-27 11:22:00',NULL,'2026-12-06 04:30:19','2026-12-06 04:30:19'),(4,11,'J&T Express','MDV00700005','2026-11-01 02:55:00','2026-11-03 02:55:00','2026-12-06 04:30:19','2026-12-06 04:30:19'),(5,12,'SiCepat','MDV00700006','2026-11-02 07:06:00','2026-11-04 07:06:00','2026-12-06 04:30:19','2026-12-06 04:30:19'),(6,15,'J&T Express','MDV00700009','2026-11-07 10:39:00','2026-11-09 10:39:00','2026-12-06 04:30:19','2026-12-06 04:30:19'),(7,16,'SiCepat','MDV00700010','2026-11-08 03:50:00','2026-11-10 03:50:00','2026-12-06 04:30:19','2026-12-06 04:30:19'),(8,17,'AnterAja','MDV00700011','2026-11-10 08:01:00',NULL,'2026-12-06 04:30:19','2026-12-06 04:30:19'),(9,19,'J&T Express','MDV00700013','2026-11-13 06:23:00','2026-11-15 06:23:00','2026-12-06 04:30:19','2026-12-06 04:30:19'),(10,20,'SiCepat','MDV00700014','2026-11-14 11:34:00','2026-11-16 11:34:00','2026-12-06 04:30:19','2026-12-06 04:30:19'),(11,21,'AnterAja','MDV00700015','2026-11-16 04:45:00',NULL,'2026-12-06 04:30:19','2026-12-06 04:30:19'),(12,24,'SiCepat','MDV00700018','2026-11-20 07:18:00','2026-11-22 07:18:00','2026-12-06 04:30:19','2026-12-06 04:30:19'),(13,25,'AnterAja','MDV00700019','2026-11-22 12:29:00','2026-11-24 12:29:00','2026-12-06 04:30:19','2026-12-06 04:30:19'),(14,28,'SiCepat','MDV00700022','2026-11-26 03:02:00','2026-11-28 03:02:00','2026-12-06 04:30:19','2026-12-06 04:30:19'),(15,29,'AnterAja','MDV00700023','2026-11-28 08:13:00','2026-11-30 08:13:00','2026-12-06 04:30:20','2026-12-06 04:30:20'),(16,32,'SiCepat','MDV00700026','2026-12-02 11:46:00','2026-12-04 11:46:00','2026-12-06 04:30:20','2026-12-06 04:30:20'),(17,33,'AnterAja','MDV00700027','2026-12-04 04:57:00','2026-12-06 04:30:20','2026-12-06 04:30:20','2026-12-06 04:30:20'),(18,34,'JNE','MDV00700028','2026-12-05 09:08:00',NULL,'2026-12-06 04:30:20','2026-12-06 04:30:20');
/*!40000 ALTER TABLE `shipments` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `site_settings`
--

DROP TABLE IF EXISTS `site_settings`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `site_settings` (
  `key` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `value` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  PRIMARY KEY (`key`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `site_settings`
--

LOCK TABLES `site_settings` WRITE;
/*!40000 ALTER TABLE `site_settings` DISABLE KEYS */;
INSERT INTO `site_settings` VALUES ('hero','site/dummy/beranda/banner-utama.jpg'),('promo','site/dummy/beranda/banner-promo.jpg');
/*!40000 ALTER TABLE `site_settings` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `users`
--

DROP TABLE IF EXISTS `users`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `users` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `email` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `email_verified_at` timestamp NULL DEFAULT NULL,
  `password` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `role` enum('admin','petugas','pelanggan') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'pelanggan',
  `is_active` tinyint(1) NOT NULL DEFAULT '1',
  `remember_token` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `users_email_unique` (`email`)
) ENGINE=InnoDB AUTO_INCREMENT=19 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `users`
--

LOCK TABLES `users` WRITE;
/*!40000 ALTER TABLE `users` DISABLE KEYS */;
INSERT INTO `users` VALUES (1,'Admin Modeva','admin@modeva.test',NULL,'$2y$12$DHN7u4w1ODpypoSJCaU9d.nz6SyBUNuwwR6XxEPmITGujKtZypsr.','admin',1,NULL,'2026-12-06 04:30:08','2026-12-06 04:30:08'),(2,'Admin Operasional','admin2@modeva.test',NULL,'$2y$12$iX8d6N9nXiKUCu8r9doSoOeININ5xqvukqBTL1uBptFwO5dpP4dYK','admin',1,NULL,'2026-12-06 04:30:09','2026-12-06 04:30:09'),(3,'Petugas Modeva','petugas@modeva.test',NULL,'$2y$12$6ll24Ke29ywlfc2d9oBwSubZr2srz37Ub5sCz1ye5VGjlk2kBclwu','petugas',1,NULL,'2026-12-06 04:30:10','2026-12-06 04:30:10'),(4,'Petugas Verifikasi','petugas2@modeva.test',NULL,'$2y$12$LR82aVtdcbGPfoqUMcouY.al.XklvrBLyCJ9Q83jtFpmivFlfn1qa','petugas',1,NULL,'2026-12-06 04:30:10','2026-12-06 04:30:10'),(5,'Petugas Inventori','petugas3@modeva.test',NULL,'$2y$12$lDKIIBQsMRGfcu3d4hrPEeHLs38Qyh.54OuoeJlb7FlO6iFC5z18m','petugas',1,NULL,'2026-12-06 04:30:11','2026-12-06 04:30:11'),(6,'Petugas Nonaktif','petugas.nonaktif@modeva.test',NULL,'$2y$12$6bUCDhr1b.AFS9lIEP6i0e2lw.wND/9ymrJq2eq4gr2Pslwvt2vXy','petugas',0,NULL,'2026-12-06 04:30:11','2026-12-06 04:30:11'),(7,'Pelanggan Modeva','pelanggan@modeva.test',NULL,'$2y$12$HZDKvmhEE4/Jw4Lb8b9eOeZSa7sdkfTHAt96ErW1hHiDt0BARyddm','pelanggan',1,NULL,'2026-12-06 04:30:12','2026-12-06 04:30:12'),(8,'Pelanggan Nonaktif','nonaktif@modeva.test',NULL,'$2y$12$AFtTsdjhwQOcCwC1goxOEeD7pKmk0/uHTB41SKRID0DhaAl9NgZeG','pelanggan',0,NULL,'2026-12-06 04:30:13','2026-12-06 04:30:13'),(9,'Anindya Putri','anindya@modeva.test',NULL,'$2y$12$rizTAagrns5TH03zxti0d.5NhBkn5ldol5cPPswwgqSlry3b1V6ee','pelanggan',1,NULL,'2026-12-06 04:30:13','2026-12-06 04:30:13'),(10,'Maya Lestari','maya@modeva.test',NULL,'$2y$12$EqtUq4fDgT8WQ5sftyMhx.i4LCCJBvOUC6CFG0K4rq6rEfOVj5Yme','pelanggan',1,NULL,'2026-12-06 04:30:14','2026-12-06 04:30:14'),(11,'Rizky Pratama','rizky@modeva.test',NULL,'$2y$12$J3zXr.dacn5fcrQic7dkgex8/Z58256TDqR7iRLHvJYjujmBjqgPW','pelanggan',1,NULL,'2026-12-06 04:30:14','2026-12-06 04:30:14'),(12,'Siti Nurhaliza','siti@modeva.test',NULL,'$2y$12$JwCV.GTASOwI2gt.bJ/nq.U02VRTeSFRUayZ3bfpNjBT8J6amERdy','pelanggan',1,NULL,'2026-12-06 04:30:15','2026-12-06 04:30:15'),(13,'Bagas Wicaksono','bagas@modeva.test',NULL,'$2y$12$cSGlsm0oKJHKkUJoct6vvuwu4sOWnwYcdsEcxp9i2TtAk6gciW6HO','pelanggan',1,NULL,'2026-12-06 04:30:16','2026-12-06 04:30:16'),(14,'Dewi Lestari','dewi@modeva.test',NULL,'$2y$12$gjUKqKtEuXicKPvyJB6eceL/lxXeyxikJe2JgOMdTbUkBPaTYjRV6','pelanggan',1,NULL,'2026-12-06 04:30:16','2026-12-06 04:30:16'),(15,'Eko Prasetyo','eko@modeva.test',NULL,'$2y$12$NRKhH4KSZZ2EsRxovg3kxeKoC96pXOgP0QlKRo1jFdI0w8JyU64j.','pelanggan',1,NULL,'2026-12-06 04:30:17','2026-12-06 04:30:17'),(16,'Fajar Nugraha','fajar@modeva.test',NULL,'$2y$12$DTbwNC4fH4pT4Yp194We5.OLgm//8FPnnkmoP0pioOXxRse.IiswK','pelanggan',0,NULL,'2026-12-06 04:30:17','2026-12-06 04:30:17'),(17,'Gita Savitri','gita@modeva.test',NULL,'$2y$12$EPwo/Jrvw68w6LpvrmgPHuybcNX2Nvo3wOkfp66LRPXZgHjq4wi9G','pelanggan',1,NULL,'2026-12-06 04:30:18','2026-12-06 04:30:18'),(18,'Hendra Gunawan','hendra@modeva.test',NULL,'$2y$12$esaR4s3KdhjJIaQlb2MbZe1HmK20wWNkWph2SRtM8IczPAXkW2b2y','pelanggan',1,NULL,'2026-12-06 04:30:19','2026-12-06 04:30:19');
/*!40000 ALTER TABLE `users` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-12-06 18:33:28
