-- phpMyAdmin SQL Dump
-- version 5.2.1deb3
-- https://www.phpmyadmin.net/
--
-- Hôte : localhost:3306
-- Généré le : dim. 15 mars 2026 à 22:18
-- Version du serveur : 8.0.45-0ubuntu0.24.04.1
-- Version de PHP : 8.3.6

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Base de données : `freeds`
--

-- --------------------------------------------------------

--
-- Structure de la table `ads`
--

CREATE TABLE `ads` (
  `id` bigint UNSIGNED NOT NULL,
  `title` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `description` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `price` decimal(8,2) NOT NULL,
  `localisation` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `condition` enum('neuf','bon etat','abimé') COLLATE utf8mb4_unicode_ci NOT NULL,
  `category_id` bigint UNSIGNED NOT NULL,
  `user_id` bigint UNSIGNED NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Déchargement des données de la table `ads`
--

INSERT INTO `ads` (`id`, `title`, `description`, `price`, `localisation`, `condition`, `category_id`, `user_id`, `created_at`, `updated_at`) VALUES
(9, 'robe de luxe', 'bonne qualité', 47.00, 'paris', 'bon etat', 19, 14, '2026-03-15 21:13:59', '2026-03-15 21:13:59'),
(10, 'vetement homme', 'vetement homme, bon prix', 50.00, 'lyon', 'neuf', 5, 14, '2026-03-15 21:16:13', '2026-03-15 21:16:13'),
(11, 'bijoux', 'excellent pour des sorties', 89.00, 'dabou', 'abimé', 18, 14, '2026-03-15 21:17:25', '2026-03-15 21:17:25'),
(12, 'chaussure', 'bon marché', 78.00, 'abidjan', 'neuf', 13, 14, '2026-03-15 21:18:32', '2026-03-15 21:18:32'),
(13, 'article', 'bijoux de qualité', 54.00, 'lens', 'bon etat', 18, 14, '2026-03-15 21:20:37', '2026-03-15 21:20:37'),
(14, 'foular', 'bonne qualité', 25.00, 'abidjan', 'neuf', 19, 10, '2026-03-15 21:25:25', '2026-03-15 21:25:25'),
(15, 'sac chic chic', 'sac bon marché', 45.00, 'lima', 'abimé', 19, 10, '2026-03-15 21:28:08', '2026-03-15 21:28:08'),
(16, 'lunette', 'lunette de soleil bon marché', 27.00, 'monaco', 'bon etat', 18, 10, '2026-03-15 21:29:22', '2026-03-15 21:29:22'),
(17, 'vetement de mode', 'bonne qualité', 100.00, 'yopougon', 'neuf', 19, 10, '2026-03-15 21:36:05', '2026-03-15 21:36:05'),
(18, 'chemise', 'chemise de plage', 27.00, 'paris', 'bon etat', 5, 10, '2026-03-15 21:37:03', '2026-03-15 21:37:03'),
(19, 'jean', 'jeans pour homme', 29.00, 'leeds', 'neuf', 5, 10, '2026-03-15 21:38:11', '2026-03-15 21:38:11'),
(20, 'blousons', 'bon marché', 99.00, 'lyon', 'neuf', 19, 10, '2026-03-15 21:39:16', '2026-03-15 21:39:16'),
(21, 'robe de luxe', 'robe pour une belle soirée entre amoureux', 120.00, 'london', 'bon etat', 19, 10, '2026-03-15 21:40:50', '2026-03-15 21:40:50');

-- --------------------------------------------------------

--
-- Structure de la table `ad_photos`
--

CREATE TABLE `ad_photos` (
  `id` bigint UNSIGNED NOT NULL,
  `path` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `ad_id` bigint UNSIGNED NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Déchargement des données de la table `ad_photos`
--

INSERT INTO `ad_photos` (`id`, `path`, `ad_id`, `created_at`, `updated_at`) VALUES
(10, 'ads/20cCdeL79c5nph0K9EAWmpHusyVw2rUIpGWtAEFO.jpg', 9, '2026-03-15 21:13:59', '2026-03-15 21:13:59'),
(11, 'ads/M0spSwDfN8Okr9v8ofsxiPndjJMnailpyL3ImqHE.jpg', 10, '2026-03-15 21:16:14', '2026-03-15 21:16:14'),
(12, 'ads/Po7T36THOMwkeiyua2eeRnwtl7PRvxQaKoyMXr52.jpg', 11, '2026-03-15 21:17:25', '2026-03-15 21:17:25'),
(13, 'ads/zUlaVqIR3gdaeT14Wq9pUq1I4KP4kG1q11CN2C7K.jpg', 12, '2026-03-15 21:18:32', '2026-03-15 21:18:32'),
(14, 'ads/WXpFh5trhId8c7xeVU6tt3UlLStJrg7m4ej7qYQq.png', 13, '2026-03-15 21:20:37', '2026-03-15 21:20:37'),
(15, 'ads/fEVsuNC9qn7Yw7Yle6DxVqBllSEfYGoIWEEZTfe2.jpg', 14, '2026-03-15 21:25:26', '2026-03-15 21:25:26'),
(16, 'ads/u6SrEJHbXq6LuX3s5w4M2ZNvMbBkmHHW5ZbhGFvH.jpg', 15, '2026-03-15 21:28:08', '2026-03-15 21:28:08'),
(17, 'ads/mVwDqz13OoDJLKiH7VqoPYYvuXdvmBhAxm6BmEYZ.jpg', 16, '2026-03-15 21:29:22', '2026-03-15 21:29:22'),
(18, 'ads/gu4jG1fsGi3Jt3ryEgkfiBdF42cHcdrzQkmOezhB.png', 17, '2026-03-15 21:36:05', '2026-03-15 21:36:05'),
(19, 'ads/7sfqv4KSQxW8mBsbJsEVaRlyKfIuQ4QviPIajIRO.jpg', 18, '2026-03-15 21:37:03', '2026-03-15 21:37:03'),
(20, 'ads/NPsmuSDymrnrY9tS1AbXEycG5sK8iqdo4Tw0SG9m.jpg', 19, '2026-03-15 21:38:11', '2026-03-15 21:38:11'),
(21, 'ads/ltk68ugTJPyU0j8aQ25DATyBpZIcQaU9FPTmtUg8.jpg', 20, '2026-03-15 21:39:16', '2026-03-15 21:39:16'),
(22, 'ads/Dz1nWK0LotmGnsCNykshBJTAK4hjlvpWevgsPS0a.jpg', 21, '2026-03-15 21:40:51', '2026-03-15 21:40:51');

-- --------------------------------------------------------

--
-- Structure de la table `cache`
--

CREATE TABLE `cache` (
  `key` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `value` mediumtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `expiration` int NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Déchargement des données de la table `cache`
--

INSERT INTO `cache` (`key`, `value`, `expiration`) VALUES
('laravel-cache-902ba3cda1883801594b6e1b452790cc53948fda', 'i:1;', 1773270981),
('laravel-cache-902ba3cda1883801594b6e1b452790cc53948fda:timer', 'i:1773270981;', 1773270981),
('laravel-cache-b1d5781111d84f7b3fe45a0852e59758cd7a87e5', 'i:1;', 1773411502),
('laravel-cache-b1d5781111d84f7b3fe45a0852e59758cd7a87e5:timer', 'i:1773411502;', 1773411502),
('laravel-cache-bd307a3ec329e10a2cff8fb87480823da114f8f4', 'i:1;', 1773441127),
('laravel-cache-bd307a3ec329e10a2cff8fb87480823da114f8f4:timer', 'i:1773441127;', 1773441127),
('laravel-cache-fe5dbbcea5ce7e2988b8c69bcfdfde8904aabc1f', 'i:1;', 1773271259),
('laravel-cache-fe5dbbcea5ce7e2988b8c69bcfdfde8904aabc1f:timer', 'i:1773271259;', 1773271259);

-- --------------------------------------------------------

--
-- Structure de la table `cache_locks`
--

CREATE TABLE `cache_locks` (
  `key` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `owner` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `expiration` int NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Structure de la table `categories`
--

CREATE TABLE `categories` (
  `id` bigint UNSIGNED NOT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `parent_id` bigint UNSIGNED DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Déchargement des données de la table `categories`
--

INSERT INTO `categories` (`id`, `name`, `parent_id`, `created_at`, `updated_at`) VALUES
(5, 'vetement', NULL, '2026-03-15 20:54:11', '2026-03-15 20:54:11'),
(8, 'jeu', NULL, '2026-03-15 20:54:11', '2026-03-15 20:54:11'),
(9, 'electronique', NULL, '2026-03-15 20:57:28', '2026-03-15 20:57:28'),
(11, 'meubles', NULL, '2026-03-15 21:01:36', '2026-03-15 21:01:36'),
(12, 'sport', NULL, '2026-03-15 21:03:14', '2026-03-15 21:03:14'),
(13, 'chaussures', NULL, '2026-03-15 21:03:14', '2026-03-15 21:03:14'),
(14, 'cuisine', NULL, '2026-03-15 21:03:14', '2026-03-15 21:03:14'),
(15, 'batiment', NULL, '2026-03-15 21:03:14', '2026-03-15 21:03:14'),
(16, 'outil bricollage', NULL, '2026-03-15 21:03:14', '2026-03-15 21:03:14'),
(17, 'tech', NULL, '2026-03-15 21:03:14', '2026-03-15 21:03:14'),
(18, 'bijoux', NULL, '2026-03-15 21:03:14', '2026-03-15 21:03:14'),
(19, 'mode', NULL, '2026-03-15 21:03:14', '2026-03-15 21:03:14'),
(20, 'autre', NULL, '2026-03-15 21:03:14', '2026-03-15 21:03:14');

-- --------------------------------------------------------

--
-- Structure de la table `failed_jobs`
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
-- Structure de la table `jobs`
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
-- Structure de la table `job_batches`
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
-- Structure de la table `migrations`
--

CREATE TABLE `migrations` (
  `id` int UNSIGNED NOT NULL,
  `migration` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `batch` int NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Déchargement des données de la table `migrations`
--

INSERT INTO `migrations` (`id`, `migration`, `batch`) VALUES
(1, '0001_01_01_000001_create_cache_table', 1),
(2, '0001_01_01_000002_create_jobs_table', 1),
(3, '2026_03_11_162835_create_users_table', 1),
(4, '2026_03_11_162941_create_categories_table', 1),
(5, '2026_03_11_163036_create_ads_table', 1),
(6, '2026_03_11_163128_createad-photo_table', 1),
(7, '2026_03_15_143652_add_role_to_users_table', 2);

-- --------------------------------------------------------

--
-- Structure de la table `password_reset_tokens`
--

CREATE TABLE `password_reset_tokens` (
  `email` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `token` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Structure de la table `sessions`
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
-- Déchargement des données de la table `sessions`
--

INSERT INTO `sessions` (`id`, `user_id`, `ip_address`, `user_agent`, `payload`, `last_activity`) VALUES
('gVqtx0BHD02AfPRmmk67dr2ISenAEK7uuKCzlKCE', 10, '127.0.0.1', 'Mozilla/5.0 (X11; Ubuntu; Linux x86_64; rv:148.0) Gecko/20100101 Firefox/148.0', 'YTo0OntzOjY6Il90b2tlbiI7czo0MDoiZDlMOWVmbnRjVDhFVzlxdUFhQ1ljWENxYnNuZjQ3ZmZvbDhmVWFDeCI7czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6MjE6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMCI7czo1OiJyb3V0ZSI7Tjt9czo1MDoibG9naW5fd2ViXzU5YmEzNmFkZGMyYjJmOTQwMTU4MGYwMTRjN2Y1OGVhNGUzMDk4OWQiO2k6MTA7fQ==', 1773611630);

-- --------------------------------------------------------

--
-- Structure de la table `users`
--

CREATE TABLE `users` (
  `id` bigint UNSIGNED NOT NULL,
  `login` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `email` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `phone` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `role` enum('user','admin') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'user',
  `password` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `email_verified_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Déchargement des données de la table `users`
--

INSERT INTO `users` (`id`, `login`, `email`, `phone`, `role`, `password`, `email_verified_at`, `created_at`, `updated_at`) VALUES
(9, 'Mix', 'mix@gmail.com', '0704021081', 'user', '$2y$12$0rd77oYStReTZa7jTcweUeOV4/9PKVUw02wpHb58cOSJZYC6ruqaW', NULL, '2026-03-12 22:08:41', '2026-03-12 22:08:41'),
(10, 'Nnova', 'nnovamix89@gmail.com', '0718338720', 'admin', '$2y$12$VW/82Rp7OuWZ6QRqVrkS0ePely0DStsDR2kiXxtGfKK0rdixchAXC', '2026-03-13 14:19:04', '2026-03-12 22:12:48', '2026-03-15 10:48:36'),
(11, 'yaho', 'junior.privat@yahoo.com', '0718338720', 'user', '$2y$12$yXu7dBxxNnvJAPhyvbT1E.U96/3gSW/MCdB9uhYPcoWYIyZsRzoZa', NULL, '2026-03-12 22:56:23', '2026-03-12 22:56:23'),
(13, 'exemple', 'exemple@gmail.com', '0718338720', 'user', '$2y$12$woOMDKLOnuJqh/OoW4c3bODUw33HxUaSMQb6x/yYVdwKqZbWo1YsK', NULL, '2026-03-13 22:30:00', '2026-03-13 23:07:37'),
(14, 'max', 'juniorprivatdieu@gmail.com', '0718338720', 'admin', '$2y$12$8a5luun/dul/7qqtg.oGr.lOjCva2BuZ2qEkBXpEbJBSl1xphF1vy', '2026-03-15 12:10:03', '2026-03-15 12:03:22', '2026-03-15 12:10:03');

--
-- Index pour les tables déchargées
--

--
-- Index pour la table `ads`
--
ALTER TABLE `ads`
  ADD PRIMARY KEY (`id`),
  ADD KEY `ads_category_id_foreign` (`category_id`),
  ADD KEY `ads_user_id_foreign` (`user_id`);

--
-- Index pour la table `ad_photos`
--
ALTER TABLE `ad_photos`
  ADD PRIMARY KEY (`id`),
  ADD KEY `ad_photos_ad_id_foreign` (`ad_id`);

--
-- Index pour la table `cache`
--
ALTER TABLE `cache`
  ADD PRIMARY KEY (`key`),
  ADD KEY `cache_expiration_index` (`expiration`);

--
-- Index pour la table `cache_locks`
--
ALTER TABLE `cache_locks`
  ADD PRIMARY KEY (`key`),
  ADD KEY `cache_locks_expiration_index` (`expiration`);

--
-- Index pour la table `categories`
--
ALTER TABLE `categories`
  ADD PRIMARY KEY (`id`),
  ADD KEY `categories_parent_id_foreign` (`parent_id`);

--
-- Index pour la table `failed_jobs`
--
ALTER TABLE `failed_jobs`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `failed_jobs_uuid_unique` (`uuid`);

--
-- Index pour la table `jobs`
--
ALTER TABLE `jobs`
  ADD PRIMARY KEY (`id`),
  ADD KEY `jobs_queue_index` (`queue`);

--
-- Index pour la table `job_batches`
--
ALTER TABLE `job_batches`
  ADD PRIMARY KEY (`id`);

--
-- Index pour la table `migrations`
--
ALTER TABLE `migrations`
  ADD PRIMARY KEY (`id`);

--
-- Index pour la table `password_reset_tokens`
--
ALTER TABLE `password_reset_tokens`
  ADD PRIMARY KEY (`email`);

--
-- Index pour la table `sessions`
--
ALTER TABLE `sessions`
  ADD PRIMARY KEY (`id`),
  ADD KEY `sessions_user_id_index` (`user_id`),
  ADD KEY `sessions_last_activity_index` (`last_activity`);

--
-- Index pour la table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `users_login_unique` (`login`),
  ADD UNIQUE KEY `users_email_unique` (`email`);

--
-- AUTO_INCREMENT pour les tables déchargées
--

--
-- AUTO_INCREMENT pour la table `ads`
--
ALTER TABLE `ads`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=22;

--
-- AUTO_INCREMENT pour la table `ad_photos`
--
ALTER TABLE `ad_photos`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=23;

--
-- AUTO_INCREMENT pour la table `categories`
--
ALTER TABLE `categories`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=21;

--
-- AUTO_INCREMENT pour la table `failed_jobs`
--
ALTER TABLE `failed_jobs`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT pour la table `jobs`
--
ALTER TABLE `jobs`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT pour la table `migrations`
--
ALTER TABLE `migrations`
  MODIFY `id` int UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT pour la table `users`
--
ALTER TABLE `users`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=15;

--
-- Contraintes pour les tables déchargées
--

--
-- Contraintes pour la table `ads`
--
ALTER TABLE `ads`
  ADD CONSTRAINT `ads_category_id_foreign` FOREIGN KEY (`category_id`) REFERENCES `categories` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `ads_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Contraintes pour la table `ad_photos`
--
ALTER TABLE `ad_photos`
  ADD CONSTRAINT `ad_photos_ad_id_foreign` FOREIGN KEY (`ad_id`) REFERENCES `ads` (`id`) ON DELETE CASCADE;

--
-- Contraintes pour la table `categories`
--
ALTER TABLE `categories`
  ADD CONSTRAINT `categories_parent_id_foreign` FOREIGN KEY (`parent_id`) REFERENCES `categories` (`id`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
