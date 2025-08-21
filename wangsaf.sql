-- --------------------------------------------------------
-- Host:                         127.0.0.1
-- Server version:               8.0.30 - MySQL Community Server - GPL
-- Server OS:                    Win64
-- HeidiSQL Version:             12.1.0.6537
-- --------------------------------------------------------

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET NAMES utf8 */;
/*!50503 SET NAMES utf8mb4 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;


-- Dumping structure for table whatsapp.cache
CREATE TABLE IF NOT EXISTS `cache` (
  `key` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `value` mediumtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `expiration` int NOT NULL,
  PRIMARY KEY (`key`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table whatsapp.cache: ~0 rows (approximately)
DELETE FROM `cache`;

-- Dumping structure for table whatsapp.cache_locks
CREATE TABLE IF NOT EXISTS `cache_locks` (
  `key` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `owner` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `expiration` int NOT NULL,
  PRIMARY KEY (`key`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table whatsapp.cache_locks: ~0 rows (approximately)
DELETE FROM `cache_locks`;

-- Dumping structure for table whatsapp.chat_messages
CREATE TABLE IF NOT EXISTS `chat_messages` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `sender_id` bigint unsigned NOT NULL,
  `receiver_id` bigint unsigned NOT NULL,
  `message` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=34 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table whatsapp.chat_messages: ~31 rows (approximately)
DELETE FROM `chat_messages`;
INSERT INTO `chat_messages` (`id`, `sender_id`, `receiver_id`, `message`, `created_at`, `updated_at`) VALUES
	(1, 2, 1, 'test', '2025-07-09 22:00:03', '2025-07-09 22:00:03'),
	(2, 2, 1, 'Ttetbjcs ', '2025-07-09 22:00:09', '2025-07-09 22:00:09'),
	(3, 2, 1, 'test', '2025-07-09 22:00:18', '2025-07-09 22:00:18'),
	(4, 2, 1, 'bhdsjbdcdsn cmds', '2025-07-09 22:00:25', '2025-07-09 22:00:25'),
	(5, 2, 1, 'Halooo', '2025-07-09 22:01:16', '2025-07-09 22:01:16'),
	(6, 2, 1, 'hsh', '2025-07-09 22:16:26', '2025-07-09 22:16:26'),
	(7, 2, 1, 'Hi', '2025-07-09 22:18:08', '2025-07-09 22:18:08'),
	(8, 3, 2, 'Hai', '2025-07-09 22:22:13', '2025-07-09 22:22:13'),
	(9, 3, 1, 'Hi', '2025-07-09 22:22:21', '2025-07-09 22:22:21'),
	(10, 1, 3, 'Hi jugaa', '2025-07-09 22:28:53', '2025-07-09 22:28:53'),
	(11, 1, 3, 'Hah', '2025-07-09 22:29:19', '2025-07-09 22:29:19'),
	(12, 3, 1, 'Yaudah', '2025-07-09 22:50:03', '2025-07-09 22:50:03'),
	(13, 3, 2, 'Apaa', '2025-07-09 22:50:43', '2025-07-09 22:50:43'),
	(14, 3, 2, 'Haa', '2025-07-09 23:42:08', '2025-07-09 23:42:08'),
	(15, 3, 2, 'Hai', '2025-07-09 23:43:07', '2025-07-09 23:43:07'),
	(16, 2, 3, 'apaa', '2025-07-09 23:43:46', '2025-07-09 23:43:46'),
	(17, 2, 3, 'Gajadi', '2025-07-09 23:44:02', '2025-07-09 23:44:02'),
	(18, 3, 2, 'iyakah', '2025-07-09 23:44:07', '2025-07-09 23:44:07'),
	(19, 3, 2, 'hhmm', '2025-07-09 23:46:10', '2025-07-09 23:46:10'),
	(20, 2, 3, 'hah', '2025-07-09 23:46:15', '2025-07-09 23:46:15'),
	(21, 2, 3, 'jal', '2025-07-09 23:47:25', '2025-07-09 23:47:25'),
	(22, 3, 2, 'Kenapa', '2025-07-09 23:48:14', '2025-07-09 23:48:14'),
	(23, 2, 3, 'Koko', '2025-07-09 23:48:34', '2025-07-09 23:48:34'),
	(24, 3, 2, 'Kiko', '2025-07-09 23:48:39', '2025-07-09 23:48:39'),
	(25, 2, 3, 'loh', '2025-07-09 23:50:00', '2025-07-09 23:50:00'),
	(26, 2, 3, 'apaan', '2025-07-10 00:07:57', '2025-07-10 00:07:57'),
	(27, 3, 2, 'trus', '2025-07-10 00:08:03', '2025-07-10 00:08:03'),
	(28, 2, 3, 'jembooot', '2025-07-10 00:08:10', '2025-07-10 00:08:10'),
	(29, 2, 3, 'Jembaskut', '2025-07-10 00:08:18', '2025-07-10 00:08:18'),
	(30, 2, 3, 'oh ys', '2025-07-10 01:35:53', '2025-07-10 01:35:53'),
	(31, 2, 3, 'oh ys', '2025-07-10 01:35:57', '2025-07-10 01:35:57'),
	(32, 2, 3, 'Can I?', '2025-07-10 10:52:04', '2025-07-10 10:52:04'),
	(33, 2, 3, 'Can I?', '2025-07-10 10:52:12', '2025-07-10 10:52:12');

-- Dumping structure for table whatsapp.failed_jobs
CREATE TABLE IF NOT EXISTS `failed_jobs` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `uuid` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `connection` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `queue` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `payload` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `exception` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `failed_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `failed_jobs_uuid_unique` (`uuid`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table whatsapp.failed_jobs: ~0 rows (approximately)
DELETE FROM `failed_jobs`;

-- Dumping structure for table whatsapp.jobs
CREATE TABLE IF NOT EXISTS `jobs` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `queue` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `payload` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `attempts` tinyint unsigned NOT NULL,
  `reserved_at` int unsigned DEFAULT NULL,
  `available_at` int unsigned NOT NULL,
  `created_at` int unsigned NOT NULL,
  PRIMARY KEY (`id`),
  KEY `jobs_queue_index` (`queue`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table whatsapp.jobs: ~0 rows (approximately)
DELETE FROM `jobs`;

-- Dumping structure for table whatsapp.job_batches
CREATE TABLE IF NOT EXISTS `job_batches` (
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

-- Dumping data for table whatsapp.job_batches: ~0 rows (approximately)
DELETE FROM `job_batches`;

-- Dumping structure for table whatsapp.migrations
CREATE TABLE IF NOT EXISTS `migrations` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `migration` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `batch` int NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table whatsapp.migrations: ~4 rows (approximately)
DELETE FROM `migrations`;
INSERT INTO `migrations` (`id`, `migration`, `batch`) VALUES
	(1, '0001_01_01_000000_create_users_table', 1),
	(2, '0001_01_01_000001_create_cache_table', 1),
	(3, '0001_01_01_000002_create_jobs_table', 1),
	(4, '2025_07_09_133310_create_chat_messages_table', 2);

-- Dumping structure for table whatsapp.password_reset_tokens
CREATE TABLE IF NOT EXISTS `password_reset_tokens` (
  `email` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `token` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`email`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table whatsapp.password_reset_tokens: ~0 rows (approximately)
DELETE FROM `password_reset_tokens`;

-- Dumping structure for table whatsapp.sessions
CREATE TABLE IF NOT EXISTS `sessions` (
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

-- Dumping data for table whatsapp.sessions: ~4 rows (approximately)
DELETE FROM `sessions`;
INSERT INTO `sessions` (`id`, `user_id`, `ip_address`, `user_agent`, `payload`, `last_activity`) VALUES
	('mcPCgtVvmWvGt59h3lTYIJmKg8yaZKg9QZzWL19x', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0', 'YTo0OntzOjY6Il90b2tlbiI7czo0MDoiUndEWEJ2eEg4ZnJFSkJsNXByVkZSSGdQOExMRnRYOTE0S3BMaHFiMyI7czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MjY6Imh0dHA6Ly9sb2NhbGhvc3Q6ODAwMC9jaGF0Ijt9czo1MDoibG9naW5fd2ViXzU5YmEzNmFkZGMyYjJmOTQwMTU4MGYwMTRjN2Y1OGVhNGUzMDk4OWQiO2k6Mzt9', 1752129851),
	('Uk9JCcUZRtGdeUEwvvQVfjyihbtOl7voW4QlB8O7', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36', 'YTo0OntzOjY6Il90b2tlbiI7czo0MDoiUFZIYkRNMnExZ1k0UUFic1BFam85MDBTSXYwVVVyT2Juc1RqWDZCRCI7czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MzE6Imh0dHA6Ly9sb2NhbGhvc3Q6ODAwMC9kYXNoYm9hcmQiO31zOjUwOiJsb2dpbl93ZWJfNTliYTM2YWRkYzJiMmY5NDAxNTgwZjAxNGM3ZjU4ZWE0ZTMwOTg5ZCI7aToyO30=', 1752136561),
	('x281ekHVV3knaXyvsUiun6gQZriYQ99rCMwzdRUa', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36', 'YTo0OntzOjY6Il90b2tlbiI7czo0MDoiTWtjYldreUowVzVOaWdjaGdYR0JBeFoxTnpNRFVkdjd0aWxwTm93TCI7czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MjY6Imh0dHA6Ly9sb2NhbGhvc3Q6ODAwMC9jaGF0Ijt9czo1MDoibG9naW5fd2ViXzU5YmEzNmFkZGMyYjJmOTQwMTU4MGYwMTRjN2Y1OGVhNGUzMDk4OWQiO2k6Mzt9', 1752136489),
	('x8TsFCxGwyJVW8E84wSHwM9oyQ1s91UFrpafuqUu', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36', 'YTo0OntzOjY6Il90b2tlbiI7czo0MDoiZDNBQUJLRjZHSjNINUNTN1AyWHJONGFOYUQ1UlNQNG5OUXZqaEpjNyI7czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MjY6Imh0dHA6Ly9sb2NhbGhvc3Q6ODAwMC9jaGF0Ijt9czo1MDoibG9naW5fd2ViXzU5YmEzNmFkZGMyYjJmOTQwMTU4MGYwMTRjN2Y1OGVhNGUzMDk4OWQiO2k6Mjt9', 1752169935);

-- Dumping structure for table whatsapp.users
CREATE TABLE IF NOT EXISTS `users` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `email` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `email_verified_at` timestamp NULL DEFAULT NULL,
  `password` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `remember_token` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `users_email_unique` (`email`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table whatsapp.users: ~2 rows (approximately)
DELETE FROM `users`;
INSERT INTO `users` (`id`, `name`, `email`, `email_verified_at`, `password`, `remember_token`, `created_at`, `updated_at`) VALUES
	(1, 'Bima', 'aribimaprasetya@gmail.com', NULL, '$2y$12$a.LUSU7b4UJ667uzHGv22Oy15gpW4SD0JSX9Mi5C9ym7VM7dyIiLm', NULL, '2025-07-09 21:09:37', '2025-07-09 21:09:37'),
	(2, 'Jahraa Embulll', 'bimasaxti7@gmail.com', NULL, '$2y$12$JrgZphib9Odw6Spu23l12.5q/axBHVWQ119dEjg76fjkuckelQLnq', NULL, '2025-07-09 21:43:01', '2025-07-09 21:43:01'),
	(3, 'Jahra 2', 'jahra2@gmail.com', NULL, '$2y$12$Y.ZNw9FzQQIWbePiNRWiaeZo3LJxvYymdt.zFwWxBVD/6yTcLY7xK', NULL, '2025-07-09 22:22:04', '2025-07-09 22:22:04');

/*!40103 SET TIME_ZONE=IFNULL(@OLD_TIME_ZONE, 'system') */;
/*!40101 SET SQL_MODE=IFNULL(@OLD_SQL_MODE, '') */;
/*!40014 SET FOREIGN_KEY_CHECKS=IFNULL(@OLD_FOREIGN_KEY_CHECKS, 1) */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40111 SET SQL_NOTES=IFNULL(@OLD_SQL_NOTES, 1) */;
