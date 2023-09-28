-- phpMyAdmin SQL Dump
-- version 5.2.0
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Sep 28, 2023 at 07:10 AM
-- Server version: 10.4.27-MariaDB
-- PHP Version: 8.1.12

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `simplepersonalblog`
--

-- --------------------------------------------------------

--
-- Table structure for table `articles`
--

CREATE TABLE `articles` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `title` varchar(255) NOT NULL,
  `description` varchar(255) NOT NULL,
  `image` varchar(255) DEFAULT NULL,
  `category_id` bigint(20) UNSIGNED NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `articles`
--

INSERT INTO `articles` (`id`, `title`, `description`, `image`, `category_id`, `created_at`, `updated_at`, `deleted_at`) VALUES
(1, 'Article One', 'this is a description', NULL, 7, '2023-08-31 02:38:32', '2023-08-31 07:30:06', '2023-08-31 07:30:06'),
(2, 'Article one', 'Lorem ipsum dolor sit amet consectetur adipisicing elit. Animi nisi distinctio sapiente pariatur quas fugit iusto repellat saepe fuga expedita natus similique maiores assumenda voluptatem sed est eum, excepturi necessitatibus.', 's5Dad6looh7x3nEwH9PVfXq4uNZmE9R0YvKGnIuJ.jpg', 6, '2023-08-31 07:30:50', '2023-08-31 07:30:50', NULL),
(3, 'Article two', 'Lorem ipsum dolor sit amet consectetur adipisicing elit. Animi nisi distinctio sapiente pariatur quas fugit iusto repellat saepe fuga expedita natus similique maiores assumenda voluptatem sed est eum, excepturi necessitatibus.', 'DCbAmy7GV2Kwu9O1ydQqeUdQxkowwS7zkNCwK6zZ.jpg', 4, '2023-08-31 07:31:10', '2023-08-31 07:31:10', NULL),
(4, 'Article three', 'Lorem ipsum dolor sit amet consectetur adipisicing elit. Animi nisi distinctio sapiente pariatur quas fugit iusto repellat saepe fuga expedita natus similique maiores assumenda voluptatem sed est eum, excepturi necessitatibus.', 'Pfgt80tuawqdlxodQESqrnPwIaV0dKujwT8LhK5L.jpg', 6, '2023-08-31 07:31:35', '2023-08-31 07:31:35', NULL),
(5, 'Article four', 'Lorem ipsum dolor sit amet consectetur adipisicing elit. Animi nisi distinctio sapiente pariatur quas fugit iusto repellat saepe fuga expedita natus similique maiores assumenda voluptatem sed est eum, excepturi necessitatibus.', '7LgpQzDPU0ro069WRRBDRVHmB7yZBcqpNsHMYYXr.jpg', 6, '2023-08-31 07:32:27', '2023-08-31 07:32:27', NULL),
(6, 'Article five', 'Lorem ipsum dolor sit amet consectetur adipisicing elit. Animi nisi distinctio sapiente pariatur quas fugit iusto repellat saepe fuga expedita natus similique maiores assumenda voluptatem sed est eum, excepturi necessitatibus.', 'yNNs5YYUn4gibN03dmumPHSQXdAQv4AzDbj62K5m.jpg', 6, '2023-08-31 07:32:49', '2023-08-31 07:32:49', NULL),
(7, 'Article six', 'Lorem ipsum dolor sit amet consectetur adipisicing elit. Animi nisi distinctio sapiente pariatur quas fugit iusto repellat saepe fuga expedita natus similique maiores assumenda voluptatem sed est eum, excepturi necessitatibus.', 'qhXLvWOd2sPLVzkiJUngd8z9eUJUFxUMg7RwTRfZ.jpg', 8, '2023-08-31 07:33:14', '2023-09-02 02:29:36', '2023-09-02 02:29:36'),
(8, 'Article Seven', 'loremLorem, ipsum dolor sit amet consectetur adipisicing elit. Tempore fugiat eius ducimus, delectus quos corporis asp', 'Oxs76maMw4EvIuuiae9M9icoxjt7XnJDMXXgQ75D.jpg', 14, '2023-09-02 02:09:24', '2023-09-02 02:27:32', '2023-09-02 02:27:32');

-- --------------------------------------------------------

--
-- Table structure for table `article_tag`
--

CREATE TABLE `article_tag` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `article_id` bigint(20) UNSIGNED NOT NULL,
  `tag_id` bigint(20) UNSIGNED NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `article_tag`
--

INSERT INTO `article_tag` (`id`, `article_id`, `tag_id`, `created_at`, `updated_at`) VALUES
(6, 2, 12, NULL, NULL),
(7, 2, 14, NULL, NULL),
(8, 2, 15, NULL, NULL),
(9, 3, 17, NULL, NULL),
(10, 3, 18, NULL, NULL),
(11, 4, 19, NULL, NULL),
(12, 4, 20, NULL, NULL),
(13, 5, 23, NULL, NULL),
(14, 5, 24, NULL, NULL),
(15, 6, 17, NULL, NULL),
(16, 6, 19, NULL, NULL);

