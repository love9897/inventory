-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: localhost:3306
-- Generation Time: Aug 05, 2026 at 01:15 PM
-- Server version: 8.0.30
-- PHP Version: 8.2.33

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `inventory`
--

-- --------------------------------------------------------

--
-- Table structure for table `cache`
--

CREATE TABLE `cache` (
  `key` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `value` mediumtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `expiration` int NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `cache`
--

INSERT INTO `cache` (`key`, `value`, `expiration`) VALUES
('laravel-cache-products:list:v1:50e4f5d45c2b2662420e0b5fefc13f6acd7abd84', 'O:42:\"Illuminate\\Pagination\\LengthAwarePaginator\":12:{s:8:\"\0*\0items\";O:39:\"Illuminate\\Database\\Eloquent\\Collection\":2:{s:8:\"\0*\0items\";a:15:{i:0;O:18:\"App\\Models\\Product\":33:{s:13:\"\0*\0connection\";s:5:\"mysql\";s:8:\"\0*\0table\";s:8:\"products\";s:13:\"\0*\0primaryKey\";s:2:\"id\";s:10:\"\0*\0keyType\";s:3:\"int\";s:12:\"incrementing\";b:1;s:7:\"\0*\0with\";a:0:{}s:12:\"\0*\0withCount\";a:0:{}s:19:\"preventsLazyLoading\";b:0;s:10:\"\0*\0perPage\";i:15;s:6:\"exists\";b:1;s:18:\"wasRecentlyCreated\";b:0;s:28:\"\0*\0escapeWhenCastingToString\";b:0;s:13:\"\0*\0attributes\";a:12:{s:2:\"id\";i:17;s:9:\"vendor_id\";i:3;s:11:\"category_id\";i:1;s:4:\"name\";s:16:\"Samsung note S22\";s:3:\"sku\";s:10:\"SGS22-0033\";s:11:\"description\";s:44:\"Latest Samsung smartphone with 256GB storage\";s:5:\"price\";s:8:\"69999.99\";s:5:\"stock\";i:25;s:6:\"status\";s:6:\"active\";s:5:\"image\";s:53:\"products/AJsfR8subxmpx1UFJLfgv2qF6dGk2yBhp0EQXTDT.png\";s:10:\"created_at\";s:19:\"2026-08-05 09:14:46\";s:10:\"updated_at\";s:19:\"2026-08-05 09:14:46\";}s:11:\"\0*\0original\";a:12:{s:2:\"id\";i:17;s:9:\"vendor_id\";i:3;s:11:\"category_id\";i:1;s:4:\"name\";s:16:\"Samsung note S22\";s:3:\"sku\";s:10:\"SGS22-0033\";s:11:\"description\";s:44:\"Latest Samsung smartphone with 256GB storage\";s:5:\"price\";s:8:\"69999.99\";s:5:\"stock\";i:25;s:6:\"status\";s:6:\"active\";s:5:\"image\";s:53:\"products/AJsfR8subxmpx1UFJLfgv2qF6dGk2yBhp0EQXTDT.png\";s:10:\"created_at\";s:19:\"2026-08-05 09:14:46\";s:10:\"updated_at\";s:19:\"2026-08-05 09:14:46\";}s:10:\"\0*\0changes\";a:0:{}s:11:\"\0*\0previous\";a:0:{}s:8:\"\0*\0casts\";a:2:{s:5:\"price\";s:9:\"decimal:2\";s:5:\"stock\";s:7:\"integer\";}s:17:\"\0*\0classCastCache\";a:0:{}s:21:\"\0*\0attributeCastCache\";a:0:{}s:13:\"\0*\0dateFormat\";N;s:10:\"\0*\0appends\";a:0:{}s:19:\"\0*\0dispatchesEvents\";a:0:{}s:14:\"\0*\0observables\";a:0:{}s:12:\"\0*\0relations\";a:1:{s:8:\"category\";O:19:\"App\\Models\\Category\":33:{s:13:\"\0*\0connection\";s:5:\"mysql\";s:8:\"\0*\0table\";s:10:\"categories\";s:13:\"\0*\0primaryKey\";s:2:\"id\";s:10:\"\0*\0keyType\";s:3:\"int\";s:12:\"incrementing\";b:1;s:7:\"\0*\0with\";a:0:{}s:12:\"\0*\0withCount\";a:0:{}s:19:\"preventsLazyLoading\";b:0;s:10:\"\0*\0perPage\";i:15;s:6:\"exists\";b:1;s:18:\"wasRecentlyCreated\";b:0;s:28:\"\0*\0escapeWhenCastingToString\";b:0;s:13:\"\0*\0attributes\";a:4:{s:2:\"id\";i:1;s:4:\"name\";s:11:\"Electronics\";s:10:\"created_at\";s:19:\"2026-08-05 04:20:56\";s:10:\"updated_at\";s:19:\"2026-08-05 04:20:56\";}s:11:\"\0*\0original\";a:4:{s:2:\"id\";i:1;s:4:\"name\";s:11:\"Electronics\";s:10:\"created_at\";s:19:\"2026-08-05 04:20:56\";s:10:\"updated_at\";s:19:\"2026-08-05 04:20:56\";}s:10:\"\0*\0changes\";a:0:{}s:11:\"\0*\0previous\";a:0:{}s:8:\"\0*\0casts\";a:0:{}s:17:\"\0*\0classCastCache\";a:0:{}s:21:\"\0*\0attributeCastCache\";a:0:{}s:13:\"\0*\0dateFormat\";N;s:10:\"\0*\0appends\";a:0:{}s:19:\"\0*\0dispatchesEvents\";a:0:{}s:14:\"\0*\0observables\";a:0:{}s:12:\"\0*\0relations\";a:0:{}s:10:\"\0*\0touches\";a:0:{}s:27:\"\0*\0relationAutoloadCallback\";N;s:26:\"\0*\0relationAutoloadContext\";N;s:10:\"timestamps\";b:1;s:13:\"usesUniqueIds\";b:0;s:9:\"\0*\0hidden\";a:0:{}s:10:\"\0*\0visible\";a:0:{}s:11:\"\0*\0fillable\";a:1:{i:0;s:4:\"name\";}s:10:\"\0*\0guarded\";a:1:{i:0;s:1:\"*\";}}}s:10:\"\0*\0touches\";a:0:{}s:27:\"\0*\0relationAutoloadCallback\";N;s:26:\"\0*\0relationAutoloadContext\";N;s:10:\"timestamps\";b:1;s:13:\"usesUniqueIds\";b:0;s:9:\"\0*\0hidden\";a:0:{}s:10:\"\0*\0visible\";a:0:{}s:11:\"\0*\0fillable\";a:9:{i:0;s:9:\"vendor_id\";i:1;s:11:\"category_id\";i:2;s:4:\"name\";i:3;s:3:\"sku\";i:4;s:11:\"description\";i:5;s:5:\"price\";i:6;s:5:\"stock\";i:7;s:6:\"status\";i:8;s:5:\"image\";}s:10:\"\0*\0guarded\";a:1:{i:0;s:1:\"*\";}}i:1;O:18:\"App\\Models\\Product\":33:{s:13:\"\0*\0connection\";s:5:\"mysql\";s:8:\"\0*\0table\";s:8:\"products\";s:13:\"\0*\0primaryKey\";s:2:\"id\";s:10:\"\0*\0keyType\";s:3:\"int\";s:12:\"incrementing\";b:1;s:7:\"\0*\0with\";a:0:{}s:12:\"\0*\0withCount\";a:0:{}s:19:\"preventsLazyLoading\";b:0;s:10:\"\0*\0perPage\";i:15;s:6:\"exists\";b:1;s:18:\"wasRecentlyCreated\";b:0;s:28:\"\0*\0escapeWhenCastingToString\";b:0;s:13:\"\0*\0attributes\";a:12:{s:2:\"id\";i:16;s:9:\"vendor_id\";i:3;s:11:\"category_id\";i:1;s:4:\"name\";s:18:\"Samsung Galaxy S22\";s:3:\"sku\";s:9:\"SGS22-002\";s:11:\"description\";s:44:\"Latest Samsung smartphone with 256GB storage\";s:5:\"price\";s:8:\"69999.99\";s:5:\"stock\";i:25;s:6:\"status\";s:6:\"active\";s:5:\"image\";s:53:\"products/kTV2MuzwfYjrf1nt1GGjywOj3gexC4Is1Cx4qfui.png\";s:10:\"created_at\";s:19:\"2026-08-05 08:35:53\";s:10:\"updated_at\";s:19:\"2026-08-05 08:35:53\";}s:11:\"\0*\0original\";a:12:{s:2:\"id\";i:16;s:9:\"vendor_id\";i:3;s:11:\"category_id\";i:1;s:4:\"name\";s:18:\"Samsung Galaxy S22\";s:3:\"sku\";s:9:\"SGS22-002\";s:11:\"description\";s:44:\"Latest Samsung smartphone with 256GB storage\";s:5:\"price\";s:8:\"69999.99\";s:5:\"stock\";i:25;s:6:\"status\";s:6:\"active\";s:5:\"image\";s:53:\"products/kTV2MuzwfYjrf1nt1GGjywOj3gexC4Is1Cx4qfui.png\";s:10:\"created_at\";s:19:\"2026-08-05 08:35:53\";s:10:\"updated_at\";s:19:\"2026-08-05 08:35:53\";}s:10:\"\0*\0changes\";a:0:{}s:11:\"\0*\0previous\";a:0:{}s:8:\"\0*\0casts\";a:2:{s:5:\"price\";s:9:\"decimal:2\";s:5:\"stock\";s:7:\"integer\";}s:17:\"\0*\0classCastCache\";a:0:{}s:21:\"\0*\0attributeCastCache\";a:0:{}s:13:\"\0*\0dateFormat\";N;s:10:\"\0*\0appends\";a:0:{}s:19:\"\0*\0dispatchesEvents\";a:0:{}s:14:\"\0*\0observables\";a:0:{}s:12:\"\0*\0relations\";a:1:{s:8:\"category\";r:55;}s:10:\"\0*\0touches\";a:0:{}s:27:\"\0*\0relationAutoloadCallback\";N;s:26:\"\0*\0relationAutoloadContext\";N;s:10:\"timestamps\";b:1;s:13:\"usesUniqueIds\";b:0;s:9:\"\0*\0hidden\";a:0:{}s:10:\"\0*\0visible\";a:0:{}s:11:\"\0*\0fillable\";a:9:{i:0;s:9:\"vendor_id\";i:1;s:11:\"category_id\";i:2;s:4:\"name\";i:3;s:3:\"sku\";i:4;s:11:\"description\";i:5;s:5:\"price\";i:6;s:5:\"stock\";i:7;s:6:\"status\";i:8;s:5:\"image\";}s:10:\"\0*\0guarded\";a:1:{i:0;s:1:\"*\";}}i:2;O:18:\"App\\Models\\Product\":33:{s:13:\"\0*\0connection\";s:5:\"mysql\";s:8:\"\0*\0table\";s:8:\"products\";s:13:\"\0*\0primaryKey\";s:2:\"id\";s:10:\"\0*\0keyType\";s:3:\"int\";s:12:\"incrementing\";b:1;s:7:\"\0*\0with\";a:0:{}s:12:\"\0*\0withCount\";a:0:{}s:19:\"preventsLazyLoading\";b:0;s:10:\"\0*\0perPage\";i:15;s:6:\"exists\";b:1;s:18:\"wasRecentlyCreated\";b:0;s:28:\"\0*\0escapeWhenCastingToString\";b:0;s:13:\"\0*\0attributes\";a:12:{s:2:\"id\";i:15;s:9:\"vendor_id\";i:3;s:11:\"category_id\";i:1;s:4:\"name\";s:18:\"Samsung Galaxy S23\";s:3:\"sku\";s:9:\"SGS23-002\";s:11:\"description\";s:44:\"Latest Samsung smartphone with 256GB storage\";s:5:\"price\";s:8:\"69999.99\";s:5:\"stock\";i:25;s:6:\"status\";s:6:\"active\";s:5:\"image\";s:53:\"products/dVRCY28yHe48p54D5giAM11ddMGvTnCetyzFQVKS.png\";s:10:\"created_at\";s:19:\"2026-08-05 08:29:51\";s:10:\"updated_at\";s:19:\"2026-08-05 08:29:51\";}s:11:\"\0*\0original\";a:12:{s:2:\"id\";i:15;s:9:\"vendor_id\";i:3;s:11:\"category_id\";i:1;s:4:\"name\";s:18:\"Samsung Galaxy S23\";s:3:\"sku\";s:9:\"SGS23-002\";s:11:\"description\";s:44:\"Latest Samsung smartphone with 256GB storage\";s:5:\"price\";s:8:\"69999.99\";s:5:\"stock\";i:25;s:6:\"status\";s:6:\"active\";s:5:\"image\";s:53:\"products/dVRCY28yHe48p54D5giAM11ddMGvTnCetyzFQVKS.png\";s:10:\"created_at\";s:19:\"2026-08-05 08:29:51\";s:10:\"updated_at\";s:19:\"2026-08-05 08:29:51\";}s:10:\"\0*\0changes\";a:0:{}s:11:\"\0*\0previous\";a:0:{}s:8:\"\0*\0casts\";a:2:{s:5:\"price\";s:9:\"decimal:2\";s:5:\"stock\";s:7:\"integer\";}s:17:\"\0*\0classCastCache\";a:0:{}s:21:\"\0*\0attributeCastCache\";a:0:{}s:13:\"\0*\0dateFormat\";N;s:10:\"\0*\0appends\";a:0:{}s:19:\"\0*\0dispatchesEvents\";a:0:{}s:14:\"\0*\0observables\";a:0:{}s:12:\"\0*\0relations\";a:1:{s:8:\"category\";r:55;}s:10:\"\0*\0touches\";a:0:{}s:27:\"\0*\0relationAutoloadCallback\";N;s:26:\"\0*\0relationAutoloadContext\";N;s:10:\"timestamps\";b:1;s:13:\"usesUniqueIds\";b:0;s:9:\"\0*\0hidden\";a:0:{}s:10:\"\0*\0visible\";a:0:{}s:11:\"\0*\0fillable\";a:9:{i:0;s:9:\"vendor_id\";i:1;s:11:\"category_id\";i:2;s:4:\"name\";i:3;s:3:\"sku\";i:4;s:11:\"description\";i:5;s:5:\"price\";i:6;s:5:\"stock\";i:7;s:6:\"status\";i:8;s:5:\"image\";}s:10:\"\0*\0guarded\";a:1:{i:0;s:1:\"*\";}}i:3;O:18:\"App\\Models\\Product\":33:{s:13:\"\0*\0connection\";s:5:\"mysql\";s:8:\"\0*\0table\";s:8:\"products\";s:13:\"\0*\0primaryKey\";s:2:\"id\";s:10:\"\0*\0keyType\";s:3:\"int\";s:12:\"incrementing\";b:1;s:7:\"\0*\0with\";a:0:{}s:12:\"\0*\0withCount\";a:0:{}s:19:\"preventsLazyLoading\";b:0;s:10:\"\0*\0perPage\";i:15;s:6:\"exists\";b:1;s:18:\"wasRecentlyCreated\";b:0;s:28:\"\0*\0escapeWhenCastingToString\";b:0;s:13:\"\0*\0attributes\";a:12:{s:2:\"id\";i:3;s:9:\"vendor_id\";i:3;s:11:\"category_id\";i:1;s:4:\"name\";s:29:\"Wireless Bluetooth Headphones\";s:3:\"sku\";s:13:\"DEMO-HEAD-001\";s:11:\"description\";s:44:\"Demo product: Wireless Bluetooth Headphones.\";s:5:\"price\";s:7:\"2499.00\";s:5:\"stock\";i:35;s:6:\"status\";s:6:\"active\";s:5:\"image\";N;s:10:\"created_at\";s:19:\"2026-08-05 07:02:15\";s:10:\"updated_at\";s:19:\"2026-08-05 08:02:54\";}s:11:\"\0*\0original\";a:12:{s:2:\"id\";i:3;s:9:\"vendor_id\";i:3;s:11:\"category_id\";i:1;s:4:\"name\";s:29:\"Wireless Bluetooth Headphones\";s:3:\"sku\";s:13:\"DEMO-HEAD-001\";s:11:\"description\";s:44:\"Demo product: Wireless Bluetooth Headphones.\";s:5:\"price\";s:7:\"2499.00\";s:5:\"stock\";i:35;s:6:\"status\";s:6:\"active\";s:5:\"image\";N;s:10:\"created_at\";s:19:\"2026-08-05 07:02:15\";s:10:\"updated_at\";s:19:\"2026-08-05 08:02:54\";}s:10:\"\0*\0changes\";a:0:{}s:11:\"\0*\0previous\";a:0:{}s:8:\"\0*\0casts\";a:2:{s:5:\"price\";s:9:\"decimal:2\";s:5:\"stock\";s:7:\"integer\";}s:17:\"\0*\0classCastCache\";a:0:{}s:21:\"\0*\0attributeCastCache\";a:0:{}s:13:\"\0*\0dateFormat\";N;s:10:\"\0*\0appends\";a:0:{}s:19:\"\0*\0dispatchesEvents\";a:0:{}s:14:\"\0*\0observables\";a:0:{}s:12:\"\0*\0relations\";a:1:{s:8:\"category\";r:55;}s:10:\"\0*\0touches\";a:0:{}s:27:\"\0*\0relationAutoloadCallback\";N;s:26:\"\0*\0relationAutoloadContext\";N;s:10:\"timestamps\";b:1;s:13:\"usesUniqueIds\";b:0;s:9:\"\0*\0hidden\";a:0:{}s:10:\"\0*\0visible\";a:0:{}s:11:\"\0*\0fillable\";a:9:{i:0;s:9:\"vendor_id\";i:1;s:11:\"category_id\";i:2;s:4:\"name\";i:3;s:3:\"sku\";i:4;s:11:\"description\";i:5;s:5:\"price\";i:6;s:5:\"stock\";i:7;s:6:\"status\";i:8;s:5:\"image\";}s:10:\"\0*\0guarded\";a:1:{i:0;s:1:\"*\";}}i:4;O:18:\"App\\Models\\Product\":33:{s:13:\"\0*\0connection\";s:5:\"mysql\";s:8:\"\0*\0table\";s:8:\"products\";s:13:\"\0*\0primaryKey\";s:2:\"id\";s:10:\"\0*\0keyType\";s:3:\"int\";s:12:\"incrementing\";b:1;s:7:\"\0*\0with\";a:0:{}s:12:\"\0*\0withCount\";a:0:{}s:19:\"preventsLazyLoading\";b:0;s:10:\"\0*\0perPage\";i:15;s:6:\"exists\";b:1;s:18:\"wasRecentlyCreated\";b:0;s:28:\"\0*\0escapeWhenCastingToString\";b:0;s:13:\"\0*\0attributes\";a:12:{s:2:\"id\";i:4;s:9:\"vendor_id\";i:3;s:11:\"category_id\";i:1;s:4:\"name\";s:19:\"Mechanical Keyboard\";s:3:\"sku\";s:13:\"DEMO-KEYB-002\";s:11:\"description\";s:34:\"Demo product: Mechanical Keyboard.\";s:5:\"price\";s:7:\"3299.00\";s:5:\"stock\";i:18;s:6:\"status\";s:6:\"active\";s:5:\"image\";N;s:10:\"created_at\";s:19:\"2026-08-05 07:02:15\";s:10:\"updated_at\";s:19:\"2026-08-05 07:02:15\";}s:11:\"\0*\0original\";a:12:{s:2:\"id\";i:4;s:9:\"vendor_id\";i:3;s:11:\"category_id\";i:1;s:4:\"name\";s:19:\"Mechanical Keyboard\";s:3:\"sku\";s:13:\"DEMO-KEYB-002\";s:11:\"description\";s:34:\"Demo product: Mechanical Keyboard.\";s:5:\"price\";s:7:\"3299.00\";s:5:\"stock\";i:18;s:6:\"status\";s:6:\"active\";s:5:\"image\";N;s:10:\"created_at\";s:19:\"2026-08-05 07:02:15\";s:10:\"updated_at\";s:19:\"2026-08-05 07:02:15\";}s:10:\"\0*\0changes\";a:0:{}s:11:\"\0*\0previous\";a:0:{}s:8:\"\0*\0casts\";a:2:{s:5:\"price\";s:9:\"decimal:2\";s:5:\"stock\";s:7:\"integer\";}s:17:\"\0*\0classCastCache\";a:0:{}s:21:\"\0*\0attributeCastCache\";a:0:{}s:13:\"\0*\0dateFormat\";N;s:10:\"\0*\0appends\";a:0:{}s:19:\"\0*\0dispatchesEvents\";a:0:{}s:14:\"\0*\0observables\";a:0:{}s:12:\"\0*\0relations\";a:1:{s:8:\"category\";r:55;}s:10:\"\0*\0touches\";a:0:{}s:27:\"\0*\0relationAutoloadCallback\";N;s:26:\"\0*\0relationAutoloadContext\";N;s:10:\"timestamps\";b:1;s:13:\"usesUniqueIds\";b:0;s:9:\"\0*\0hidden\";a:0:{}s:10:\"\0*\0visible\";a:0:{}s:11:\"\0*\0fillable\";a:9:{i:0;s:9:\"vendor_id\";i:1;s:11:\"category_id\";i:2;s:4:\"name\";i:3;s:3:\"sku\";i:4;s:11:\"description\";i:5;s:5:\"price\";i:6;s:5:\"stock\";i:7;s:6:\"status\";i:8;s:5:\"image\";}s:10:\"\0*\0guarded\";a:1:{i:0;s:1:\"*\";}}i:5;O:18:\"App\\Models\\Product\":33:{s:13:\"\0*\0connection\";s:5:\"mysql\";s:8:\"\0*\0table\";s:8:\"products\";s:13:\"\0*\0primaryKey\";s:2:\"id\";s:10:\"\0*\0keyType\";s:3:\"int\";s:12:\"incrementing\";b:1;s:7:\"\0*\0with\";a:0:{}s:12:\"\0*\0withCount\";a:0:{}s:19:\"preventsLazyLoading\";b:0;s:10:\"\0*\0perPage\";i:15;s:6:\"exists\";b:1;s:18:\"wasRecentlyCreated\";b:0;s:28:\"\0*\0escapeWhenCastingToString\";b:0;s:13:\"\0*\0attributes\";a:12:{s:2:\"id\";i:5;s:9:\"vendor_id\";i:3;s:11:\"category_id\";i:2;s:4:\"name\";s:24:\"Cotton Crew Neck T-Shirt\";s:3:\"sku\";s:13:\"DEMO-TSHR-003\";s:11:\"description\";s:39:\"Demo product: Cotton Crew Neck T-Shirt.\";s:5:\"price\";s:6:\"599.00\";s:5:\"stock\";i:78;s:6:\"status\";s:6:\"active\";s:5:\"image\";N;s:10:\"created_at\";s:19:\"2026-08-05 07:02:15\";s:10:\"updated_at\";s:19:\"2026-08-05 11:09:42\";}s:11:\"\0*\0original\";a:12:{s:2:\"id\";i:5;s:9:\"vendor_id\";i:3;s:11:\"category_id\";i:2;s:4:\"name\";s:24:\"Cotton Crew Neck T-Shirt\";s:3:\"sku\";s:13:\"DEMO-TSHR-003\";s:11:\"description\";s:39:\"Demo product: Cotton Crew Neck T-Shirt.\";s:5:\"price\";s:6:\"599.00\";s:5:\"stock\";i:78;s:6:\"status\";s:6:\"active\";s:5:\"image\";N;s:10:\"created_at\";s:19:\"2026-08-05 07:02:15\";s:10:\"updated_at\";s:19:\"2026-08-05 11:09:42\";}s:10:\"\0*\0changes\";a:0:{}s:11:\"\0*\0previous\";a:0:{}s:8:\"\0*\0casts\";a:2:{s:5:\"price\";s:9:\"decimal:2\";s:5:\"stock\";s:7:\"integer\";}s:17:\"\0*\0classCastCache\";a:0:{}s:21:\"\0*\0attributeCastCache\";a:0:{}s:13:\"\0*\0dateFormat\";N;s:10:\"\0*\0appends\";a:0:{}s:19:\"\0*\0dispatchesEvents\";a:0:{}s:14:\"\0*\0observables\";a:0:{}s:12:\"\0*\0relations\";a:1:{s:8:\"category\";O:19:\"App\\Models\\Category\":33:{s:13:\"\0*\0connection\";s:5:\"mysql\";s:8:\"\0*\0table\";s:10:\"categories\";s:13:\"\0*\0primaryKey\";s:2:\"id\";s:10:\"\0*\0keyType\";s:3:\"int\";s:12:\"incrementing\";b:1;s:7:\"\0*\0with\";a:0:{}s:12:\"\0*\0withCount\";a:0:{}s:19:\"preventsLazyLoading\";b:0;s:10:\"\0*\0perPage\";i:15;s:6:\"exists\";b:1;s:18:\"wasRecentlyCreated\";b:0;s:28:\"\0*\0escapeWhenCastingToString\";b:0;s:13:\"\0*\0attributes\";a:4:{s:2:\"id\";i:2;s:4:\"name\";s:8:\"Clothing\";s:10:\"created_at\";s:19:\"2026-08-05 04:20:56\";s:10:\"updated_at\";s:19:\"2026-08-05 04:20:56\";}s:11:\"\0*\0original\";a:4:{s:2:\"id\";i:2;s:4:\"name\";s:8:\"Clothing\";s:10:\"created_at\";s:19:\"2026-08-05 04:20:56\";s:10:\"updated_at\";s:19:\"2026-08-05 04:20:56\";}s:10:\"\0*\0changes\";a:0:{}s:11:\"\0*\0previous\";a:0:{}s:8:\"\0*\0casts\";a:0:{}s:17:\"\0*\0classCastCache\";a:0:{}s:21:\"\0*\0attributeCastCache\";a:0:{}s:13:\"\0*\0dateFormat\";N;s:10:\"\0*\0appends\";a:0:{}s:19:\"\0*\0dispatchesEvents\";a:0:{}s:14:\"\0*\0observables\";a:0:{}s:12:\"\0*\0relations\";a:0:{}s:10:\"\0*\0touches\";a:0:{}s:27:\"\0*\0relationAutoloadCallback\";N;s:26:\"\0*\0relationAutoloadContext\";N;s:10:\"timestamps\";b:1;s:13:\"usesUniqueIds\";b:0;s:9:\"\0*\0hidden\";a:0:{}s:10:\"\0*\0visible\";a:0:{}s:11:\"\0*\0fillable\";a:1:{i:0;s:4:\"name\";}s:10:\"\0*\0guarded\";a:1:{i:0;s:1:\"*\";}}}s:10:\"\0*\0touches\";a:0:{}s:27:\"\0*\0relationAutoloadCallback\";N;s:26:\"\0*\0relationAutoloadContext\";N;s:10:\"timestamps\";b:1;s:13:\"usesUniqueIds\";b:0;s:9:\"\0*\0hidden\";a:0:{}s:10:\"\0*\0visible\";a:0:{}s:11:\"\0*\0fillable\";a:9:{i:0;s:9:\"vendor_id\";i:1;s:11:\"category_id\";i:2;s:4:\"name\";i:3;s:3:\"sku\";i:4;s:11:\"description\";i:5;s:5:\"price\";i:6;s:5:\"stock\";i:7;s:6:\"status\";i:8;s:5:\"image\";}s:10:\"\0*\0guarded\";a:1:{i:0;s:1:\"*\";}}i:6;O:18:\"App\\Models\\Product\":33:{s:13:\"\0*\0connection\";s:5:\"mysql\";s:8:\"\0*\0table\";s:8:\"products\";s:13:\"\0*\0primaryKey\";s:2:\"id\";s:10:\"\0*\0keyType\";s:3:\"int\";s:12:\"incrementing\";b:1;s:7:\"\0*\0with\";a:0:{}s:12:\"\0*\0withCount\";a:0:{}s:19:\"preventsLazyLoading\";b:0;s:10:\"\0*\0perPage\";i:15;s:6:\"exists\";b:1;s:18:\"wasRecentlyCreated\";b:0;s:28:\"\0*\0escapeWhenCastingToString\";b:0;s:13:\"\0*\0attributes\";a:12:{s:2:\"id\";i:6;s:9:\"vendor_id\";i:3;s:11:\"category_id\";i:2;s:4:\"name\";s:20:\"Slim Fit Denim Jeans\";s:3:\"sku\";s:13:\"DEMO-JEAN-004\";s:11:\"description\";s:35:\"Demo product: Slim Fit Denim Jeans.\";s:5:\"price\";s:7:\"1899.00\";s:5:\"stock\";i:42;s:6:\"status\";s:6:\"active\";s:5:\"image\";N;s:10:\"created_at\";s:19:\"2026-08-05 07:02:15\";s:10:\"updated_at\";s:19:\"2026-08-05 07:02:15\";}s:11:\"\0*\0original\";a:12:{s:2:\"id\";i:6;s:9:\"vendor_id\";i:3;s:11:\"category_id\";i:2;s:4:\"name\";s:20:\"Slim Fit Denim Jeans\";s:3:\"sku\";s:13:\"DEMO-JEAN-004\";s:11:\"description\";s:35:\"Demo product: Slim Fit Denim Jeans.\";s:5:\"price\";s:7:\"1899.00\";s:5:\"stock\";i:42;s:6:\"status\";s:6:\"active\";s:5:\"image\";N;s:10:\"created_at\";s:19:\"2026-08-05 07:02:15\";s:10:\"updated_at\";s:19:\"2026-08-05 07:02:15\";}s:10:\"\0*\0changes\";a:0:{}s:11:\"\0*\0previous\";a:0:{}s:8:\"\0*\0casts\";a:2:{s:5:\"price\";s:9:\"decimal:2\";s:5:\"stock\";s:7:\"integer\";}s:17:\"\0*\0classCastCache\";a:0:{}s:21:\"\0*\0attributeCastCache\";a:0:{}s:13:\"\0*\0dateFormat\";N;s:10:\"\0*\0appends\";a:0:{}s:19:\"\0*\0dispatchesEvents\";a:0:{}s:14:\"\0*\0observables\";a:0:{}s:12:\"\0*\0relations\";a:1:{s:8:\"category\";r:453;}s:10:\"\0*\0touches\";a:0:{}s:27:\"\0*\0relationAutoloadCallback\";N;s:26:\"\0*\0relationAutoloadContext\";N;s:10:\"timestamps\";b:1;s:13:\"usesUniqueIds\";b:0;s:9:\"\0*\0hidden\";a:0:{}s:10:\"\0*\0visible\";a:0:{}s:11:\"\0*\0fillable\";a:9:{i:0;s:9:\"vendor_id\";i:1;s:11:\"category_id\";i:2;s:4:\"name\";i:3;s:3:\"sku\";i:4;s:11:\"description\";i:5;s:5:\"price\";i:6;s:5:\"stock\";i:7;s:6:\"status\";i:8;s:5:\"image\";}s:10:\"\0*\0guarded\";a:1:{i:0;s:1:\"*\";}}i:7;O:18:\"App\\Models\\Product\":33:{s:13:\"\0*\0connection\";s:5:\"mysql\";s:8:\"\0*\0table\";s:8:\"products\";s:13:\"\0*\0primaryKey\";s:2:\"id\";s:10:\"\0*\0keyType\";s:3:\"int\";s:12:\"incrementing\";b:1;s:7:\"\0*\0with\";a:0:{}s:12:\"\0*\0withCount\";a:0:{}s:19:\"preventsLazyLoading\";b:0;s:10:\"\0*\0perPage\";i:15;s:6:\"exists\";b:1;s:18:\"wasRecentlyCreated\";b:0;s:28:\"\0*\0escapeWhenCastingToString\";b:0;s:13:\"\0*\0attributes\";a:12:{s:2:\"id\";i:7;s:9:\"vendor_id\";i:3;s:11:\"category_id\";i:3;s:4:\"name\";s:24:\"Organic Basmati Rice 5kg\";s:3:\"sku\";s:13:\"DEMO-RICE-005\";s:11:\"description\";s:39:\"Demo product: Organic Basmati Rice 5kg.\";s:5:\"price\";s:6:\"749.00\";s:5:\"stock\";i:60;s:6:\"status\";s:6:\"active\";s:5:\"image\";N;s:10:\"created_at\";s:19:\"2026-08-05 07:02:15\";s:10:\"updated_at\";s:19:\"2026-08-05 07:02:15\";}s:11:\"\0*\0original\";a:12:{s:2:\"id\";i:7;s:9:\"vendor_id\";i:3;s:11:\"category_id\";i:3;s:4:\"name\";s:24:\"Organic Basmati Rice 5kg\";s:3:\"sku\";s:13:\"DEMO-RICE-005\";s:11:\"description\";s:39:\"Demo product: Organic Basmati Rice 5kg.\";s:5:\"price\";s:6:\"749.00\";s:5:\"stock\";i:60;s:6:\"status\";s:6:\"active\";s:5:\"image\";N;s:10:\"created_at\";s:19:\"2026-08-05 07:02:15\";s:10:\"updated_at\";s:19:\"2026-08-05 07:02:15\";}s:10:\"\0*\0changes\";a:0:{}s:11:\"\0*\0previous\";a:0:{}s:8:\"\0*\0casts\";a:2:{s:5:\"price\";s:9:\"decimal:2\";s:5:\"stock\";s:7:\"integer\";}s:17:\"\0*\0classCastCache\";a:0:{}s:21:\"\0*\0attributeCastCache\";a:0:{}s:13:\"\0*\0dateFormat\";N;s:10:\"\0*\0appends\";a:0:{}s:19:\"\0*\0dispatchesEvents\";a:0:{}s:14:\"\0*\0observables\";a:0:{}s:12:\"\0*\0relations\";a:1:{s:8:\"category\";O:19:\"App\\Models\\Category\":33:{s:13:\"\0*\0connection\";s:5:\"mysql\";s:8:\"\0*\0table\";s:10:\"categories\";s:13:\"\0*\0primaryKey\";s:2:\"id\";s:10:\"\0*\0keyType\";s:3:\"int\";s:12:\"incrementing\";b:1;s:7:\"\0*\0with\";a:0:{}s:12:\"\0*\0withCount\";a:0:{}s:19:\"preventsLazyLoading\";b:0;s:10:\"\0*\0perPage\";i:15;s:6:\"exists\";b:1;s:18:\"wasRecentlyCreated\";b:0;s:28:\"\0*\0escapeWhenCastingToString\";b:0;s:13:\"\0*\0attributes\";a:4:{s:2:\"id\";i:3;s:4:\"name\";s:9:\"Groceries\";s:10:\"created_at\";s:19:\"2026-08-05 04:20:56\";s:10:\"updated_at\";s:19:\"2026-08-05 04:20:56\";}s:11:\"\0*\0original\";a:4:{s:2:\"id\";i:3;s:4:\"name\";s:9:\"Groceries\";s:10:\"created_at\";s:19:\"2026-08-05 04:20:56\";s:10:\"updated_at\";s:19:\"2026-08-05 04:20:56\";}s:10:\"\0*\0changes\";a:0:{}s:11:\"\0*\0previous\";a:0:{}s:8:\"\0*\0casts\";a:0:{}s:17:\"\0*\0classCastCache\";a:0:{}s:21:\"\0*\0attributeCastCache\";a:0:{}s:13:\"\0*\0dateFormat\";N;s:10:\"\0*\0appends\";a:0:{}s:19:\"\0*\0dispatchesEvents\";a:0:{}s:14:\"\0*\0observables\";a:0:{}s:12:\"\0*\0relations\";a:0:{}s:10:\"\0*\0touches\";a:0:{}s:27:\"\0*\0relationAutoloadCallback\";N;s:26:\"\0*\0relationAutoloadContext\";N;s:10:\"timestamps\";b:1;s:13:\"usesUniqueIds\";b:0;s:9:\"\0*\0hidden\";a:0:{}s:10:\"\0*\0visible\";a:0:{}s:11:\"\0*\0fillable\";a:1:{i:0;s:4:\"name\";}s:10:\"\0*\0guarded\";a:1:{i:0;s:1:\"*\";}}}s:10:\"\0*\0touches\";a:0:{}s:27:\"\0*\0relationAutoloadCallback\";N;s:26:\"\0*\0relationAutoloadContext\";N;s:10:\"timestamps\";b:1;s:13:\"usesUniqueIds\";b:0;s:9:\"\0*\0hidden\";a:0:{}s:10:\"\0*\0visible\";a:0:{}s:11:\"\0*\0fillable\";a:9:{i:0;s:9:\"vendor_id\";i:1;s:11:\"category_id\";i:2;s:4:\"name\";i:3;s:3:\"sku\";i:4;s:11:\"description\";i:5;s:5:\"price\";i:6;s:5:\"stock\";i:7;s:6:\"status\";i:8;s:5:\"image\";}s:10:\"\0*\0guarded\";a:1:{i:0;s:1:\"*\";}}i:8;O:18:\"App\\Models\\Product\":33:{s:13:\"\0*\0connection\";s:5:\"mysql\";s:8:\"\0*\0table\";s:8:\"products\";s:13:\"\0*\0primaryKey\";s:2:\"id\";s:10:\"\0*\0keyType\";s:3:\"int\";s:12:\"incrementing\";b:1;s:7:\"\0*\0with\";a:0:{}s:12:\"\0*\0withCount\";a:0:{}s:19:\"preventsLazyLoading\";b:0;s:10:\"\0*\0perPage\";i:15;s:6:\"exists\";b:1;s:18:\"wasRecentlyCreated\";b:0;s:28:\"\0*\0escapeWhenCastingToString\";b:0;s:13:\"\0*\0attributes\";a:12:{s:2:\"id\";i:8;s:9:\"vendor_id\";i:3;s:11:\"category_id\";i:3;s:4:\"name\";s:27:\"Cold Pressed Mustard Oil 1L\";s:3:\"sku\";s:12:\"DEMO-OIL-006\";s:11:\"description\";s:42:\"Demo product: Cold Pressed Mustard Oil 1L.\";s:5:\"price\";s:6:\"245.00\";s:5:\"stock\";i:55;s:6:\"status\";s:6:\"active\";s:5:\"image\";N;s:10:\"created_at\";s:19:\"2026-08-05 07:02:15\";s:10:\"updated_at\";s:19:\"2026-08-05 07:02:15\";}s:11:\"\0*\0original\";a:12:{s:2:\"id\";i:8;s:9:\"vendor_id\";i:3;s:11:\"category_id\";i:3;s:4:\"name\";s:27:\"Cold Pressed Mustard Oil 1L\";s:3:\"sku\";s:12:\"DEMO-OIL-006\";s:11:\"description\";s:42:\"Demo product: Cold Pressed Mustard Oil 1L.\";s:5:\"price\";s:6:\"245.00\";s:5:\"stock\";i:55;s:6:\"status\";s:6:\"active\";s:5:\"image\";N;s:10:\"created_at\";s:19:\"2026-08-05 07:02:15\";s:10:\"updated_at\";s:19:\"2026-08-05 07:02:15\";}s:10:\"\0*\0changes\";a:0:{}s:11:\"\0*\0previous\";a:0:{}s:8:\"\0*\0casts\";a:2:{s:5:\"price\";s:9:\"decimal:2\";s:5:\"stock\";s:7:\"integer\";}s:17:\"\0*\0classCastCache\";a:0:{}s:21:\"\0*\0attributeCastCache\";a:0:{}s:13:\"\0*\0dateFormat\";N;s:10:\"\0*\0appends\";a:0:{}s:19:\"\0*\0dispatchesEvents\";a:0:{}s:14:\"\0*\0observables\";a:0:{}s:12:\"\0*\0relations\";a:1:{s:8:\"category\";r:638;}s:10:\"\0*\0touches\";a:0:{}s:27:\"\0*\0relationAutoloadCallback\";N;s:26:\"\0*\0relationAutoloadContext\";N;s:10:\"timestamps\";b:1;s:13:\"usesUniqueIds\";b:0;s:9:\"\0*\0hidden\";a:0:{}s:10:\"\0*\0visible\";a:0:{}s:11:\"\0*\0fillable\";a:9:{i:0;s:9:\"vendor_id\";i:1;s:11:\"category_id\";i:2;s:4:\"name\";i:3;s:3:\"sku\";i:4;s:11:\"description\";i:5;s:5:\"price\";i:6;s:5:\"stock\";i:7;s:6:\"status\";i:8;s:5:\"image\";}s:10:\"\0*\0guarded\";a:1:{i:0;s:1:\"*\";}}i:9;O:18:\"App\\Models\\Product\":33:{s:13:\"\0*\0connection\";s:5:\"mysql\";s:8:\"\0*\0table\";s:8:\"products\";s:13:\"\0*\0primaryKey\";s:2:\"id\";s:10:\"\0*\0keyType\";s:3:\"int\";s:12:\"incrementing\";b:1;s:7:\"\0*\0with\";a:0:{}s:12:\"\0*\0withCount\";a:0:{}s:19:\"preventsLazyLoading\";b:0;s:10:\"\0*\0perPage\";i:15;s:6:\"exists\";b:1;s:18:\"wasRecentlyCreated\";b:0;s:28:\"\0*\0escapeWhenCastingToString\";b:0;s:13:\"\0*\0attributes\";a:12:{s:2:\"id\";i:9;s:9:\"vendor_id\";i:3;s:11:\"category_id\";i:4;s:4:\"name\";s:20:\"Non-Stick Frying Pan\";s:3:\"sku\";s:12:\"DEMO-PAN-007\";s:11:\"description\";s:35:\"Demo product: Non-Stick Frying Pan.\";s:5:\"price\";s:7:\"1299.00\";s:5:\"stock\";i:26;s:6:\"status\";s:6:\"active\";s:5:\"image\";N;s:10:\"created_at\";s:19:\"2026-08-05 07:02:15\";s:10:\"updated_at\";s:19:\"2026-08-05 07:02:15\";}s:11:\"\0*\0original\";a:12:{s:2:\"id\";i:9;s:9:\"vendor_id\";i:3;s:11:\"category_id\";i:4;s:4:\"name\";s:20:\"Non-Stick Frying Pan\";s:3:\"sku\";s:12:\"DEMO-PAN-007\";s:11:\"description\";s:35:\"Demo product: Non-Stick Frying Pan.\";s:5:\"price\";s:7:\"1299.00\";s:5:\"stock\";i:26;s:6:\"status\";s:6:\"active\";s:5:\"image\";N;s:10:\"created_at\";s:19:\"2026-08-05 07:02:15\";s:10:\"updated_at\";s:19:\"2026-08-05 07:02:15\";}s:10:\"\0*\0changes\";a:0:{}s:11:\"\0*\0previous\";a:0:{}s:8:\"\0*\0casts\";a:2:{s:5:\"price\";s:9:\"decimal:2\";s:5:\"stock\";s:7:\"integer\";}s:17:\"\0*\0classCastCache\";a:0:{}s:21:\"\0*\0attributeCastCache\";a:0:{}s:13:\"\0*\0dateFormat\";N;s:10:\"\0*\0appends\";a:0:{}s:19:\"\0*\0dispatchesEvents\";a:0:{}s:14:\"\0*\0observables\";a:0:{}s:12:\"\0*\0relations\";a:1:{s:8:\"category\";O:19:\"App\\Models\\Category\":33:{s:13:\"\0*\0connection\";s:5:\"mysql\";s:8:\"\0*\0table\";s:10:\"categories\";s:13:\"\0*\0primaryKey\";s:2:\"id\";s:10:\"\0*\0keyType\";s:3:\"int\";s:12:\"incrementing\";b:1;s:7:\"\0*\0with\";a:0:{}s:12:\"\0*\0withCount\";a:0:{}s:19:\"preventsLazyLoading\";b:0;s:10:\"\0*\0perPage\";i:15;s:6:\"exists\";b:1;s:18:\"wasRecentlyCreated\";b:0;s:28:\"\0*\0escapeWhenCastingToString\";b:0;s:13:\"\0*\0attributes\";a:4:{s:2:\"id\";i:4;s:4:\"name\";s:14:\"Home & Kitchen\";s:10:\"created_at\";s:19:\"2026-08-05 04:20:56\";s:10:\"updated_at\";s:19:\"2026-08-05 04:20:56\";}s:11:\"\0*\0original\";a:4:{s:2:\"id\";i:4;s:4:\"name\";s:14:\"Home & Kitchen\";s:10:\"created_at\";s:19:\"2026-08-05 04:20:56\";s:10:\"updated_at\";s:19:\"2026-08-05 04:20:56\";}s:10:\"\0*\0changes\";a:0:{}s:11:\"\0*\0previous\";a:0:{}s:8:\"\0*\0casts\";a:0:{}s:17:\"\0*\0classCastCache\";a:0:{}s:21:\"\0*\0attributeCastCache\";a:0:{}s:13:\"\0*\0dateFormat\";N;s:10:\"\0*\0appends\";a:0:{}s:19:\"\0*\0dispatchesEvents\";a:0:{}s:14:\"\0*\0observables\";a:0:{}s:12:\"\0*\0relations\";a:0:{}s:10:\"\0*\0touches\";a:0:{}s:27:\"\0*\0relationAutoloadCallback\";N;s:26:\"\0*\0relationAutoloadContext\";N;s:10:\"timestamps\";b:1;s:13:\"usesUniqueIds\";b:0;s:9:\"\0*\0hidden\";a:0:{}s:10:\"\0*\0visible\";a:0:{}s:11:\"\0*\0fillable\";a:1:{i:0;s:4:\"name\";}s:10:\"\0*\0guarded\";a:1:{i:0;s:1:\"*\";}}}s:10:\"\0*\0touches\";a:0:{}s:27:\"\0*\0relationAutoloadCallback\";N;s:26:\"\0*\0relationAutoloadContext\";N;s:10:\"timestamps\";b:1;s:13:\"usesUniqueIds\";b:0;s:9:\"\0*\0hidden\";a:0:{}s:10:\"\0*\0visible\";a:0:{}s:11:\"\0*\0fillable\";a:9:{i:0;s:9:\"vendor_id\";i:1;s:11:\"category_id\";i:2;s:4:\"name\";i:3;s:3:\"sku\";i:4;s:11:\"description\";i:5;s:5:\"price\";i:6;s:5:\"stock\";i:7;s:6:\"status\";i:8;s:5:\"image\";}s:10:\"\0*\0guarded\";a:1:{i:0;s:1:\"*\";}}i:10;O:18:\"App\\Models\\Product\":33:{s:13:\"\0*\0connection\";s:5:\"mysql\";s:8:\"\0*\0table\";s:8:\"products\";s:13:\"\0*\0primaryKey\";s:2:\"id\";s:10:\"\0*\0keyType\";s:3:\"int\";s:12:\"incrementing\";b:1;s:7:\"\0*\0with\";a:0:{}s:12:\"\0*\0withCount\";a:0:{}s:19:\"preventsLazyLoading\";b:0;s:10:\"\0*\0perPage\";i:15;s:6:\"exists\";b:1;s:18:\"wasRecentlyCreated\";b:0;s:28:\"\0*\0escapeWhenCastingToString\";b:0;s:13:\"\0*\0attributes\";a:12:{s:2:\"id\";i:10;s:9:\"vendor_id\";i:3;s:11:\"category_id\";i:4;s:4:\"name\";s:28:\"Stainless Steel Water Bottle\";s:3:\"sku\";s:13:\"DEMO-BOTT-008\";s:11:\"description\";s:43:\"Demo product: Stainless Steel Water Bottle.\";s:5:\"price\";s:6:\"499.00\";s:5:\"stock\";i:47;s:6:\"status\";s:6:\"active\";s:5:\"image\";N;s:10:\"created_at\";s:19:\"2026-08-05 07:02:15\";s:10:\"updated_at\";s:19:\"2026-08-05 07:02:15\";}s:11:\"\0*\0original\";a:12:{s:2:\"id\";i:10;s:9:\"vendor_id\";i:3;s:11:\"category_id\";i:4;s:4:\"name\";s:28:\"Stainless Steel Water Bottle\";s:3:\"sku\";s:13:\"DEMO-BOTT-008\";s:11:\"description\";s:43:\"Demo product: Stainless Steel Water Bottle.\";s:5:\"price\";s:6:\"499.00\";s:5:\"stock\";i:47;s:6:\"status\";s:6:\"active\";s:5:\"image\";N;s:10:\"created_at\";s:19:\"2026-08-05 07:02:15\";s:10:\"updated_at\";s:19:\"2026-08-05 07:02:15\";}s:10:\"\0*\0changes\";a:0:{}s:11:\"\0*\0previous\";a:0:{}s:8:\"\0*\0casts\";a:2:{s:5:\"price\";s:9:\"decimal:2\";s:5:\"stock\";s:7:\"integer\";}s:17:\"\0*\0classCastCache\";a:0:{}s:21:\"\0*\0attributeCastCache\";a:0:{}s:13:\"\0*\0dateFormat\";N;s:10:\"\0*\0appends\";a:0:{}s:19:\"\0*\0dispatchesEvents\";a:0:{}s:14:\"\0*\0observables\";a:0:{}s:12:\"\0*\0relations\";a:1:{s:8:\"category\";r:823;}s:10:\"\0*\0touches\";a:0:{}s:27:\"\0*\0relationAutoloadCallback\";N;s:26:\"\0*\0relationAutoloadContext\";N;s:10:\"timestamps\";b:1;s:13:\"usesUniqueIds\";b:0;s:9:\"\0*\0hidden\";a:0:{}s:10:\"\0*\0visible\";a:0:{}s:11:\"\0*\0fillable\";a:9:{i:0;s:9:\"vendor_id\";i:1;s:11:\"category_id\";i:2;s:4:\"name\";i:3;s:3:\"sku\";i:4;s:11:\"description\";i:5;s:5:\"price\";i:6;s:5:\"stock\";i:7;s:6:\"status\";i:8;s:5:\"image\";}s:10:\"\0*\0guarded\";a:1:{i:0;s:1:\"*\";}}i:11;O:18:\"App\\Models\\Product\":33:{s:13:\"\0*\0connection\";s:5:\"mysql\";s:8:\"\0*\0table\";s:8:\"products\";s:13:\"\0*\0primaryKey\";s:2:\"id\";s:10:\"\0*\0keyType\";s:3:\"int\";s:12:\"incrementing\";b:1;s:7:\"\0*\0with\";a:0:{}s:12:\"\0*\0withCount\";a:0:{}s:19:\"preventsLazyLoading\";b:0;s:10:\"\0*\0perPage\";i:15;s:6:\"exists\";b:1;s:18:\"wasRecentlyCreated\";b:0;s:28:\"\0*\0escapeWhenCastingToString\";b:0;s:13:\"\0*\0attributes\";a:12:{s:2:\"id\";i:11;s:9:\"vendor_id\";i:3;s:11:\"category_id\";i:5;s:4:\"name\";s:10:\"Clean Code\";s:3:\"sku\";s:13:\"DEMO-BOOK-009\";s:11:\"description\";s:25:\"Demo product: Clean Code.\";s:5:\"price\";s:6:\"699.00\";s:5:\"stock\";i:15;s:6:\"status\";s:6:\"active\";s:5:\"image\";N;s:10:\"created_at\";s:19:\"2026-08-05 07:02:15\";s:10:\"updated_at\";s:19:\"2026-08-05 07:02:15\";}s:11:\"\0*\0original\";a:12:{s:2:\"id\";i:11;s:9:\"vendor_id\";i:3;s:11:\"category_id\";i:5;s:4:\"name\";s:10:\"Clean Code\";s:3:\"sku\";s:13:\"DEMO-BOOK-009\";s:11:\"description\";s:25:\"Demo product: Clean Code.\";s:5:\"price\";s:6:\"699.00\";s:5:\"stock\";i:15;s:6:\"status\";s:6:\"active\";s:5:\"image\";N;s:10:\"created_at\";s:19:\"2026-08-05 07:02:15\";s:10:\"updated_at\";s:19:\"2026-08-05 07:02:15\";}s:10:\"\0*\0changes\";a:0:{}s:11:\"\0*\0previous\";a:0:{}s:8:\"\0*\0casts\";a:2:{s:5:\"price\";s:9:\"decimal:2\";s:5:\"stock\";s:7:\"integer\";}s:17:\"\0*\0classCastCache\";a:0:{}s:21:\"\0*\0attributeCastCache\";a:0:{}s:13:\"\0*\0dateFormat\";N;s:10:\"\0*\0appends\";a:0:{}s:19:\"\0*\0dispatchesEvents\";a:0:{}s:14:\"\0*\0observables\";a:0:{}s:12:\"\0*\0relations\";a:1:{s:8:\"category\";O:19:\"App\\Models\\Category\":33:{s:13:\"\0*\0connection\";s:5:\"mysql\";s:8:\"\0*\0table\";s:10:\"categories\";s:13:\"\0*\0primaryKey\";s:2:\"id\";s:10:\"\0*\0keyType\";s:3:\"int\";s:12:\"incrementing\";b:1;s:7:\"\0*\0with\";a:0:{}s:12:\"\0*\0withCount\";a:0:{}s:19:\"preventsLazyLoading\";b:0;s:10:\"\0*\0perPage\";i:15;s:6:\"exists\";b:1;s:18:\"wasRecentlyCreated\";b:0;s:28:\"\0*\0escapeWhenCastingToString\";b:0;s:13:\"\0*\0attributes\";a:4:{s:2:\"id\";i:5;s:4:\"name\";s:5:\"Books\";s:10:\"created_at\";s:19:\"2026-08-05 04:20:56\";s:10:\"updated_at\";s:19:\"2026-08-05 04:20:56\";}s:11:\"\0*\0original\";a:4:{s:2:\"id\";i:5;s:4:\"name\";s:5:\"Books\";s:10:\"created_at\";s:19:\"2026-08-05 04:20:56\";s:10:\"updated_at\";s:19:\"2026-08-05 04:20:56\";}s:10:\"\0*\0changes\";a:0:{}s:11:\"\0*\0previous\";a:0:{}s:8:\"\0*\0casts\";a:0:{}s:17:\"\0*\0classCastCache\";a:0:{}s:21:\"\0*\0attributeCastCache\";a:0:{}s:13:\"\0*\0dateFormat\";N;s:10:\"\0*\0appends\";a:0:{}s:19:\"\0*\0dispatchesEvents\";a:0:{}s:14:\"\0*\0observables\";a:0:{}s:12:\"\0*\0relations\";a:0:{}s:10:\"\0*\0touches\";a:0:{}s:27:\"\0*\0relationAutoloadCallback\";N;s:26:\"\0*\0relationAutoloadContext\";N;s:10:\"timestamps\";b:1;s:13:\"usesUniqueIds\";b:0;s:9:\"\0*\0hidden\";a:0:{}s:10:\"\0*\0visible\";a:0:{}s:11:\"\0*\0fillable\";a:1:{i:0;s:4:\"name\";}s:10:\"\0*\0guarded\";a:1:{i:0;s:1:\"*\";}}}s:10:\"\0*\0touches\";a:0:{}s:27:\"\0*\0relationAutoloadCallback\";N;s:26:\"\0*\0relationAutoloadContext\";N;s:10:\"timestamps\";b:1;s:13:\"usesUniqueIds\";b:0;s:9:\"\0*\0hidden\";a:0:{}s:10:\"\0*\0visible\";a:0:{}s:11:\"\0*\0fillable\";a:9:{i:0;s:9:\"vendor_id\";i:1;s:11:\"category_id\";i:2;s:4:\"name\";i:3;s:3:\"sku\";i:4;s:11:\"description\";i:5;s:5:\"price\";i:6;s:5:\"stock\";i:7;s:6:\"status\";i:8;s:5:\"image\";}s:10:\"\0*\0guarded\";a:1:{i:0;s:1:\"*\";}}i:12;O:18:\"App\\Models\\Product\":33:{s:13:\"\0*\0connection\";s:5:\"mysql\";s:8:\"\0*\0table\";s:8:\"products\";s:13:\"\0*\0primaryKey\";s:2:\"id\";s:10:\"\0*\0keyType\";s:3:\"int\";s:12:\"incrementing\";b:1;s:7:\"\0*\0with\";a:0:{}s:12:\"\0*\0withCount\";a:0:{}s:19:\"preventsLazyLoading\";b:0;s:10:\"\0*\0perPage\";i:15;s:6:\"exists\";b:1;s:18:\"wasRecentlyCreated\";b:0;s:28:\"\0*\0escapeWhenCastingToString\";b:0;s:13:\"\0*\0attributes\";a:12:{s:2:\"id\";i:12;s:9:\"vendor_id\";i:3;s:11:\"category_id\";i:5;s:4:\"name\";s:13:\"Atomic Habits\";s:3:\"sku\";s:13:\"DEMO-BOOK-010\";s:11:\"description\";s:28:\"Demo product: Atomic Habits.\";s:5:\"price\";s:6:\"550.00\";s:5:\"stock\";i:29;s:6:\"status\";s:6:\"active\";s:5:\"image\";N;s:10:\"created_at\";s:19:\"2026-08-05 07:02:15\";s:10:\"updated_at\";s:19:\"2026-08-05 07:02:15\";}s:11:\"\0*\0original\";a:12:{s:2:\"id\";i:12;s:9:\"vendor_id\";i:3;s:11:\"category_id\";i:5;s:4:\"name\";s:13:\"Atomic Habits\";s:3:\"sku\";s:13:\"DEMO-BOOK-010\";s:11:\"description\";s:28:\"Demo product: Atomic Habits.\";s:5:\"price\";s:6:\"550.00\";s:5:\"stock\";i:29;s:6:\"status\";s:6:\"active\";s:5:\"image\";N;s:10:\"created_at\";s:19:\"2026-08-05 07:02:15\";s:10:\"updated_at\";s:19:\"2026-08-05 07:02:15\";}s:10:\"\0*\0changes\";a:0:{}s:11:\"\0*\0previous\";a:0:{}s:8:\"\0*\0casts\";a:2:{s:5:\"price\";s:9:\"decimal:2\";s:5:\"stock\";s:7:\"integer\";}s:17:\"\0*\0classCastCache\";a:0:{}s:21:\"\0*\0attributeCastCache\";a:0:{}s:13:\"\0*\0dateFormat\";N;s:10:\"\0*\0appends\";a:0:{}s:19:\"\0*\0dispatchesEvents\";a:0:{}s:14:\"\0*\0observables\";a:0:{}s:12:\"\0*\0relations\";a:1:{s:8:\"category\";r:1008;}s:10:\"\0*\0touches\";a:0:{}s:27:\"\0*\0relationAutoloadCallback\";N;s:26:\"\0*\0relationAutoloadContext\";N;s:10:\"timestamps\";b:1;s:13:\"usesUniqueIds\";b:0;s:9:\"\0*\0hidden\";a:0:{}s:10:\"\0*\0visible\";a:0:{}s:11:\"\0*\0fillable\";a:9:{i:0;s:9:\"vendor_id\";i:1;s:11:\"category_id\";i:2;s:4:\"name\";i:3;s:3:\"sku\";i:4;s:11:\"description\";i:5;s:5:\"price\";i:6;s:5:\"stock\";i:7;s:6:\"status\";i:8;s:5:\"image\";}s:10:\"\0*\0guarded\";a:1:{i:0;s:1:\"*\";}}i:13;O:18:\"App\\Models\\Product\":33:{s:13:\"\0*\0connection\";s:5:\"mysql\";s:8:\"\0*\0table\";s:8:\"products\";s:13:\"\0*\0primaryKey\";s:2:\"id\";s:10:\"\0*\0keyType\";s:3:\"int\";s:12:\"incrementing\";b:1;s:7:\"\0*\0with\";a:0:{}s:12:\"\0*\0withCount\";a:0:{}s:19:\"preventsLazyLoading\";b:0;s:10:\"\0*\0perPage\";i:15;s:6:\"exists\";b:1;s:18:\"wasRecentlyCreated\";b:0;s:28:\"\0*\0escapeWhenCastingToString\";b:0;s:13:\"\0*\0attributes\";a:12:{s:2:\"id\";i:13;s:9:\"vendor_id\";i:3;s:11:\"category_id\";i:6;s:4:\"name\";s:12:\"Yoga Mat 6mm\";s:3:\"sku\";s:13:\"DEMO-YOGA-011\";s:11:\"description\";s:27:\"Demo product: Yoga Mat 6mm.\";s:5:\"price\";s:6:\"899.00\";s:5:\"stock\";i:33;s:6:\"status\";s:6:\"active\";s:5:\"image\";N;s:10:\"created_at\";s:19:\"2026-08-05 07:02:15\";s:10:\"updated_at\";s:19:\"2026-08-05 07:02:15\";}s:11:\"\0*\0original\";a:12:{s:2:\"id\";i:13;s:9:\"vendor_id\";i:3;s:11:\"category_id\";i:6;s:4:\"name\";s:12:\"Yoga Mat 6mm\";s:3:\"sku\";s:13:\"DEMO-YOGA-011\";s:11:\"description\";s:27:\"Demo product: Yoga Mat 6mm.\";s:5:\"price\";s:6:\"899.00\";s:5:\"stock\";i:33;s:6:\"status\";s:6:\"active\";s:5:\"image\";N;s:10:\"created_at\";s:19:\"2026-08-05 07:02:15\";s:10:\"updated_at\";s:19:\"2026-08-05 07:02:15\";}s:10:\"\0*\0changes\";a:0:{}s:11:\"\0*\0previous\";a:0:{}s:8:\"\0*\0casts\";a:2:{s:5:\"price\";s:9:\"decimal:2\";s:5:\"stock\";s:7:\"integer\";}s:17:\"\0*\0classCastCache\";a:0:{}s:21:\"\0*\0attributeCastCache\";a:0:{}s:13:\"\0*\0dateFormat\";N;s:10:\"\0*\0appends\";a:0:{}s:19:\"\0*\0dispatchesEvents\";a:0:{}s:14:\"\0*\0observables\";a:0:{}s:12:\"\0*\0relations\";a:1:{s:8:\"category\";O:19:\"App\\Models\\Category\":33:{s:13:\"\0*\0connection\";s:5:\"mysql\";s:8:\"\0*\0table\";s:10:\"categories\";s:13:\"\0*\0primaryKey\";s:2:\"id\";s:10:\"\0*\0keyType\";s:3:\"int\";s:12:\"incrementing\";b:1;s:7:\"\0*\0with\";a:0:{}s:12:\"\0*\0withCount\";a:0:{}s:19:\"preventsLazyLoading\";b:0;s:10:\"\0*\0perPage\";i:15;s:6:\"exists\";b:1;s:18:\"wasRecentlyCreated\";b:0;s:28:\"\0*\0escapeWhenCastingToString\";b:0;s:13:\"\0*\0attributes\";a:4:{s:2:\"id\";i:6;s:4:\"name\";s:16:\"Sports & Fitness\";s:10:\"created_at\";s:19:\"2026-08-05 04:20:56\";s:10:\"updated_at\";s:19:\"2026-08-05 04:20:56\";}s:11:\"\0*\0original\";a:4:{s:2:\"id\";i:6;s:4:\"name\";s:16:\"Sports & Fitness\";s:10:\"created_at\";s:19:\"2026-08-05 04:20:56\";s:10:\"updated_at\";s:19:\"2026-08-05 04:20:56\";}s:10:\"\0*\0changes\";a:0:{}s:11:\"\0*\0previous\";a:0:{}s:8:\"\0*\0casts\";a:0:{}s:17:\"\0*\0classCastCache\";a:0:{}s:21:\"\0*\0attributeCastCache\";a:0:{}s:13:\"\0*\0dateFormat\";N;s:10:\"\0*\0appends\";a:0:{}s:19:\"\0*\0dispatchesEvents\";a:0:{}s:14:\"\0*\0observables\";a:0:{}s:12:\"\0*\0relations\";a:0:{}s:10:\"\0*\0touches\";a:0:{}s:27:\"\0*\0relationAutoloadCallback\";N;s:26:\"\0*\0relationAutoloadContext\";N;s:10:\"timestamps\";b:1;s:13:\"usesUniqueIds\";b:0;s:9:\"\0*\0hidden\";a:0:{}s:10:\"\0*\0visible\";a:0:{}s:11:\"\0*\0fillable\";a:1:{i:0;s:4:\"name\";}s:10:\"\0*\0guarded\";a:1:{i:0;s:1:\"*\";}}}s:10:\"\0*\0touches\";a:0:{}s:27:\"\0*\0relationAutoloadCallback\";N;s:26:\"\0*\0relationAutoloadContext\";N;s:10:\"timestamps\";b:1;s:13:\"usesUniqueIds\";b:0;s:9:\"\0*\0hidden\";a:0:{}s:10:\"\0*\0visible\";a:0:{}s:11:\"\0*\0fillable\";a:9:{i:0;s:9:\"vendor_id\";i:1;s:11:\"category_id\";i:2;s:4:\"name\";i:3;s:3:\"sku\";i:4;s:11:\"description\";i:5;s:5:\"price\";i:6;s:5:\"stock\";i:7;s:6:\"status\";i:8;s:5:\"image\";}s:10:\"\0*\0guarded\";a:1:{i:0;s:1:\"*\";}}i:14;O:18:\"App\\Models\\Product\":33:{s:13:\"\0*\0connection\";s:5:\"mysql\";s:8:\"\0*\0table\";s:8:\"products\";s:13:\"\0*\0primaryKey\";s:2:\"id\";s:10:\"\0*\0keyType\";s:3:\"int\";s:12:\"incrementing\";b:1;s:7:\"\0*\0with\";a:0:{}s:12:\"\0*\0withCount\";a:0:{}s:19:\"preventsLazyLoading\";b:0;s:10:\"\0*\0perPage\";i:15;s:6:\"exists\";b:1;s:18:\"wasRecentlyCreated\";b:0;s:28:\"\0*\0escapeWhenCastingToString\";b:0;s:13:\"\0*\0attributes\";a:12:{s:2:\"id\";i:2;s:9:\"vendor_id\";i:2;s:11:\"category_id\";i:1;s:4:\"name\";s:15:\"Apple iPhone 15\";s:3:\"sku\";s:14:\"ELEC-IPH15-001\";s:11:\"description\";s:30:\"128GB, Black, A16 Bionic chip.\";s:5:\"price\";s:8:\"79999.00\";s:5:\"stock\";i:21;s:6:\"status\";s:6:\"active\";s:5:\"image\";N;s:10:\"created_at\";s:19:\"2026-08-05 07:00:02\";s:10:\"updated_at\";s:19:\"2026-08-05 11:09:42\";}s:11:\"\0*\0original\";a:12:{s:2:\"id\";i:2;s:9:\"vendor_id\";i:2;s:11:\"category_id\";i:1;s:4:\"name\";s:15:\"Apple iPhone 15\";s:3:\"sku\";s:14:\"ELEC-IPH15-001\";s:11:\"description\";s:30:\"128GB, Black, A16 Bionic chip.\";s:5:\"price\";s:8:\"79999.00\";s:5:\"stock\";i:21;s:6:\"status\";s:6:\"active\";s:5:\"image\";N;s:10:\"created_at\";s:19:\"2026-08-05 07:00:02\";s:10:\"updated_at\";s:19:\"2026-08-05 11:09:42\";}s:10:\"\0*\0changes\";a:0:{}s:11:\"\0*\0previous\";a:0:{}s:8:\"\0*\0casts\";a:2:{s:5:\"price\";s:9:\"decimal:2\";s:5:\"stock\";s:7:\"integer\";}s:17:\"\0*\0classCastCache\";a:0:{}s:21:\"\0*\0attributeCastCache\";a:0:{}s:13:\"\0*\0dateFormat\";N;s:10:\"\0*\0appends\";a:0:{}s:19:\"\0*\0dispatchesEvents\";a:0:{}s:14:\"\0*\0observables\";a:0:{}s:12:\"\0*\0relations\";a:1:{s:8:\"category\";r:55;}s:10:\"\0*\0touches\";a:0:{}s:27:\"\0*\0relationAutoloadCallback\";N;s:26:\"\0*\0relationAutoloadContext\";N;s:10:\"timestamps\";b:1;s:13:\"usesUniqueIds\";b:0;s:9:\"\0*\0hidden\";a:0:{}s:10:\"\0*\0visible\";a:0:{}s:11:\"\0*\0fillable\";a:9:{i:0;s:9:\"vendor_id\";i:1;s:11:\"category_id\";i:2;s:4:\"name\";i:3;s:3:\"sku\";i:4;s:11:\"description\";i:5;s:5:\"price\";i:6;s:5:\"stock\";i:7;s:6:\"status\";i:8;s:5:\"image\";}s:10:\"\0*\0guarded\";a:1:{i:0;s:1:\"*\";}}}s:28:\"\0*\0escapeWhenCastingToString\";b:0;}s:10:\"\0*\0perPage\";i:15;s:14:\"\0*\0currentPage\";i:1;s:7:\"\0*\0path\";s:16:\"http://localhost\";s:8:\"\0*\0query\";a:0:{}s:11:\"\0*\0fragment\";N;s:11:\"\0*\0pageName\";s:4:\"page\";s:28:\"\0*\0escapeWhenCastingToString\";b:0;s:10:\"onEachSide\";i:3;s:10:\"\0*\0options\";a:2:{s:4:\"path\";s:16:\"http://localhost\";s:8:\"pageName\";s:4:\"page\";}s:8:\"\0*\0total\";i:16;s:11:\"\0*\0lastPage\";i:2;}', 1785931569),
('laravel-cache-products:list:version', 'i:6;', 1817466169);

-- --------------------------------------------------------

--
-- Table structure for table `cache_locks`
--

CREATE TABLE `cache_locks` (
  `key` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `owner` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `expiration` int NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `categories`
--

CREATE TABLE `categories` (
  `id` bigint UNSIGNED NOT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `categories`
--

INSERT INTO `categories` (`id`, `name`, `created_at`, `updated_at`) VALUES
(1, 'Electronics', '2026-08-04 22:50:56', '2026-08-04 22:50:56'),
(2, 'Clothing', '2026-08-04 22:50:56', '2026-08-04 22:50:56'),
(3, 'Groceries', '2026-08-04 22:50:56', '2026-08-04 22:50:56'),
(4, 'Home & Kitchen', '2026-08-04 22:50:56', '2026-08-04 22:50:56'),
(5, 'Books', '2026-08-04 22:50:56', '2026-08-04 22:50:56'),
(6, 'Sports & Fitness', '2026-08-04 22:50:56', '2026-08-04 22:50:56');

-- --------------------------------------------------------

--
-- Table structure for table `customers`
--

CREATE TABLE `customers` (
  `id` bigint UNSIGNED NOT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `email` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `phone` varchar(30) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `customers`
--

INSERT INTO `customers` (`id`, `name`, `email`, `phone`, `created_at`, `updated_at`) VALUES
(1, 'Rahul Sharma', 'rahul@example.com', '9876543210', '2026-08-05 05:38:42', '2026-08-05 05:38:42'),
(2, 'Priya Verma', 'priya@example.com', '9876543211', '2026-08-05 05:38:42', '2026-08-05 05:38:42'),
(3, 'Aman Khan', 'aman@example.com', '9876543212', '2026-08-05 05:38:42', '2026-08-05 05:38:42');

-- --------------------------------------------------------

--
-- Table structure for table `failed_jobs`
--

CREATE TABLE `failed_jobs` (
  `id` bigint UNSIGNED NOT NULL,
  `uuid` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `connection` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `queue` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `payload` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `exception` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `failed_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `jobs`
--

CREATE TABLE `jobs` (
  `id` bigint UNSIGNED NOT NULL,
  `queue` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `payload` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `attempts` tinyint UNSIGNED NOT NULL,
  `reserved_at` int UNSIGNED DEFAULT NULL,
  `available_at` int UNSIGNED NOT NULL,
  `created_at` int UNSIGNED NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `job_batches`
--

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
  `finished_at` int DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `migrations`
--

CREATE TABLE `migrations` (
  `id` int UNSIGNED NOT NULL,
  `migration` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `batch` int NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `migrations`
--

INSERT INTO `migrations` (`id`, `migration`, `batch`) VALUES
(1, '0001_01_01_000000_create_users_table', 1),
(2, '0001_01_01_000001_create_cache_table', 1),
(3, '0001_01_01_000002_create_jobs_table', 1),
(4, '2026_08_03_174044_create_personal_access_tokens_table', 2),
(5, '2026_08_04_000000_add_role_to_users_table', 2),
(6, '2026_08_04_000001_create_categories_table', 2),
(7, '2026_08_04_000002_create_customers_table', 2),
(8, '2026_08_04_000003_create_products_table', 2),
(9, '2026_08_04_000004_create_orders_table', 2),
(10, '2026_08_04_000005_create_order_items_table', 2),
(11, '2026_08_05_000000_add_query_indexes_to_products_and_order_items_tables', 3);

-- --------------------------------------------------------

--
-- Table structure for table `orders`
--

CREATE TABLE `orders` (
  `id` bigint UNSIGNED NOT NULL,
  `customer_id` bigint UNSIGNED NOT NULL,
  `total_amount` decimal(10,2) NOT NULL DEFAULT '0.00',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `orders`
--

INSERT INTO `orders` (`id`, `customer_id`, `total_amount`, `created_at`, `updated_at`) VALUES
(1, 1, 160597.00, '2026-08-05 05:22:08', '2026-08-05 05:22:08'),
(2, 2, 160597.00, '2026-08-05 05:39:42', '2026-08-05 05:39:42');

-- --------------------------------------------------------

--
-- Table structure for table `order_items`
--

CREATE TABLE `order_items` (
  `id` bigint UNSIGNED NOT NULL,
  `order_id` bigint UNSIGNED NOT NULL,
  `product_id` bigint UNSIGNED NOT NULL,
  `vendor_id` bigint UNSIGNED NOT NULL,
  `quantity` int UNSIGNED NOT NULL,
  `price` decimal(10,2) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `order_items`
--

INSERT INTO `order_items` (`id`, `order_id`, `product_id`, `vendor_id`, `quantity`, `price`, `created_at`, `updated_at`) VALUES
(1, 1, 2, 2, 2, 79999.00, '2026-08-05 05:22:08', '2026-08-05 05:22:08'),
(2, 1, 5, 3, 1, 599.00, '2026-08-05 05:22:08', '2026-08-05 05:22:08'),
(3, 2, 2, 2, 2, 79999.00, '2026-08-05 05:39:42', '2026-08-05 05:39:42'),
(4, 2, 5, 3, 1, 599.00, '2026-08-05 05:39:42', '2026-08-05 05:39:42');

-- --------------------------------------------------------

--
-- Table structure for table `password_reset_tokens`
--

CREATE TABLE `password_reset_tokens` (
  `email` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `token` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `personal_access_tokens`
--

CREATE TABLE `personal_access_tokens` (
  `id` bigint UNSIGNED NOT NULL,
  `tokenable_type` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `tokenable_id` bigint UNSIGNED NOT NULL,
  `name` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `token` varchar(64) COLLATE utf8mb4_unicode_ci NOT NULL,
  `abilities` text COLLATE utf8mb4_unicode_ci,
  `last_used_at` timestamp NULL DEFAULT NULL,
  `expires_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `personal_access_tokens`
--

INSERT INTO `personal_access_tokens` (`id`, `tokenable_type`, `tokenable_id`, `name`, `token`, `abilities`, `last_used_at`, `expires_at`, `created_at`, `updated_at`) VALUES
(1, 'App\\Models\\User', 1, 'api-token', 'aed1721e72188e9567718a4950c022a9827256b9e61fef6094f5c07b31f8c571', '[\"*\"]', NULL, NULL, '2026-08-04 11:04:29', '2026-08-04 11:04:29'),
(4, 'App\\Models\\User', 2, 'api-token', 'a22f14e63f2df582b27efecf2c9ff55aac83a8741d0d52d527595cc76cc9568c', '[\"*\"]', '2026-08-04 22:58:58', NULL, '2026-08-04 22:48:09', '2026-08-04 22:58:58'),
(5, 'App\\Models\\User', 2, 'api-token', 'e7fa557ac5e24835a44530a4cf89f3b71b5889261425d67666fdb393aaa8b729', '[\"*\"]', '2026-08-05 01:36:09', NULL, '2026-08-04 23:02:22', '2026-08-05 01:36:09'),
(6, 'App\\Models\\User', 2, 'api-token', '8952ddaeb6d326457133fc4c049a4ee4eea1c4c80b7ae9cede354fecc0f7b7fb', '[\"*\"]', '2026-08-05 01:37:08', NULL, '2026-08-05 01:36:52', '2026-08-05 01:37:08'),
(7, 'App\\Models\\User', 3, 'api-token', 'c0adabb50f57bfe38e9fcbce8ce08f46b245a3e369312e6530e47a6c8f5c9dc8', '[\"*\"]', '2026-08-05 07:33:21', NULL, '2026-08-05 01:40:06', '2026-08-05 07:33:21'),
(8, 'App\\Models\\User', 2, 'api-token', '94853354ed5c47ff9c5badd092898b112b00fda693458d9b532e823842b0e1e0', '[\"*\"]', NULL, NULL, '2026-08-05 05:26:02', '2026-08-05 05:26:02'),
(9, 'App\\Models\\User', 3, 'api-token', '971b802bd8a1d15f2745ac088d7dae7b46534a74dc8ffc3458a7b9eaa086d9b0', '[\"*\"]', '2026-08-05 06:02:23', NULL, '2026-08-05 05:31:01', '2026-08-05 06:02:23');

-- --------------------------------------------------------

--
-- Table structure for table `products`
--

CREATE TABLE `products` (
  `id` bigint UNSIGNED NOT NULL,
  `vendor_id` bigint UNSIGNED NOT NULL,
  `category_id` bigint UNSIGNED NOT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `sku` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `description` text COLLATE utf8mb4_unicode_ci,
  `price` decimal(10,2) NOT NULL,
  `stock` int UNSIGNED NOT NULL DEFAULT '0',
  `status` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'active',
  `image` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `products`
--

INSERT INTO `products` (`id`, `vendor_id`, `category_id`, `name`, `sku`, `description`, `price`, `stock`, `status`, `image`, `created_at`, `updated_at`) VALUES
(1, 2, 1, 'Samsung Galaxy S25', 'SGS25-002', 'Latest Samsung smartphone with 256GB storage.', 79999.99, 50, 'active', NULL, '2026-08-05 01:18:55', '2026-08-05 01:18:55'),
(2, 2, 1, 'Apple iPhone 15', 'ELEC-IPH15-001', '128GB, Black, A16 Bionic chip.', 79999.00, 21, 'active', NULL, '2026-08-05 01:30:02', '2026-08-05 05:39:42'),
(3, 3, 1, 'Wireless Bluetooth Headphones', 'DEMO-HEAD-001', 'Demo product: Wireless Bluetooth Headphones.', 2499.00, 35, 'active', NULL, '2026-08-05 01:32:15', '2026-08-05 02:32:54'),
(4, 3, 1, 'Mechanical Keyboard', 'DEMO-KEYB-002', 'Demo product: Mechanical Keyboard.', 3299.00, 18, 'active', 'products/G096lmWnPWSvWBj35EFoXgGxN1ITTu4UYcrRvG7S.jpg', '2026-08-05 01:32:15', '2026-08-05 07:33:21'),
(5, 3, 2, 'Cotton Crew Neck T-Shirt', 'DEMO-TSHR-003', 'Demo product: Cotton Crew Neck T-Shirt.', 599.00, 78, 'active', NULL, '2026-08-05 01:32:15', '2026-08-05 05:39:42'),
(6, 3, 2, 'Slim Fit Denim Jeans', 'DEMO-JEAN-004', 'Demo product: Slim Fit Denim Jeans.', 1899.00, 42, 'active', NULL, '2026-08-05 01:32:15', '2026-08-05 01:32:15'),
(7, 3, 3, 'Organic Basmati Rice 5kg', 'DEMO-RICE-005', 'Demo product: Organic Basmati Rice 5kg.', 749.00, 60, 'active', NULL, '2026-08-05 01:32:15', '2026-08-05 01:32:15'),
(8, 3, 3, 'Cold Pressed Mustard Oil 1L', 'DEMO-OIL-006', 'Demo product: Cold Pressed Mustard Oil 1L.', 245.00, 55, 'active', NULL, '2026-08-05 01:32:15', '2026-08-05 01:32:15'),
(9, 3, 4, 'Non-Stick Frying Pan', 'DEMO-PAN-007', 'Demo product: Non-Stick Frying Pan.', 1299.00, 26, 'active', NULL, '2026-08-05 01:32:15', '2026-08-05 01:32:15'),
(10, 3, 4, 'Stainless Steel Water Bottle', 'DEMO-BOTT-008', 'Demo product: Stainless Steel Water Bottle.', 499.00, 47, 'active', NULL, '2026-08-05 01:32:15', '2026-08-05 01:32:15'),
(11, 3, 5, 'Clean Code', 'DEMO-BOOK-009', 'Demo product: Clean Code.', 699.00, 15, 'active', NULL, '2026-08-05 01:32:15', '2026-08-05 01:32:15'),
(12, 3, 5, 'Atomic Habits', 'DEMO-BOOK-010', 'Demo product: Atomic Habits.', 550.00, 29, 'active', NULL, '2026-08-05 01:32:15', '2026-08-05 01:32:15'),
(13, 3, 6, 'Yoga Mat 6mm', 'DEMO-YOGA-011', 'Demo product: Yoga Mat 6mm.', 899.00, 33, 'active', NULL, '2026-08-05 01:32:15', '2026-08-05 01:32:15'),
(15, 3, 1, 'Samsung Galaxy S23', 'SGS23-002', 'Latest Samsung smartphone with 256GB storage', 69999.99, 25, 'active', 'products/dVRCY28yHe48p54D5giAM11ddMGvTnCetyzFQVKS.png', '2026-08-05 02:59:51', '2026-08-05 02:59:51'),
(16, 3, 1, 'Samsung Galaxy S22', 'SGS22-002', 'Latest Samsung smartphone with 256GB storage', 69999.99, 25, 'active', 'products/kTV2MuzwfYjrf1nt1GGjywOj3gexC4Is1Cx4qfui.png', '2026-08-05 03:05:53', '2026-08-05 03:05:53'),
(17, 3, 1, 'Samsung note S22', 'SGS22-0033', 'Latest Samsung smartphone with 256GB storage', 69999.99, 25, 'active', 'products/AJsfR8subxmpx1UFJLfgv2qF6dGk2yBhp0EQXTDT.png', '2026-08-05 03:44:46', '2026-08-05 03:44:46'),
(18, 3, 1, 'Java phone note S22', 'JSS22-0033', 'Latest Samsung smartphone with 256GB storage', 69999.99, 25, 'active', 'products/x3cttP1rQ3KHvQ0a8vPPq0I3f9rCTdCABB8bSNeh.png', '2026-08-05 06:38:23', '2026-08-05 06:38:23');

-- --------------------------------------------------------

--
-- Table structure for table `sessions`
--

CREATE TABLE `sessions` (
  `id` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `user_id` bigint UNSIGNED DEFAULT NULL,
  `ip_address` varchar(45) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `user_agent` text COLLATE utf8mb4_unicode_ci,
  `payload` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `last_activity` int NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `sessions`
--

INSERT INTO `sessions` (`id`, `user_id`, `ip_address`, `user_agent`, `payload`, `last_activity`) VALUES
('kccM2aSwJfa77R325vsJBaAT3a2Aa26T0OsjRTyf', NULL, '127.0.0.1', 'PostmanRuntime/7.54.0', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiaTNUdUg5SnFveWNNZU5lZ1JxU1BtTDZmTTlTTWYxd2hMeXh2MG9zVSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6MjE6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMCI7czo1OiJyb3V0ZSI7Tjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1785862094),
('y9OE9AqG9J6zC48hXfShZUsZ7Iky3M0DcNNATulp', NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiaVViRnRvWjMxTU43NkVFbVRqMTM3Q1V2ZUpVaElZVE5CMG5xd1VnVyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6MjE6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMCI7czo1OiJyb3V0ZSI7Tjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1785918815),
('YB2qr2ukS1562sZ0991XGOvVxxs0TmKL03GZo2Ge', NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiWmplV1g2dmtKYXlUc0k3YmlvVG9aMUtyVUQ3b0I5SldWQWtYSmptTCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6MjE6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMCI7czo1OiJyb3V0ZSI7Tjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1785861065);

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` bigint UNSIGNED NOT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `email` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `email_verified_at` timestamp NULL DEFAULT NULL,
  `password` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `role` enum('admin','vendor') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'vendor',
  `remember_token` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `name`, `email`, `email_verified_at`, `password`, `role`, `remember_token`, `created_at`, `updated_at`) VALUES
(1, 'Administrator', 'admin@inventory.com', '2026-08-05 05:25:05', '$2y$12$QydY8TGRGMh4T7haLClTUeVx.WrOIqnANo3cdzSQMpsIfBkOoPUUS', 'admin', NULL, '2026-08-05 05:25:06', '2026-08-05 05:25:06'),
(2, 'Ajay', 'ajay123@gmail.com', NULL, '$2y$12$4PgMRXrEW1tS1kxUzUEFg.T.6d80OXyRGxHLGi0pUFQC/PEheBUK6', 'vendor', NULL, '2026-08-05 05:26:02', '2026-08-05 05:26:02'),
(3, 'priya', 'priya123@gmail.com', NULL, '$2y$12$WrSfvUm435jAavTFr7yfi.rR2ef/NZXCzJm8162RJpPYlKAr29Fqi', 'vendor', NULL, '2026-08-05 05:31:00', '2026-08-05 05:31:00');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `cache`
--
ALTER TABLE `cache`
  ADD PRIMARY KEY (`key`),
  ADD KEY `cache_expiration_index` (`expiration`);

--
-- Indexes for table `cache_locks`
--
ALTER TABLE `cache_locks`
  ADD PRIMARY KEY (`key`),
  ADD KEY `cache_locks_expiration_index` (`expiration`);

--
-- Indexes for table `categories`
--
ALTER TABLE `categories`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `categories_name_unique` (`name`);

--
-- Indexes for table `customers`
--
ALTER TABLE `customers`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `customers_email_unique` (`email`);

--
-- Indexes for table `failed_jobs`
--
ALTER TABLE `failed_jobs`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `failed_jobs_uuid_unique` (`uuid`);

--
-- Indexes for table `jobs`
--
ALTER TABLE `jobs`
  ADD PRIMARY KEY (`id`),
  ADD KEY `jobs_queue_index` (`queue`);

--
-- Indexes for table `job_batches`
--
ALTER TABLE `job_batches`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `migrations`
--
ALTER TABLE `migrations`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `orders`
--
ALTER TABLE `orders`
  ADD PRIMARY KEY (`id`),
  ADD KEY `orders_customer_id_foreign` (`customer_id`);

--
-- Indexes for table `order_items`
--
ALTER TABLE `order_items`
  ADD PRIMARY KEY (`id`),
  ADD KEY `order_items_order_id_foreign` (`order_id`),
  ADD KEY `order_items_product_id_foreign` (`product_id`),
  ADD KEY `order_items_vendor_order_index` (`vendor_id`,`order_id`);

--
-- Indexes for table `password_reset_tokens`
--
ALTER TABLE `password_reset_tokens`
  ADD PRIMARY KEY (`email`);

--
-- Indexes for table `personal_access_tokens`
--
ALTER TABLE `personal_access_tokens`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `personal_access_tokens_token_unique` (`token`),
  ADD KEY `personal_access_tokens_tokenable_type_tokenable_id_index` (`tokenable_type`,`tokenable_id`),
  ADD KEY `personal_access_tokens_expires_at_index` (`expires_at`);

--
-- Indexes for table `products`
--
ALTER TABLE `products`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `products_sku_unique` (`sku`),
  ADD KEY `products_category_id_foreign` (`category_id`),
  ADD KEY `products_status_index` (`status`),
  ADD KEY `products_price_index` (`price`),
  ADD KEY `products_name_index` (`name`),
  ADD KEY `products_stock_index` (`stock`),
  ADD KEY `products_created_at_index` (`created_at`),
  ADD KEY `products_vendor_status_index` (`vendor_id`,`status`);

--
-- Indexes for table `sessions`
--
ALTER TABLE `sessions`
  ADD PRIMARY KEY (`id`),
  ADD KEY `sessions_user_id_index` (`user_id`),
  ADD KEY `sessions_last_activity_index` (`last_activity`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `users_email_unique` (`email`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `categories`
--
ALTER TABLE `categories`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT for table `customers`
--
ALTER TABLE `customers`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `failed_jobs`
--
ALTER TABLE `failed_jobs`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `jobs`
--
ALTER TABLE `jobs`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `migrations`
--
ALTER TABLE `migrations`
  MODIFY `id` int UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=12;

--
-- AUTO_INCREMENT for table `orders`
--
ALTER TABLE `orders`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `order_items`
--
ALTER TABLE `order_items`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `personal_access_tokens`
--
ALTER TABLE `personal_access_tokens`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=10;

--
-- AUTO_INCREMENT for table `products`
--
ALTER TABLE `products`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=19;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `orders`
--
ALTER TABLE `orders`
  ADD CONSTRAINT `orders_customer_id_foreign` FOREIGN KEY (`customer_id`) REFERENCES `customers` (`id`) ON DELETE RESTRICT;

--
-- Constraints for table `order_items`
--
ALTER TABLE `order_items`
  ADD CONSTRAINT `order_items_order_id_foreign` FOREIGN KEY (`order_id`) REFERENCES `orders` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `order_items_product_id_foreign` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`) ON DELETE RESTRICT,
  ADD CONSTRAINT `order_items_vendor_id_foreign` FOREIGN KEY (`vendor_id`) REFERENCES `users` (`id`) ON DELETE RESTRICT;

--
-- Constraints for table `products`
--
ALTER TABLE `products`
  ADD CONSTRAINT `products_category_id_foreign` FOREIGN KEY (`category_id`) REFERENCES `categories` (`id`) ON DELETE RESTRICT,
  ADD CONSTRAINT `products_vendor_id_foreign` FOREIGN KEY (`vendor_id`) REFERENCES `users` (`id`) ON DELETE RESTRICT;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