-- --------------------------------------------------------

--
-- Table structure for table `categories`
--

CREATE TABLE `categories` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `categories`
--

INSERT INTO `categories` (`id`, `name`, `created_at`, `updated_at`, `deleted_at`) VALUES
(1, 'category one', '2023-08-26 04:48:27', '2023-08-26 04:51:34', '2023-08-26 04:51:34'),
(2, 'category 1', '2023-08-26 04:51:43', '2023-08-28 02:46:58', '2023-08-28 02:46:58'),
(3, 'category 2', '2023-08-26 04:51:56', '2023-08-26 04:51:56', NULL),
(4, 'category 3', '2023-08-26 04:52:04', '2023-08-26 04:52:04', NULL),
(5, 'category 4', '2023-08-26 04:52:09', '2023-08-26 04:52:09', NULL),
(6, 'category 5', '2023-08-26 04:52:14', '2023-08-26 04:52:14', NULL),
(7, 'category 6', '2023-08-26 04:52:19', '2023-08-26 04:52:19', NULL),
(8, 'category 7', '2023-08-26 04:52:23', '2023-08-26 04:52:23', NULL),
(9, 'category 8', '2023-08-26 04:52:28', '2023-08-26 04:52:28', NULL),
(10, 'category 9', '2023-08-26 04:52:33', '2023-08-26 04:52:33', NULL),
(11, 'category 10', '2023-08-26 04:52:38', '2023-08-26 04:52:38', NULL),
(12, 'category 11', '2023-08-26 04:52:43', '2023-08-26 04:52:43', NULL),
(13, 'category 12', '2023-08-26 04:52:50', '2023-08-26 04:52:50', NULL),
(14, 'Category 13', '2023-09-02 02:08:27', '2023-09-02 02:08:27', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `failed_jobs`
--

CREATE TABLE `failed_jobs` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `uuid` varchar(255) NOT NULL,
  `connection` text NOT NULL,
  `queue` text NOT NULL,
  `payload` longtext NOT NULL,
  `exception` longtext NOT NULL,
  `failed_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `migrations`
--

CREATE TABLE `migrations` (
  `id` int(10) UNSIGNED NOT NULL,
  `migration` varchar(255) NOT NULL,
  `batch` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `migrations`
--

INSERT INTO `migrations` (`id`, `migration`, `batch`) VALUES
(1, '2014_10_12_000000_create_users_table', 1),
(2, '2014_10_12_100000_create_password_reset_tokens_table', 1),
(3, '2014_10_12_100000_create_password_resets_table', 1),
(4, '2019_08_19_000000_create_failed_jobs_table', 1),
(5, '2019_12_14_000001_create_personal_access_tokens_table', 1),
(6, '2023_08_24_111205_create_categories_table', 1),
(7, '2023_08_24_111248_create_articles_table', 1),
(8, '2023_08_24_111313_create_tags_table', 1),
(10, '2023_08_26_085355_add_column_to_tags_table', 2),
(11, '2023_08_26_085819_add_column_to_categories_table', 3),
(12, '2023_08_26_090023_add_column_to_articles_table', 3),
(13, '2023_08_28_121120_create_article_tag_table', 4),
(14, '2023_08_28_122623_change_articles_table_column', 5);

-- --------------------------------------------------------

--
-- Table structure for table `password_resets`
--

CREATE TABLE `password_resets` (
  `email` varchar(255) NOT NULL,
  `token` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `password_reset_tokens`
--

CREATE TABLE `password_reset_tokens` (
  `email` varchar(255) NOT NULL,
  `token` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `personal_access_tokens`
--

CREATE TABLE `personal_access_tokens` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `tokenable_type` varchar(255) NOT NULL,
  `tokenable_id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `token` varchar(64) NOT NULL,
  `abilities` text DEFAULT NULL,
  `last_used_at` timestamp NULL DEFAULT NULL,
  `expires_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `tags`
--

CREATE TABLE `tags` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `tags`
--

INSERT INTO `tags` (`id`, `name`, `created_at`, `updated_at`, `deleted_at`) VALUES
(11, 'First Tag', '2023-08-26 03:56:53', '2023-08-26 03:56:55', '2023-08-26 03:56:55'),
(12, 'First Tag', '2023-08-26 04:02:13', '2023-08-26 04:02:13', NULL),
(13, 'Second Tag', '2023-08-26 04:02:21', '2023-08-26 04:02:25', '2023-08-26 04:02:25'),
(14, 'Tag 2', '2023-08-26 04:02:52', '2023-08-26 04:02:52', NULL),
(15, 'Tag 3', '2023-08-26 04:02:56', '2023-08-26 04:02:56', NULL),
(16, 'Tag 4', '2023-08-26 04:03:02', '2023-08-26 04:03:02', NULL),
(17, 'Tag 5', '2023-08-26 04:03:08', '2023-08-26 04:03:08', NULL),
(18, 'Tag 6', '2023-08-26 04:03:13', '2023-08-26 04:03:13', NULL),
(19, 'Tag 7', '2023-08-26 04:03:18', '2023-08-26 04:03:18', NULL),
(20, 'Tag 8', '2023-08-26 04:03:23', '2023-08-26 04:03:23', NULL),
(21, 'Tag 9', '2023-08-26 04:03:28', '2023-08-26 04:03:28', NULL),
(22, 'Tag 10', '2023-08-26 04:03:34', '2023-08-26 04:03:34', NULL),
(23, 'Tag 11', '2023-08-26 04:03:39', '2023-08-26 04:03:39', NULL),
(24, 'Tag 12', '2023-08-26 04:03:44', '2023-08-26 04:03:44', NULL),
(25, 'Tag 13', '2023-08-26 04:03:50', '2023-08-26 04:03:50', NULL),
(26, 'Tag 14', '2023-08-26 04:03:59', '2023-08-26 04:03:59', NULL),
(27, 'tag 15', '2023-08-26 04:04:07', '2023-08-26 04:04:07', NULL),
(28, 'tag 16', '2023-08-26 04:04:15', '2023-08-26 04:04:15', NULL),
(29, 'tag 17', '2023-08-26 04:04:24', '2023-08-26 04:04:24', NULL),
(30, 'Tag 18', '2023-08-26 04:04:33', '2023-08-26 04:04:33', NULL),
(31, 'Tag 19', '2023-08-26 04:04:37', '2023-08-26 04:04:37', NULL),
(32, 'Tag 20', '2023-08-26 04:04:41', '2023-08-26 04:04:41', NULL),
(33, 'Tag 21', '2023-09-02 02:08:19', '2023-09-02 02:08:19', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `email` varchar(255) NOT NULL,
  `email_verified_at` timestamp NULL DEFAULT NULL,
  `password` varchar(255) NOT NULL,
  `remember_token` varchar(100) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `name`, `email`, `email_verified_at`, `password`, `remember_token`, `created_at`, `updated_at`) VALUES
(1, 'admin', 'admin@gmail.com', NULL, '$2y$10$YjK/DsPgt8TlL7UPRncfvObJ/QcRvxCnWFkotHF/FZhUvjdEyhELS', NULL, '2023-08-24 06:24:18', '2023-08-24 06:24:18');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `articles`
--
ALTER TABLE `articles`
  ADD PRIMARY KEY (`id`),
  ADD KEY `articles_category_id_foreign` (`category_id`);

--
-- Indexes for table `article_tag`
--
ALTER TABLE `article_tag`
  ADD PRIMARY KEY (`id`),
  ADD KEY `article_tag_article_id_foreign` (`article_id`),
  ADD KEY `article_tag_tag_id_foreign` (`tag_id`);

--
-- Indexes for table `categories`
--
ALTER TABLE `categories`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `failed_jobs`
--
ALTER TABLE `failed_jobs`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `failed_jobs_uuid_unique` (`uuid`);

--
-- Indexes for table `migrations`
--
ALTER TABLE `migrations`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `password_resets`
--
ALTER TABLE `password_resets`
  ADD KEY `password_resets_email_index` (`email`);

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
  ADD KEY `personal_access_tokens_tokenable_type_tokenable_id_index` (`tokenable_type`,`tokenable_id`);

--
-- Indexes for table `tags`
--
ALTER TABLE `tags`
  ADD PRIMARY KEY (`id`);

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
-- AUTO_INCREMENT for table `articles`
--
ALTER TABLE `articles`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT for table `article_tag`
--
ALTER TABLE `article_tag`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=71;

--
-- AUTO_INCREMENT for table `categories`
--
ALTER TABLE `categories`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=15;

--
-- AUTO_INCREMENT for table `failed_jobs`
--
ALTER TABLE `failed_jobs`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `migrations`
--
ALTER TABLE `migrations`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=15;

--
-- AUTO_INCREMENT for table `personal_access_tokens`
--
ALTER TABLE `personal_access_tokens`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `tags`
--
ALTER TABLE `tags`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=34;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `articles`
--
ALTER TABLE `articles`
  ADD CONSTRAINT `articles_category_id_foreign` FOREIGN KEY (`category_id`) REFERENCES `categories` (`id`);

--
-- Constraints for table `article_tag`
--
ALTER TABLE `article_tag`
  ADD CONSTRAINT `article_tag_article_id_foreign` FOREIGN KEY (`article_id`) REFERENCES `articles` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `article_tag_tag_id_foreign` FOREIGN KEY (`tag_id`) REFERENCES `tags` (`id`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
