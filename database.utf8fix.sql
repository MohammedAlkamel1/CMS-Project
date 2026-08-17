-- ============================================================
-- MySQL dump for database: if0_42442745_twrnafsk2027
-- Compatible with phpMyAdmin on InfinityFree hosting
-- Generated: 2026-07-19
-- ============================================================

CREATE DATABASE IF NOT EXISTS `if0_42442745_twrnafsk2027` DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE `if0_42442745_twrnafsk2027`;

SET NAMES utf8mb4;
SET FOREIGN_KEY_CHECKS = 0;
SET SQL_MODE = 'NO_AUTO_VALUE_ON_ZERO';

-- -----------------------------------------------------------
-- Table: users
-- -----------------------------------------------------------
CREATE TABLE IF NOT EXISTS `users` (
  `id` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
  `name` VARCHAR(255) NOT NULL,
  `username` VARCHAR(255) NULL,
  `role` VARCHAR(255) NOT NULL DEFAULT 'user',
  `avatar` VARCHAR(255) NULL,
  `bio` TEXT NULL,
  `is_active` TINYINT(1) NOT NULL DEFAULT 1,
  `phone` VARCHAR(255) NULL,
  `status` VARCHAR(255) NOT NULL DEFAULT 'active',
  `two_factor_enabled` TINYINT(1) NOT NULL DEFAULT 0,
  `two_factor_secret` VARCHAR(255) NULL,
  `last_login_at` TIMESTAMP NULL,
  `email` VARCHAR(255) NOT NULL,
  `email_verified_at` TIMESTAMP NULL,
  `password` VARCHAR(255) NOT NULL,
  `remember_token` VARCHAR(100) NULL,
  `created_at` TIMESTAMP NULL,
  `updated_at` TIMESTAMP NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `users_email_unique` (`email`),
  INDEX `users_email_index` (`email`),
  INDEX `users_status_index` (`status`),
  INDEX `users_last_login_at_index` (`last_login_at`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- -----------------------------------------------------------
-- Table: password_reset_tokens
-- -----------------------------------------------------------
CREATE TABLE IF NOT EXISTS `password_reset_tokens` (
  `email` VARCHAR(255) NOT NULL,
  `token` VARCHAR(255) NOT NULL,
  `created_at` TIMESTAMP NULL,
  PRIMARY KEY (`email`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- -----------------------------------------------------------
-- Table: sessions
-- -----------------------------------------------------------
CREATE TABLE IF NOT EXISTS `sessions` (
  `id` VARCHAR(255) NOT NULL,
  `user_id` BIGINT UNSIGNED NULL,
  `ip_address` VARCHAR(45) NULL,
  `user_agent` TEXT NULL,
  `payload` LONGTEXT NOT NULL,
  `last_activity` INT NOT NULL,
  PRIMARY KEY (`id`),
  INDEX `sessions_user_id_index` (`user_id`),
  INDEX `sessions_last_activity_index` (`last_activity`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- -----------------------------------------------------------
-- Table: cache
-- -----------------------------------------------------------
CREATE TABLE IF NOT EXISTS `cache` (
  `key` VARCHAR(255) NOT NULL,
  `value` MEDIUMTEXT NOT NULL,
  `expiration` INT NOT NULL,
  PRIMARY KEY (`key`),
  INDEX `cache_expiration_index` (`expiration`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- -----------------------------------------------------------
-- Table: cache_locks
-- -----------------------------------------------------------
CREATE TABLE IF NOT EXISTS `cache_locks` (
  `key` VARCHAR(255) NOT NULL,
  `owner` VARCHAR(255) NOT NULL,
  `expiration` INT NOT NULL,
  PRIMARY KEY (`key`),
  INDEX `cache_locks_expiration_index` (`expiration`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- -----------------------------------------------------------
-- Table: jobs
-- -----------------------------------------------------------
CREATE TABLE IF NOT EXISTS `jobs` (
  `id` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
  `queue` VARCHAR(255) NOT NULL,
  `payload` LONGTEXT NOT NULL,
  `attempts` TINYINT UNSIGNED NOT NULL,
  `reserved_at` INT UNSIGNED NULL,
  `available_at` INT UNSIGNED NOT NULL,
  `created_at` INT UNSIGNED NOT NULL,
  PRIMARY KEY (`id`),
  INDEX `jobs_queue_index` (`queue`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- -----------------------------------------------------------
-- Table: job_batches
-- -----------------------------------------------------------
CREATE TABLE IF NOT EXISTS `job_batches` (
  `id` VARCHAR(255) NOT NULL,
  `name` VARCHAR(255) NOT NULL,
  `total_jobs` INT NOT NULL,
  `pending_jobs` INT NOT NULL,
  `failed_jobs` INT NOT NULL,
  `failed_job_ids` LONGTEXT NOT NULL,
  `options` MEDIUMTEXT NULL,
  `cancelled_at` INT NULL,
  `created_at` INT NOT NULL,
  `finished_at` INT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- -----------------------------------------------------------
-- Table: failed_jobs
-- -----------------------------------------------------------
CREATE TABLE IF NOT EXISTS `failed_jobs` (
  `id` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
  `uuid` VARCHAR(255) NOT NULL,
  `connection` TEXT NOT NULL,
  `queue` TEXT NOT NULL,
  `payload` LONGTEXT NOT NULL,
  `exception` LONGTEXT NOT NULL,
  `failed_at` TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `failed_jobs_uuid_unique` (`uuid`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- -----------------------------------------------------------
-- Table: categories
-- -----------------------------------------------------------
CREATE TABLE IF NOT EXISTS `categories` (
  `id` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
  `name` VARCHAR(255) NOT NULL,
  `slug` VARCHAR(255) NOT NULL,
  `description` TEXT NULL,
  `image` VARCHAR(255) NULL,
  `meta_title` VARCHAR(255) NULL,
  `meta_description` TEXT NULL,
  `meta_keywords` TEXT NULL,
  `count` INT NOT NULL DEFAULT 0,
  `created_at` TIMESTAMP NULL,
  `updated_at` TIMESTAMP NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `categories_slug_unique` (`slug`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- -----------------------------------------------------------
-- Table: articles
-- -----------------------------------------------------------
CREATE TABLE IF NOT EXISTS `articles` (
  `id` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
  `category_id` BIGINT UNSIGNED NOT NULL,
  `title` VARCHAR(255) NOT NULL,
  `slug` VARCHAR(255) NOT NULL,
  `excerpt` TEXT NOT NULL,
  `content` LONGTEXT NOT NULL,
  `image` VARCHAR(255) NOT NULL,
  `author_name` VARCHAR(255) NOT NULL,
  `author_avatar` VARCHAR(255) NOT NULL,
  `author_bio` TEXT NOT NULL,
  `publish_date` VARCHAR(255) NOT NULL,
  `reading_time` VARCHAR(255) NOT NULL,
  `status` VARCHAR(255) NOT NULL DEFAULT 'published',
  `is_featured` TINYINT(1) NOT NULL DEFAULT 0,
  `allow_comments` TINYINT(1) NOT NULL DEFAULT 1,
  `show_author` TINYINT(1) NOT NULL DEFAULT 1,
  `is_sticky` TINYINT(1) NOT NULL DEFAULT 0,
  `meta_title` VARCHAR(255) NULL,
  `meta_description` TEXT NULL,
  `meta_keywords` TEXT NULL,
  `focus_keyword` VARCHAR(255) NULL,
  `seo_score` INT NOT NULL DEFAULT 0,
  `tags` JSON NOT NULL,
  `created_at` TIMESTAMP NULL,
  `updated_at` TIMESTAMP NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `articles_slug_unique` (`slug`),
  INDEX `articles_category_id_index` (`category_id`),
  INDEX `articles_status_publish_date_index` (`status`, `publish_date`),
  INDEX `articles_status_is_featured_index` (`status`, `is_featured`),
  CONSTRAINT `articles_category_id_foreign` FOREIGN KEY (`category_id`) REFERENCES `categories` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- -----------------------------------------------------------
-- Table: comments
-- -----------------------------------------------------------
CREATE TABLE IF NOT EXISTS `comments` (
  `id` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
  `article_id` BIGINT UNSIGNED NOT NULL,
  `user` VARCHAR(255) NOT NULL,
  `text` TEXT NOT NULL,
  `date` VARCHAR(255) NOT NULL,
  `status` VARCHAR(255) NOT NULL DEFAULT 'approved',
  `created_at` TIMESTAMP NULL,
  `updated_at` TIMESTAMP NULL,
  PRIMARY KEY (`id`),
  INDEX `comments_article_id_index` (`article_id`),
  INDEX `comments_article_id_status_index` (`article_id`, `status`),
  CONSTRAINT `comments_article_id_foreign` FOREIGN KEY (`article_id`) REFERENCES `articles` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- -----------------------------------------------------------
-- Table: media_folders
-- -----------------------------------------------------------
CREATE TABLE IF NOT EXISTS `media_folders` (
  `id` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
  `name` VARCHAR(255) NOT NULL,
  `slug` VARCHAR(255) NOT NULL,
  `parent_id` BIGINT UNSIGNED NULL,
  `created_at` TIMESTAMP NULL,
  `updated_at` TIMESTAMP NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `media_folders_slug_unique` (`slug`),
  INDEX `media_folders_parent_id_index` (`parent_id`),
  CONSTRAINT `media_folders_parent_id_foreign` FOREIGN KEY (`parent_id`) REFERENCES `media_folders` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- -----------------------------------------------------------
-- Table: media
-- -----------------------------------------------------------
CREATE TABLE IF NOT EXISTS `media` (
  `id` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
  `user_id` BIGINT UNSIGNED NULL,
  `file_name` VARCHAR(255) NOT NULL,
  `original_name` VARCHAR(255) NOT NULL,
  `file_path` VARCHAR(255) NOT NULL,
  `file_url` VARCHAR(255) NULL,
  `mime_type` VARCHAR(255) NOT NULL,
  `extension` VARCHAR(10) NOT NULL,
  `size` BIGINT NOT NULL,
  `width` INT NULL,
  `height` INT NULL,
  `alt_text` VARCHAR(255) NULL,
  `title` VARCHAR(255) NULL,
  `description` TEXT NULL,
  `folder_id` BIGINT UNSIGNED NULL,
  `disk` VARCHAR(255) NOT NULL DEFAULT 'public',
  `created_at` TIMESTAMP NULL,
  `updated_at` TIMESTAMP NULL,
  PRIMARY KEY (`id`),
  INDEX `media_user_id_index` (`user_id`),
  INDEX `media_mime_type_index` (`mime_type`),
  INDEX `media_folder_id_index` (`folder_id`),
  CONSTRAINT `media_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  CONSTRAINT `media_folder_id_foreign` FOREIGN KEY (`folder_id`) REFERENCES `media_folders` (`id`) ON DELETE SET NULL ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- -----------------------------------------------------------
-- Table: settings
-- -----------------------------------------------------------
CREATE TABLE IF NOT EXISTS `settings` (
  `id` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
  `key` VARCHAR(255) NOT NULL,
  `value` TEXT NULL,
  `group` VARCHAR(255) NOT NULL DEFAULT 'general',
  `created_at` TIMESTAMP NULL,
  `updated_at` TIMESTAMP NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `settings_key_unique` (`key`),
  INDEX `settings_key_index` (`key`),
  INDEX `settings_group_index` (`group`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- -----------------------------------------------------------
-- Table: notifications
-- -----------------------------------------------------------
CREATE TABLE IF NOT EXISTS `notifications` (
  `id` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
  `user_id` BIGINT UNSIGNED NOT NULL,
  `title` VARCHAR(255) NOT NULL,
  `message` TEXT NOT NULL,
  `type` VARCHAR(255) NOT NULL DEFAULT 'info',
  `is_read` TINYINT(1) NOT NULL DEFAULT 0,
  `created_at` TIMESTAMP NULL,
  `updated_at` TIMESTAMP NULL,
  PRIMARY KEY (`id`),
  INDEX `notifications_user_id_index` (`user_id`),
  INDEX `notifications_is_read_index` (`is_read`),
  CONSTRAINT `notifications_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- -----------------------------------------------------------
-- Table: personal_access_tokens
-- -----------------------------------------------------------
CREATE TABLE IF NOT EXISTS `personal_access_tokens` (
  `id` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
  `tokenable_type` VARCHAR(255) NOT NULL,
  `tokenable_id` BIGINT UNSIGNED NOT NULL,
  `name` TEXT NOT NULL,
  `token` VARCHAR(64) NOT NULL,
  `abilities` TEXT NULL,
  `last_used_at` TIMESTAMP NULL,
  `expires_at` TIMESTAMP NULL,
  `created_at` TIMESTAMP NULL,
  `updated_at` TIMESTAMP NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `personal_access_tokens_token_unique` (`token`),
  INDEX `personal_access_tokens_tokenable_type_tokenable_id_index` (`tokenable_type`, `tokenable_id`),
  INDEX `personal_access_tokens_expires_at_index` (`expires_at`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- -----------------------------------------------------------
-- Table: roles
-- -----------------------------------------------------------
CREATE TABLE IF NOT EXISTS `roles` (
  `id` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
  `name` VARCHAR(255) NOT NULL,
  `slug` VARCHAR(255) NOT NULL,
  `description` TEXT NULL,
  `created_at` TIMESTAMP NULL,
  `updated_at` TIMESTAMP NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `roles_slug_unique` (`slug`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- -----------------------------------------------------------
-- Table: permissions
-- -----------------------------------------------------------
CREATE TABLE IF NOT EXISTS `permissions` (
  `id` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
  `name` VARCHAR(255) NOT NULL,
  `slug` VARCHAR(255) NOT NULL,
  `description` TEXT NULL,
  `created_at` TIMESTAMP NULL,
  `updated_at` TIMESTAMP NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `permissions_slug_unique` (`slug`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- -----------------------------------------------------------
-- Table: role_permission
-- -----------------------------------------------------------
CREATE TABLE IF NOT EXISTS `role_permission` (
  `id` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
  `role_id` BIGINT UNSIGNED NOT NULL,
  `permission_id` BIGINT UNSIGNED NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `role_permission_role_id_permission_id_unique` (`role_id`, `permission_id`),
  INDEX `role_permission_role_id_index` (`role_id`),
  INDEX `role_permission_permission_id_index` (`permission_id`),
  CONSTRAINT `role_permission_role_id_foreign` FOREIGN KEY (`role_id`) REFERENCES `roles` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `role_permission_permission_id_foreign` FOREIGN KEY (`permission_id`) REFERENCES `permissions` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- -----------------------------------------------------------
-- Table: user_role
-- -----------------------------------------------------------
CREATE TABLE IF NOT EXISTS `user_role` (
  `id` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
  `user_id` BIGINT UNSIGNED NOT NULL,
  `role_id` BIGINT UNSIGNED NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `user_role_user_id_role_id_unique` (`user_id`, `role_id`),
  INDEX `user_role_user_id_index` (`user_id`),
  INDEX `user_role_role_id_index` (`role_id`),
  CONSTRAINT `user_role_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `user_role_role_id_foreign` FOREIGN KEY (`role_id`) REFERENCES `roles` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- -----------------------------------------------------------
-- Table: failed_logins
-- -----------------------------------------------------------
CREATE TABLE IF NOT EXISTS `failed_logins` (
  `id` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
  `email` VARCHAR(255) NOT NULL,
  `ip_address` VARCHAR(45) NULL,
  `user_agent` TEXT NULL,
  `attempted_at` TIMESTAMP NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- -----------------------------------------------------------
-- Table: seo_settings
-- -----------------------------------------------------------
CREATE TABLE IF NOT EXISTS `seo_settings` (
  `id` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
  `site_title` VARCHAR(255) NOT NULL DEFAULT 'طور نفسك',
  `site_description` TEXT NULL,
  `keywords` TEXT NULL,
  `author_name` VARCHAR(255) NOT NULL DEFAULT 'طور نفسك',
  `default_language` VARCHAR(255) NOT NULL DEFAULT 'ar',
  `default_country` VARCHAR(255) NOT NULL DEFAULT 'SA',
  `timezone` VARCHAR(255) NOT NULL DEFAULT 'Asia/Riyadh',
  `logo` VARCHAR(255) NULL,
  `favicon` VARCHAR(255) NULL,
  `indexing_enabled` TINYINT(1) NOT NULL DEFAULT 1,
  `sitemap_enabled` TINYINT(1) NOT NULL DEFAULT 1,
  `robots_enabled` TINYINT(1) NOT NULL DEFAULT 1,
  `schema_enabled` TINYINT(1) NOT NULL DEFAULT 1,
  `og_enabled` TINYINT(1) NOT NULL DEFAULT 1,
  `twitter_cards_enabled` TINYINT(1) NOT NULL DEFAULT 1,
  `custom_robots` TEXT NULL,
  `created_at` TIMESTAMP NULL,
  `updated_at` TIMESTAMP NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- -----------------------------------------------------------
-- Table: redirects
-- -----------------------------------------------------------
CREATE TABLE IF NOT EXISTS `redirects` (
  `id` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
  `old_url` VARCHAR(255) NOT NULL,
  `new_url` VARCHAR(255) NOT NULL,
  `type` VARCHAR(255) NOT NULL DEFAULT '301',
  `hits` INT NOT NULL DEFAULT 0,
  `is_active` TINYINT(1) NOT NULL DEFAULT 1,
  `created_at` TIMESTAMP NULL,
  `updated_at` TIMESTAMP NULL,
  PRIMARY KEY (`id`),
  INDEX `redirects_old_url_index` (`old_url`),
  INDEX `redirects_is_active_index` (`is_active`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- -----------------------------------------------------------
-- Table: seo_metadata
-- -----------------------------------------------------------
CREATE TABLE IF NOT EXISTS `seo_metadata` (
  `id` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
  `model_type` VARCHAR(255) NOT NULL,
  `model_id` BIGINT UNSIGNED NOT NULL,
  `meta_title` VARCHAR(255) NULL,
  `meta_description` TEXT NULL,
  `keywords` TEXT NULL,
  `canonical_url` VARCHAR(255) NULL,
  `schema_data` JSON NULL,
  `og_title` VARCHAR(255) NULL,
  `og_description` TEXT NULL,
  `og_image` VARCHAR(255) NULL,
  `twitter_title` VARCHAR(255) NULL,
  `twitter_description` TEXT NULL,
  `twitter_image` VARCHAR(255) NULL,
  `robots_index` TINYINT(1) NOT NULL DEFAULT 1,
  `robots_follow` TINYINT(1) NOT NULL DEFAULT 1,
  `created_at` TIMESTAMP NULL,
  `updated_at` TIMESTAMP NULL,
  PRIMARY KEY (`id`),
  INDEX `seo_metadata_model_type_model_id_index` (`model_type`, `model_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- -----------------------------------------------------------
-- Table: security_logs
-- -----------------------------------------------------------
CREATE TABLE IF NOT EXISTS `security_logs` (
  `id` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
  `user_id` BIGINT UNSIGNED NULL,
  `event` VARCHAR(255) NOT NULL,
  `ip_address` VARCHAR(45) NULL,
  `user_agent` TEXT NULL,
  `description` TEXT NULL,
  `metadata` JSON NULL,
  `created_at` TIMESTAMP NULL,
  `updated_at` TIMESTAMP NULL,
  PRIMARY KEY (`id`),
  INDEX `security_logs_event_index` (`event`),
  INDEX `security_logs_ip_address_index` (`ip_address`),
  INDEX `security_logs_user_id_index` (`user_id`),
  INDEX `security_logs_created_at_index` (`created_at`),
  CONSTRAINT `security_logs_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE SET NULL ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- -----------------------------------------------------------
-- Table: blocked_ips
-- -----------------------------------------------------------
CREATE TABLE IF NOT EXISTS `blocked_ips` (
  `id` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
  `ip_address` VARCHAR(45) NOT NULL,
  `reason` TEXT NULL,
  `blocked_by` BIGINT UNSIGNED NULL,
  `expires_at` TIMESTAMP NULL,
  `attempts` INT NOT NULL DEFAULT 0,
  `is_active` TINYINT(1) NOT NULL DEFAULT 1,
  `created_at` TIMESTAMP NULL,
  `updated_at` TIMESTAMP NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `blocked_ips_ip_address_unique` (`ip_address`),
  INDEX `blocked_ips_ip_address_index` (`ip_address`),
  INDEX `blocked_ips_expires_at_index` (`expires_at`),
  INDEX `blocked_ips_is_active_index` (`is_active`),
  CONSTRAINT `blocked_ips_blocked_by_foreign` FOREIGN KEY (`blocked_by`) REFERENCES `users` (`id`) ON DELETE SET NULL ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- -----------------------------------------------------------
-- Table: visitors
-- -----------------------------------------------------------
CREATE TABLE IF NOT EXISTS `visitors` (
  `id` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
  `visitor_id` VARCHAR(255) NOT NULL,
  `session_id` VARCHAR(255) NULL,
  `ip_address` VARCHAR(45) NULL,
  `country` VARCHAR(255) NULL,
  `city` VARCHAR(255) NULL,
  `device` VARCHAR(255) NULL,
  `browser` VARCHAR(255) NULL,
  `os` VARCHAR(255) NULL,
  `screen_resolution` VARCHAR(255) NULL,
  `language` VARCHAR(255) NULL,
  `referrer` VARCHAR(255) NULL,
  `is_active` TINYINT(1) NOT NULL DEFAULT 1,
  `last_active_at` TIMESTAMP NULL,
  `created_at` TIMESTAMP NULL,
  `updated_at` TIMESTAMP NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `visitors_visitor_id_unique` (`visitor_id`),
  INDEX `visitors_visitor_id_index` (`visitor_id`),
  INDEX `visitors_session_id_index` (`session_id`),
  INDEX `visitors_ip_address_index` (`ip_address`),
  INDEX `visitors_is_active_index` (`is_active`),
  INDEX `visitors_created_at_index` (`created_at`),
  INDEX `visitors_last_active_at_index` (`last_active_at`),
  INDEX `visitors_is_active_last_active_at_index` (`is_active`, `last_active_at`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- -----------------------------------------------------------
-- Table: page_views
-- -----------------------------------------------------------
CREATE TABLE IF NOT EXISTS `page_views` (
  `id` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
  `visitor_id` BIGINT UNSIGNED NULL,
  `url` VARCHAR(255) NOT NULL,
  `page_title` VARCHAR(255) NULL,
  `duration` INT NOT NULL DEFAULT 0,
  `referrer` VARCHAR(255) NULL,
  `created_at` TIMESTAMP NULL,
  `updated_at` TIMESTAMP NULL,
  PRIMARY KEY (`id`),
  INDEX `page_views_visitor_id_index` (`visitor_id`),
  INDEX `page_views_url_index` (`url`),
  INDEX `page_views_created_at_index` (`created_at`),
  CONSTRAINT `page_views_visitor_id_foreign` FOREIGN KEY (`visitor_id`) REFERENCES `visitors` (`id`) ON DELETE SET NULL ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- -----------------------------------------------------------
-- Table: article_views
-- -----------------------------------------------------------
CREATE TABLE IF NOT EXISTS `article_views` (
  `id` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
  `article_id` BIGINT UNSIGNED NOT NULL,
  `visitor_id` BIGINT UNSIGNED NULL,
  `duration` INT NOT NULL DEFAULT 0,
  `source` VARCHAR(255) NULL,
  `created_at` TIMESTAMP NULL,
  `updated_at` TIMESTAMP NULL,
  PRIMARY KEY (`id`),
  INDEX `article_views_article_id_index` (`article_id`),
  INDEX `article_views_visitor_id_index` (`visitor_id`),
  INDEX `article_views_created_at_index` (`created_at`),
  INDEX `article_views_article_id_created_at_index` (`article_id`, `created_at`),
  CONSTRAINT `article_views_article_id_foreign` FOREIGN KEY (`article_id`) REFERENCES `articles` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `article_views_visitor_id_foreign` FOREIGN KEY (`visitor_id`) REFERENCES `visitors` (`id`) ON DELETE SET NULL ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- -----------------------------------------------------------
-- Table: search_logs
-- -----------------------------------------------------------
CREATE TABLE IF NOT EXISTS `search_logs` (
  `id` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
  `keyword` VARCHAR(255) NOT NULL,
  `results_count` INT NOT NULL DEFAULT 0,
  `visitor_id` BIGINT UNSIGNED NULL,
  `created_at` TIMESTAMP NULL,
  `updated_at` TIMESTAMP NULL,
  PRIMARY KEY (`id`),
  INDEX `search_logs_keyword_index` (`keyword`),
  INDEX `search_logs_visitor_id_index` (`visitor_id`),
  INDEX `search_logs_created_at_index` (`created_at`),
  CONSTRAINT `search_logs_visitor_id_foreign` FOREIGN KEY (`visitor_id`) REFERENCES `visitors` (`id`) ON DELETE SET NULL ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- -----------------------------------------------------------
-- Table: user_activity_logs
-- -----------------------------------------------------------
CREATE TABLE IF NOT EXISTS `user_activity_logs` (
  `id` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
  `user_id` BIGINT UNSIGNED NULL,
  `action` VARCHAR(255) NOT NULL,
  `description` TEXT NULL,
  `ip_address` VARCHAR(45) NULL,
  `metadata` JSON NULL,
  `created_at` TIMESTAMP NULL,
  `updated_at` TIMESTAMP NULL,
  PRIMARY KEY (`id`),
  INDEX `user_activity_logs_user_id_index` (`user_id`),
  INDEX `user_activity_logs_action_index` (`action`),
  INDEX `user_activity_logs_created_at_index` (`created_at`),
  CONSTRAINT `user_activity_logs_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE SET NULL ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- -----------------------------------------------------------
-- Table: messages
-- -----------------------------------------------------------
CREATE TABLE IF NOT EXISTS `messages` (
  `id` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
  `name` VARCHAR(255) NOT NULL,
  `email` VARCHAR(255) NOT NULL,
  `subject` VARCHAR(255) NOT NULL,
  `message` TEXT NOT NULL,
  `status` ENUM('unread','read','replied') NOT NULL DEFAULT 'unread',
  `is_archived` TINYINT(1) NOT NULL DEFAULT 0,
  `reply` TEXT NULL,
  `replied_at` TIMESTAMP NULL,
  `created_at` TIMESTAMP NULL,
  `updated_at` TIMESTAMP NULL,
  PRIMARY KEY (`id`),
  INDEX `messages_status_index` (`status`),
  INDEX `messages_is_archived_index` (`is_archived`),
  INDEX `messages_created_at_index` (`created_at`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;


-- ============================================================
-- SEED DATA
-- ============================================================

-- -----------------------------------------------------------
-- 1. Roles (5 rows)
-- -----------------------------------------------------------
INSERT INTO `roles` (`id`, `name`, `slug`, `description`, `created_at`, `updated_at`) VALUES
(1, 'مدير النظام', 'super-admin', 'صلاحيات كاملة لكل النظام', '2026-07-17 02:36:09', '2026-07-17 02:36:09'),
(2, 'مدير', 'admin', 'إدارة المحتوى والمستخدمين', '2026-07-17 02:36:09', '2026-07-17 02:36:09'),
(3, 'محرر', 'editor', 'تحرير ونشر المقالات وإدارة التعليقات', '2026-07-17 02:36:09', '2026-07-17 02:36:09'),
(4, 'كاتب', 'author', 'كتابة المقالات', '2026-07-17 02:36:09', '2026-07-17 02:36:09'),
(5, 'زائر', 'visitor', 'عرض المحتوى والتعليق', '2026-07-17 02:36:09', '2026-07-17 02:36:09');

-- -----------------------------------------------------------
-- 2. Permissions (33 rows)
-- -----------------------------------------------------------
INSERT INTO `permissions` (`id`, `name`, `slug`, `description`, `created_at`, `updated_at`) VALUES
(1, 'إدارة المقالات', 'articles.manage', NULL, '2026-07-17 02:36:09', '2026-07-17 02:36:09'),
(2, 'إنشاء مقالات', 'articles.create', NULL, '2026-07-17 02:36:09', '2026-07-17 02:36:09'),
(3, 'تعديل المقالات', 'articles.edit', NULL, '2026-07-17 02:36:09', '2026-07-17 02:36:09'),
(4, 'حذف المقالات', 'articles.delete', NULL, '2026-07-17 02:36:09', '2026-07-17 02:36:09'),
(5, 'نشر المقالات', 'articles.publish', NULL, '2026-07-17 02:36:09', '2026-07-17 02:36:09'),
(6, 'عرض المقالات', 'articles.view', NULL, '2026-07-17 02:36:09', '2026-07-17 02:36:09'),
(7, 'إدارة التصنيفات', 'categories.manage', NULL, '2026-07-17 02:36:09', '2026-07-17 02:36:09'),
(8, 'إدارة التعليقات', 'comments.manage', NULL, '2026-07-17 02:36:09', '2026-07-17 02:36:09'),
(9, 'إدارة المستخدمين', 'users.manage', NULL, '2026-07-17 02:36:09', '2026-07-17 02:36:09'),
(10, 'إنشاء مستخدمين', 'users.create', NULL, '2026-07-17 02:36:09', '2026-07-17 02:36:09'),
(11, 'تعديل المستخدمين', 'users.edit', NULL, '2026-07-17 02:36:09', '2026-07-17 02:36:09'),
(12, 'حذف المستخدمين', 'users.delete', NULL, '2026-07-17 02:36:09', '2026-07-17 02:36:09'),
(13, 'إدارة الوسائط', 'media.manage', NULL, '2026-07-17 02:36:09', '2026-07-17 02:36:09'),
(14, 'إدارة الإعدادات', 'settings.manage', NULL, '2026-07-17 02:36:09', '2026-07-17 02:36:09'),
(15, 'عرض التحليلات', 'analytics.view', NULL, '2026-07-17 02:36:09', '2026-07-17 02:36:09'),
(16, 'إدارة المشتركين', 'subscribers.manage', NULL, '2026-07-17 02:36:09', '2026-07-17 02:36:09'),
(17, 'إدارة الرسائل', 'messages.manage', NULL, '2026-07-17 02:36:09', '2026-07-17 02:36:09'),
(18, 'إدارة الأدوار', 'roles.manage', NULL, '2026-07-17 02:36:09', '2026-07-17 02:36:09'),
(19, 'عرض SEO', 'seo.view', NULL, '2026-07-17 02:36:09', '2026-07-17 02:36:09'),
(20, 'إدارة SEO', 'seo.manage', NULL, '2026-07-17 02:36:09', '2026-07-17 02:36:09'),
(21, 'إعدادات SEO', 'seo.settings', NULL, '2026-07-17 02:36:09', '2026-07-17 02:36:09'),
(22, 'إدارة التوجيهات', 'seo.redirects', NULL, '2026-07-17 02:36:09', '2026-07-17 02:36:09'),
(23, 'عرض السجلات الأمنية', 'security.view', NULL, '2026-07-17 02:36:09', '2026-07-17 02:36:09'),
(24, 'إدارة الأمان', 'security.manage', NULL, '2026-07-17 02:36:09', '2026-07-17 02:36:09'),
(25, 'عرض النشرة', 'newsletter.view', NULL, '2026-07-17 02:36:09', '2026-07-17 02:36:09'),
(26, 'إدارة النشرة', 'newsletter.manage', NULL, '2026-07-17 02:36:09', '2026-07-17 02:36:09'),
(27, 'إرسال النشرة', 'newsletter.send', NULL, '2026-07-17 02:36:09', '2026-07-17 02:36:09'),
(28, 'حذف النشرة', 'newsletter.delete', NULL, '2026-07-17 02:36:09', '2026-07-17 02:36:09'),
(29, 'إعدادات البريد', 'email.settings', NULL, '2026-07-17 02:36:09', '2026-07-17 02:36:09'),
(30, 'تصدير التقارير', 'analytics.export', NULL, '2026-07-17 02:36:09', '2026-07-17 02:36:09'),
(31, 'عرض الأداء', 'performance.view', NULL, '2026-07-17 02:36:09', '2026-07-17 02:36:09'),
(32, 'إدارة الأداء', 'performance.manage', NULL, '2026-07-17 02:36:09', '2026-07-17 02:36:09'),
(33, 'إدارة التخزين المؤقت', 'cache.manage', NULL, '2026-07-17 02:36:09', '2026-07-17 02:36:09');

-- -----------------------------------------------------------
-- 3. Role_permission (70 rows)
-- -----------------------------------------------------------
INSERT INTO `role_permission` (`role_id`, `permission_id`) VALUES
(1,1),(1,2),(1,3),(1,4),(1,5),(1,6),(1,7),(1,8),(1,9),(1,10),(1,11),(1,12),(1,13),(1,14),(1,15),(1,16),(1,17),(1,18),(1,19),(1,20),(1,21),(1,22),(1,23),(1,24),(1,25),(1,26),(1,27),(1,28),(1,29),(1,30),(1,31),(1,32),(1,33),
(2,1),(2,2),(2,3),(2,4),(2,5),(2,6),(2,7),(2,8),(2,9),(2,10),(2,11),(2,12),(2,13),(2,14),(2,15),(2,16),(2,17),(2,18),(2,19),(2,20),(2,21),(2,22),(2,23),(2,24),(2,25),(2,26),(2,27),(2,28),(2,29),(2,30),(2,31),(2,32),(2,33),
(3,2),(3,3),(3,5),(3,6),(3,8),(3,13),
(4,2),(4,3),(4,6),
(5,6);

-- -----------------------------------------------------------
-- 4. Users (4 rows)
-- -----------------------------------------------------------
INSERT INTO `users` (`id`, `name`, `username`, `role`, `avatar`, `bio`, `is_active`, `phone`, `status`, `two_factor_enabled`, `two_factor_secret`, `last_login_at`, `email`, `email_verified_at`, `password`, `remember_token`, `created_at`, `updated_at`) VALUES
(1, 'Kamel', 'kamel', 'super-admin', 'https://api.dicebear.com/7.x/adventurer/svg?seed=kamel', NULL, 1, NULL, 'active', 0, NULL, '2026-07-18 23:53:40', 'Kamel@Num1.com', '2026-07-17 02:36:10', '$2y$12$N2W2DUW3kTZr7A9y5fCIteuH02QIDRdV1gUYgehTEMkyeC2JA8kUe', NULL, '2026-07-17 02:36:10', '2026-07-18 23:53:40'),
(2, 'زياد عادي', 'visitor', 'visitor', 'https://api.dicebear.com/7.x/adventurer/svg?seed=visitor', NULL, 1, NULL, 'active', 0, NULL, NULL, 'visitor@alrab7on.com', '2026-07-17 02:36:10', '$2y$12$a5OUx3vAv3KYfuaWHjk91et0fP3AtvhcBHetolnR58hyLDLbGT7gS', NULL, '2026-07-17 02:36:10', '2026-07-17 02:36:10'),
(3, 'Mohammed Alkamel', 'mohammed-alkamel', 'author', NULL, NULL, 1, NULL, 'active', 0, NULL, '2026-07-17 03:56:21', 'mk@gmail.com', '2026-07-17 03:54:20', '$2y$12$1Qoe17CAqYHi7xcUMLR\/H.bu\/f.XZ10W9mU7k3MP3ja\/uwRaPtvJi', NULL, '2026-07-17 02:57:54', '2026-07-17 03:56:21'),
(4, 'kamel', 'kamel', 'editor', NULL, NULL, 1, NULL, 'active', 0, NULL, '2026-07-17 04:30:17', 'kamel@gmail.com', '2026-07-17 04:01:56', '$2y$12$dIVB3vXgvuQPVTEzBAH69.OFFfK9hJM\/m.6VbPJZzo8z0KzVZZwde', NULL, '2026-07-17 03:57:49', '2026-07-17 04:30:17');

-- -----------------------------------------------------------
-- 5. User_role (4 rows)
-- -----------------------------------------------------------
INSERT INTO `user_role` (`user_id`, `role_id`) VALUES
(1, 1),
(2, 5),
(3, 4),
(4, 3);

-- -----------------------------------------------------------
-- 6. Categories (8 rows)
-- -----------------------------------------------------------
INSERT INTO `categories` (`id`, `name`, `slug`, `description`, `image`, `meta_title`, `meta_description`, `meta_keywords`, `count`, `created_at`, `updated_at`) VALUES
(1, 'تسويق رقمي', 'marketing', 'مقالات عن التسويق الرقمي', NULL, NULL, NULL, NULL, 174, '2026-07-17 02:36:10', '2026-07-17 02:36:10'),
(2, 'تجارة إلكترونية', 'ecommerce', 'بدء وإدارة المتاجر الإلكترونية', NULL, NULL, NULL, NULL, 58, '2026-07-17 02:36:10', '2026-07-17 04:34:42'),
(3, 'ربح من الانترنت', 'make-money-online', 'طرق ربح المال من الإنترنت', NULL, NULL, NULL, NULL, 100, '2026-07-17 02:36:10', '2026-07-17 02:36:10'),
(4, 'تطوير الذات', 'personal-development', 'نصائح لتطوير الذات', NULL, NULL, NULL, NULL, 150, '2026-07-17 02:36:10', '2026-07-17 02:36:10'),
(5, 'مال وأعمال', 'business-finance', 'مقالات عن المال والأعمال', NULL, NULL, NULL, NULL, 172, '2026-07-17 02:36:10', '2026-07-17 02:36:10'),
(6, 'Mohammed Alkamel', 'mk', NULL, NULL, NULL, NULL, NULL, 1, '2026-07-17 04:35:38', '2026-07-17 04:36:56'),
(7, 'mk', 'mk.com', NULL, NULL, NULL, NULL, NULL, 0, '2026-07-18 21:18:26', '2026-07-18 21:18:26'),
(8, 'mk1', 'mk1.com', NULL, NULL, NULL, NULL, NULL, 1, '2026-07-18 23:31:28', '2026-07-18 23:33:37');

-- -----------------------------------------------------------
-- 7. Articles (13 rows)
-- -----------------------------------------------------------
INSERT INTO `articles` (`id`, `category_id`, `title`, `slug`, `excerpt`, `content`, `image`, `author_name`, `author_avatar`, `author_bio`, `publish_date`, `reading_time`, `status`, `is_featured`, `allow_comments`, `show_author`, `is_sticky`, `meta_title`, `meta_description`, `meta_keywords`, `focus_keyword`, `seo_score`, `tags`, `created_at`, `updated_at`) VALUES
(1, 1, 'دليل شامل للتسويق الرقمي في 2026', 'comprehensive-digital-marketing-guide-2026', 'اكتشف أحدث استراتيجيات التسويق الرقمي التي ستساعدك على الوصول لجمهورك المستهدف وزيادة مبيعاتك.', 'التسويق الرقمي أصبح ضرورة أي عملية في عالم الأعمال الحديث. في هذا الدليل الشامل، نستعرض أحدث الاستراتيجيات والأدوات التي تساعدك على بناء حضور رقمي قوي وتحقيق نتائج ملموسة. نبدأ بفهم جمهورك المستهدف وتحديد الأهداف التسويقية الواضحة، ثم ننتقل إلى اختيار القنوات الرقمية المناسبة مثل وسائل التواصل الاجتماعي والبحث المدفوع والتسويق عبر البريد الإلكتروني. كما نتناول قياس النتائج وتحسين الحملات باستمرار لتحقيق أقصى عائد على الاستثمار.', 'https://images.unsplash.com/photo-1460925895917-afdab827c52f?w=800', 'زياد أيمن', 'https://api.dicebear.com/7.x/adventurer/svg?seed=ziad', 'خبير في التسويق الرقمي مع خبرة تزيد عن 5 سنوات في بناء الحملات التسويقية الناجحة', '2026-07-17', '8 دقائق', 'published', 1, 1, 1, 0, 'دليل التسويق الرقمي الشامل 2026', 'تعلم أحدث استراتيجيات التسويق الرقمي لتحقيق النجاح وزيادة المبيعات في 2026', 'تسويق رقمي, تسويق إلكتروني, استراتيجيات تسويق', 'التسويق الرقمي', 85, '["تسويق", "رقمي", "استراتيجيات", "2026"]', '2026-07-17 02:36:09', '2026-07-17 02:36:09'),
(2, 1, 'أفضل 10 أدوات للتسويق الرقمي يجب أن تعرفها', 'top-10-digital-marketing-tools', 'تعرف على أهم الأدوات التي يحتاجها كل مسوّق رقمي لتحسين أداء حملاته التسويقية.', 'في عصر التسويق الرقمي، أصبح استخدام الأدوات المناسبة أمراً ضرورياً لتحقيق النتائج المرجوة. نقدم لكم في هذا المقال قائمة بأفضل 10 أدوات للتسويق الرقمي تشمل أدوات تحليل البيانات مثل Google Analytics وأدوات إدارة حملات الإعلانات مثل Google Ads وأدوات أتمتة التسويق مثل HubSpot. كما نستعرض أدوات إدارة وسائل التواصل الاجتماعي و أدوات تحسين محركات البحث التي ستساعدك على تحسين ظهور موقعك.', 'https://images.unsplash.com/photo-1551288049-bebda4e38f71?w=800', 'نور حسين', 'https://api.dicebear.com/7.x/adventurer/svg?seed=nour', 'محللة تسويق رقمي متخصصة في أدوات التحليل والأتمتة', '2026-07-17', '6 دقائق', 'published', 1, 1, 1, 0, 'أفضل أدوات التسويق الرقمي 2026', 'اكتشف أفضل الأدوات المجيدة والمدفوعة للتسويق الرقمي', 'أدوات تسويق, تسويق رقمي, برامج تسويق', 'أدوات التسويق الرقمي', 78, '["أدوات", "تسويق", "برامج", "إنتاجية"]', '2026-07-17 02:36:09', '2026-07-17 02:36:09'),
(3, 2, 'كيف تبدأ متجرك الإلكتروني من الصفر', 'start-your-ecommerce-store-from-scratch', 'خطوة بخطوة: من اختيار المنصة إلى إطلاق متجرك الأول وبدء البيع عبر الإنترنت.', 'إطلاق متجر إلكتروني ناجح يتطلب تخطيطاً دقيقاً واتباع خطوات مدروسة. نبدأ باختيار المنصة المناسبة مثل Shopify أو WooCommerce أو Magento بناءً على احتياجاتك وميزانيتك. ثم ننتقل إلى تصميم المتجر بشكل احترافي يجذب الزوار ويحولهم إلى عملاء. كما نتناول إدارة المخزون والشحن والدفع الإلكتروني وخدمة العملاء. في النهاية، نستعرض استراتيجيات التسويق لل متجر الجديد لجذب الزوار الأوائل وتحقيق أول مبيعات.', 'https://images.unsplash.com/photo-1556742049-0cfed4f6a45d?w=800', 'زياد أيمن', 'https://api.dicebear.com/7.x/adventurer/svg?seed=ziad', 'خبير في التسويق الرقمي مع خبرة تزيد عن 5 سنوات في بناء الحملات التسويقية الناجحة', '2026-07-17', '10 دقائق', 'published', 1, 1, 1, 0, 'دليل إنشاء متجر إلكتروني من الصفر', 'تعلم كيفية إنشاء متجر إلكتروني ناجح من الصفر خطوة بخطوة', 'متجر إلكتروني, ecommerce, بيع أونلاين', 'إنشاء متجر إلكتروني', 90, '["متجر", "إلكتروني", "بيع", "أونلاين"]', '2026-07-17 02:36:09', '2026-07-17 02:36:09'),
(4, 4, 'تحسين محركات البحث SEO للمبتدئين', 'seo-beginners-guide', 'شرح مبسط لأساسيات تحسين محركات البحث وكيف تظهر في الصفحة الأولى من Google.', 'تحسين محركات البحث (SEO) هو فن وعلم لتحسين ظهور موقعك في نتائج البحث الطبيعية. في هذا المقال للمبتدئين، نشرح كيفية عمل محركات البحث وما الذي تبحث عنه Google عند ترتيب المواقع. نستعرض العوامل الأساسية مثل اختيار الكلمات المفتاحية وإنشاء محتوى عالي الجودة وتحسين بنية الموقع وسرعة التحميل. كما نتحدث عن بناء الروابط الخلفية وأهمية الأجهزة المحمولة في ترتيب نتائج البحث.', 'https://images.unsplash.com/photo-1562577309-4932fdd64cd1?w=800', 'نور حسين', 'https://api.dicebear.com/7.x/adventurer/svg?seed=nour', 'محللة تسويق رقمي متخصصة في أدوات التحليل والأتمتة', '2026-07-17', '7 دقائق', 'published', 1, 1, 1, 0, 'SEO للمبتدئين - دليل تحسين محركات البحث', 'تعلم أساسيات SEO وكيفية تحسين ظهور موقعك في نتائج البحث', 'SEO, تحسين محركات البحث, Google, كلمات مفتاحية', 'تحسين محركات البحث', 88, '["SEO", "تحسين", "بحث", "Google"]', '2026-07-17 02:36:09', '2026-07-17 02:36:09'),
(5, 5, 'استراتيجيات التواصل الاجتماعي الفعّالة', 'effective-social-media-strategies', 'كيف تبني حضوراً قوياً على وسائل التواصل الاجتماعي وتفاعل مع جمهورك.', 'وسائل التواصل الاجتماعي أصبحت من أقوى أدوات التسويق في العصر الحديث. في هذا المقال، نستعرض استراتيجيات فعّالة لبناء حضور قوي على منصات مثل فيسبوك وتويتر وانستغرام وتيك توك. نتحدث عن كيفية إنشاء محتوى جذاب يتفاعل معه الجمهور، واستخدام الإعلانات المدفوعة بشكل فعّال، وبناء مجتمع حقيقي حول علامتك التجارية. كما نتناول قياس الأداء وتحسين الاستراتيجية بناءً على البيانات.', 'https://images.unsplash.com/photo-1611162617474-5b21e879e113?w=800', 'زياد أيمن', 'https://api.dicebear.com/7.x/adventurer/svg?seed=ziad', 'خبير في التسويق الرقمي مع خبرة تزيد عن 5 سنوات في بناء الحملات التسويقية الناجحة', '2026-07-17', '9 دقائق', 'published', 1, 1, 1, 0, 'استراتيجيات التواصل الاجتماعي الفعّالة', 'تعلم أفضل استراتيجيات التواصل الاجتماعي لتنمية أعمالك', 'تواصل اجتماعي, فيسبوك, تويتر, انستغرام', 'التواصل الاجتماعي', 82, '["تواصل اجتماعي", "استراتيجيات", "محتوى", "تفاعل"]', '2026-07-17 02:36:09', '2026-07-17 02:36:09'),
(6, 6, 'نصائح لرواد الأعمال الجدد', 'tips-for-new-entrepreneurs', 'أهم 7 نصائح يجب أن يعرفها كل رائد أعمال قبل البدء في مشروعه.', 'ريادة الأعمال مسيرة مليئة بالتحديات والفرص. في هذا المقال، نقدم 7 نصائح ذهبية لرواد الأعمال الجدد تشمل: اختيار الفكرة المناسبة ودراسة السوق المنافس ووضع خطة عمل واضحة وإدارة الموارد المالية بشكل ذكي وبناء فريق عمل قوي والتعلم من الأخطاء والصبر والاستمرارية. كل هذه العناصر أساسية لنجاح أي مشروع جديد.', 'https://images.unsplash.com/photo-1519389950473-47ba0277781c?w=800', 'نور حسين', 'https://api.dicebear.com/7.x/adventurer/svg?seed=nour', 'محللة تسويق رقمي متخصصة في أدوات التحليل والأتمتة', '2026-07-17', '5 دقائق', 'published', 0, 1, 1, 0, 'نصائح لرواد الأعمال الجدد', 'أهم النصائح التي يحتاجها كل رائد أعمال قبل البدء', 'ريادة أعمال, نصائح, مشاريع, أعمال', 'رواد الأعمال', 75, '["ريادة", "أعمال", "نصائح", "مشاريع"]', '2026-07-17 02:36:09', '2026-07-17 02:36:09'),
(7, 7, 'كيفية إنشاء محتوى رقمي يجذب الزوار', 'creating-engaging-digital-content', 'تعلم فن كتابة المحتوى الرقمي الذي يجذب الزوار ويحولهم إلى عملاء دائمين.', 'المحتوى الرقمي الجيد هو أساس النجاح في التسويق عبر الإنترنت. في هذا المقال، نتعلم كيفية إنشاء محتوى يجذب الزوار ويحولهم إلى عملاء. نستعرض فن كتابة العناوين الجذابة، وإنشاء محتوى قيم ومفيد، واستخدام الوسائط المتعددة مثل الصور والفيديوهات، وتحسين المحتوى لمحركات البحث. كما نتحدث عن التخطيط للمحتوى وجدولة النشر والتفاعل مع القراء.', 'https://images.unsplash.com/photo-1432821596592-e2c18b78144f?w=800', 'زياد أيمن', 'https://api.dicebear.com/7.x/adventurer/svg?seed=ziad', 'خبير في التسويق الرقمي مع خبرة تزيد عن 5 سنوات في بناء الحملات التسويقية الناجحة', '2026-07-17', '6 دقائق', 'published', 0, 1, 1, 0, 'إنشاء محتوى رقمي جذاب', 'تعلم كيف تنشئ محتوى يجذب الزوار ويحقق النتائج', 'محتوى رقمي, كتابة, تسويق محتوى', 'المحتوى الرقمي', 70, '["محتوى", "رقمي", "كتابة", "جذب"]', '2026-07-17 02:36:09', '2026-07-17 02:36:09'),
(8, 3, 'استراتيجيات نمو الأعمال في 2026', 'business-growth-strategies-2026', 'أحدث الاستراتيجيات التي تساعدك على تحقيق نمو مستدام لأعمالك.', 'تحقيق النمو المستدام في الأعمال يتطلب استراتيجيات مدروسة ومبتكرة. في هذا المقال، نستعرض أحدث استراتيجيات نمو الأعمال في 2026 تشمل التوسع في أسواق جديدة وتنويع المنتجات والخدمات وتحسين تجربة العملاء والاستثمار في التكنولوجيا. كما نتحدث عن أهمية البيانات في اتخاذ القرارات وبناء شراكات استراتيجية وتطوير رأس المال البشري.', 'https://images.unsplash.com/photo-1507003211169-0a1dd7228f2d?w=800', 'نور حسين', 'https://api.dicebear.com/7.x/adventurer/svg?seed=nour', 'محللة تسويق رقمي متخصصة في أدوات التحليل والأتمتة', '2026-07-17', '8 دقائق', 'published', 0, 1, 1, 0, 'استراتيجيات نمو الأعمال 2026', 'أحدث الاستراتيجيات لتحقيق النمو المستدام', 'نمو أعمال, استراتيجة, تطوير', 'نمو الأعمال', 72, '["نمو", "أعمال", "استراتيجية", "2026"]', '2026-07-17 02:36:09', '2026-07-17 02:36:09'),
(9, 8, 'مدخل إلى التداول في الأسواق المالية', 'introduction-to-financial-markets-trading', 'شرح مبسط لأساسيات التداول في أسهم العملات والسلع للمبتدئين.', 'التداول في الأسواق المالية يمكن أن يكون مربحاً إذا تم فهمه بشكل صحيح. في هذا المقال للمبتدئين، نشرح أساسيات التداول في الأسواق المالية تشمل فهم أنواع الأسواق مثل سوق الأسهم وسوق العملات والسلع، وتعلم قراءة الرسوم البيانية، وإدارة المخاطر، ووضع خطط تداول واضحة. كما نتحدث عن أهمية التعلم المستمر والصبر في رحلة التحليق المالي.', 'https://images.unsplash.com/photo-1611974789855-9c2a0a7236a3?w=800', 'زياد أيمن', 'https://api.dicebear.com/7.x/adventurer/svg?seed=ziad', 'خبير في التسويق الرقمي مع خبرة تزيد عن 5 سنوات في بناء الحملات التسويقية الناجحة', '2026-07-17', '7 دقائق', 'published', 0, 1, 1, 0, 'مدخل إلى التداول المالي', 'تعلم أساسيات التداول في الأسواق المالية للمبتدئين', 'تداول, أسواق مالية, أسهم, عملات', 'التداول المالي', 68, '["تداول", "مالية", "أسهم", "استثمار"]', '2026-07-17 02:36:09', '2026-07-17 02:36:09'),
(10, 1, 'التسويق عبر البريد الإلكتروني - دليل شامل', 'email-marketing-complete-guide', 'تعلم كيفية بناء قائمة بريدية وإنشاء حملات تسويقية فعّالة عبر البريد الإلكتروني.', 'التسويق عبر البريد الإلكتروني لا يزال من أكثر قنوات التسويق فعالية وعائداً على الاستثمار. في هذا الدليل الشامل، نتعلم كيفية بناء قائمة بريدية كبيرة ومؤهلة، وإنشاء حملات بريدية جذابة، وتحليل النتائج وتحسين الأداء. كما نستعرض أفضل الممارسات لتحسين معدلات الفتح والنقر، وأدوات الأتمتة المتاحة، والامتثال لقوانين حماية البيانات.', 'https://images.unsplash.com/photo-1596526131083-e8c633c948d2?w=800', 'نور حسين', 'https://api.dicebear.com/7.x/adventurer/svg?seed=nour', 'محللة تسويق رقمي متخصصة في أدوات التحليل والأتمتة', '2026-07-18', '9 دقائق', 'published', 1, 1, 1, 0, 'التسويق عبر البريد الإلكتروني', 'دليل شامل للتسويق عبر البريد الإلكتروني', 'بريد إلكتروني, تسويق بريد, حملات بريدية', 'التسويق البريدي', 80, '["بريد", "إلكتروني", "تسويق", "حملات"]', '2026-07-18 21:18:26', '2026-07-18 21:18:26'),
(11, 2, 'تحسين معدلات التحويل في المتاجر الإلكترونية', 'ecommerce-conversion-optimization', 'استراتيجيات عملية لزيادة معدلات التحويل وتحقيق مبيعات أعلى في متجرك الإلكتروني.', 'تحسين معدلات التحويل (CRO) هو أحد أهم العوامل التي تحدد نجاح المتجر الإلكتروني. في هذا المقال نستعرض استراتيجيات عملية مثل تحسين صفحات المنتجات وتبسيط عملية الشراء وإضفاء الثقة عبر التقييمات والمراجعات واستخدام عروض التخفيض ذكية. كما نتحدث عن أهمية اختبار A/B وتحليل سلوك المستخدم لفهم احتياجاتهم بشكل أفضل.', 'https://images.unsplash.com/photo-1556742049-0cfed4f6a45d?w=800', 'زياد أيمن', 'https://api.dicebear.com/7.x/adventurer/svg?seed=ziad', 'خبير في التسويق الرقمي مع خبرة تزيد عن 5 سنوات في بناء الحملات التسويقية الناجحة', '2026-07-18', '6 دقائق', 'published', 0, 1, 1, 0, 'تحسين التحويل في المتاجر الإلكترونية', 'استراتيجيات لزيادة المبيعات في المتجر الإلكتروني', 'تحويل, متجر إلكتروني, مبيعات', 'تحسين التحويل', 65, '["تحويل", "مبيعات", "متجر", "تحسين"]', '2026-07-18 23:31:28', '2026-07-18 23:31:28'),
(12, 3, 'بناء العلامة التجارية الشخصية', 'personal-branding-guide', 'كيف تبني علامة تجارية شخصية قوية تميزك عن المنافسين في مجالك.', 'بناء العلامة التجارية الشخصية أصبح أمراً ضرورياً للمحترفين ورواد الأعمال في عالم الأعمال الحديث. في هذا المقال نlearn كيفية تحديد هويتك المهنية وتحديد رسالتك وبناء حضور رقمي قوي عبر المدونات ووسائل التواصل الاجتماعي. كما نتحدث عن أهمية التوقيع الرقمي وبناء سجل حافل من الإنجازات.', 'https://images.unsplash.com/photo-1507003211169-0a1dd7228f2d?w=800', 'نور حسين', 'https://api.dicebear.com/7.x/adventurer/svg?seed=nour', 'محللة تسويق رقمي متخصصة في أدوات التحليل والأتمتة', '2026-07-18', '7 دقائق', 'published', 0, 1, 1, 0, 'بناء العلامة التجارية الشخصية', 'دليل بناء علامة تجارية شخصية قوية', 'علامة تجارية, شخصية, هوية', 'العلامة التجارية', 60, '["علامة", "تجارية", "شخصية", "هوية"]', '2026-07-18 23:31:28', '2026-07-18 23:31:28'),
(13, 4, 'الكلمات المفتاحية: كيف تختارها بشكل صحيح', 'keyword-research-guide', 'شرح عملي لعملية بحث الكلمات المفتاحية واختيار الأنسب لتحسين SEO لموقعك.', 'الكلمات المفتاحية هي حجر الأساس في أي استراتيجية SEO ناجحة. في هذا المقال نشرح عملية البحث عن الكلمات المفتاحية بشكل عملي تشمل تحديد الكلمات ذات الصلة بمجالك وتحليل حجم البحث والمنافسة واستخدام الأدوات المجانية والمدفوعة. كما نتحدث عن كيفية تنظيم الكلمات المفتاحية في مجموعات واستخدامها بشكل طبيعي في المحتوى.', 'https://images.unsplash.com/photo-1562577309-4932fdd64cd1?w=800', 'زياد أيمن', 'https://api.dicebear.com/7.x/adventurer/svg?seed=ziad', 'خبير في التسويق الرقمي مع خبرة تزيد عن 5 سنوات في بناء الحملات التسويقية الناجحة', '2026-07-18', '8 دقائق', 'published', 0, 1, 1, 0, 'دليل البحث عن الكلمات المفتاحية', 'كيفية اختيار الكلمات المفتاحية المناسبة لتحسين SEO', 'كلمات مفتاحية, بحث, SEO', 'الكلمات المفتاحية', 73, '["كلمات", "مفتاحية", "بحث", "SEO"]', '2026-07-18 23:33:37', '2026-07-18 23:33:37');

-- -----------------------------------------------------------
-- 8. Comments (6 rows)
-- -----------------------------------------------------------
INSERT INTO `comments` (`id`, `article_id`, `user`, `text`, `date`, `status`, `created_at`, `updated_at`) VALUES
(1, 1, 'أحمد علي', 'مقال رائع جداً ومفيد. شكراً على هذا المحتوى المميز.', 'منذ يومين', 'approved', '2026-07-17 02:36:10', '2026-07-17 02:36:10'),
(2, 1, 'سارة محمد', 'معلومات قيّمة جداً. أتمنى لو تزيدون المزيد من الأمثلة العملية.', 'منذ 3 أيام', 'approved', '2026-07-17 02:36:10', '2026-07-17 02:36:10'),
(3, 2, 'خالد العلي', 'مقال عملي جداً. بدأت باستخدام بعض هذه الأدوات ولاحظت فرقاً كبيراً.', 'منذ 5 أيام', 'approved', '2026-07-17 02:36:10', '2026-07-17 02:36:10'),
(4, 4, 'فاطمة الزهراء', 'من أفضل المقالات عن SEO التي قرأتها باللغة العربية. شرح واضح ومفيد جداً.', 'منذ أسبوع', 'approved', '2026-07-17 02:36:10', '2026-07-17 02:36:10'),
(5, 4, 'يوسف إبراهيم', 'هل يمكنكم كتابة مقال متقدم عن SEO التقني يتضمن تحسين الكود وبنية الموقع؟', 'منذ 4 أيام', 'pending', '2026-07-17 02:36:10', '2026-07-17 02:36:10'),
(6, 5, 'مريم خالد', 'معلومات مفيدة جداً. أتمنى لو تزيدون من الأمثلة العملية لتطبيق الاستراتيجيات.', 'منذ يوم', 'approved', '2026-07-17 02:36:10', '2026-07-17 02:36:10');

-- -----------------------------------------------------------
-- 9. Messages (3 rows)
-- -----------------------------------------------------------
INSERT INTO `messages` (`id`, `name`, `email`, `subject`, `message`, `status`, `is_archived`, `reply`, `replied_at`, `created_at`, `updated_at`) VALUES
(1, 'أحمد علي', 'ahmed@example.com', 'استفسار عن الدورات', 'مرحباً، هل لديكم دورات متقدمة في التسويق الرقمي؟ أبحث عن دورة شاملة تغطي جميع جوانب التسويق الرقمي.', 'unread', 0, NULL, NULL, '2026-07-17 02:36:10', '2026-07-17 02:36:10'),
(2, 'سارة محمد', 'sara@example.com', 'شراكة', 'أريد التعاون معكم في إنشاء محتوى تعليمي مشترك. لدي خبرة في مجال التسويق وأريد مشاركتها مع جمهوركم.', 'replied', 0, 'شكراً لاهتمامك. سنراجع طلبك ونتواصل معك قريباً.', '2026-07-16 14:36:10', '2026-07-17 02:36:10', '2026-07-17 02:36:10'),
(3, 'خالد العلي', 'khaled@example.com', 'اقتراح موضوع', 'اقترح كتابة مقال عن التسويق بالعمولة وكيف يبدأ المبتدئون في هذا المجال.', 'unread', 0, NULL, NULL, '2026-07-17 02:36:10', '2026-07-17 02:36:10');

-- -----------------------------------------------------------
-- 10. Settings (6 rows)
-- -----------------------------------------------------------
INSERT INTO `settings` (`id`, `key`, `value`, `group`, `created_at`, `updated_at`) VALUES
(1, 'site_name', 'طور نفسك', 'general', '2026-07-17 02:36:10', '2026-07-17 02:36:10'),
(2, 'site_description', 'منصة تعليمية عربية شاملة تقدم محتوى مميزاً في مجالات التسويق الرقمي والتجارة الإلكترونية وتطوير الأعمال', 'general', '2026-07-17 02:36:10', '2026-07-17 02:36:10'),
(3, 'site_url', 'https://alrab7on.com', 'general', '2026-07-17 02:36:10', '2026-07-17 02:36:10'),
(4, 'contact_email', 'info@alrab7on.com', 'general', '2026-07-17 02:36:10', '2026-07-17 02:36:10'),
(5, 'facebook', 'https://facebook.com/alrab7on', 'social', '2026-07-17 02:36:10', '2026-07-17 02:36:10'),
(6, 'twitter', 'https://twitter.com/alrab7on', 'social', '2026-07-17 02:36:10', '2026-07-17 02:36:10');

-- -----------------------------------------------------------
-- 11. Seo_settings (1 row)
-- -----------------------------------------------------------
INSERT INTO `seo_settings` (`id`, `site_title`, `site_description`, `keywords`, `author_name`, `default_language`, `default_country`, `timezone`, `logo`, `favicon`, `indexing_enabled`, `sitemap_enabled`, `robots_enabled`, `schema_enabled`, `og_enabled`, `twitter_cards_enabled`, `custom_robots`, `created_at`, `updated_at`) VALUES
(1, 'طور نفسك - منصة تعليمية شاملة', 'طور نفسك هي منصة تعليمية شاملة تقدم محتوى مميزاً في مجالات التسويق الرقمي والتجارة الإلكترونية وتطوير الأعمال', 'تسويق رقمي, تجارة إلكترونية, تعليم, تطوير أعمال, رائد أعمال, تسويق عبر الإنترنت', 'فريق طور نفسك', 'ar', 'SA', 'Asia/Riyadh', NULL, NULL, 1, 1, 1, 1, 1, 1, NULL, '2026-07-17 02:36:10', '2026-07-17 02:36:10');

-- -----------------------------------------------------------
-- 12. Redirects (2 rows)
-- -----------------------------------------------------------
INSERT INTO `redirects` (`id`, `old_url`, `new_url`, `type`, `hits`, `is_active`, `created_at`, `updated_at`) VALUES
(1, '/blog/old-article', '/article/old-article', '301', 0, 1, '2026-07-17 02:36:10', '2026-07-17 02:36:10'),
(2, '/page/about', '/about', '301', 12, 1, '2026-07-17 02:36:10', '2026-07-17 02:36:10');

-- -----------------------------------------------------------
-- 13. Media_folders (6 rows)
-- -----------------------------------------------------------
INSERT INTO `media_folders` (`id`, `name`, `slug`, `parent_id`, `created_at`, `updated_at`) VALUES
(1, 'مقالات', 'articles', NULL, '2026-07-17 02:36:10', '2026-07-17 02:36:10'),
(2, 'صورة الكاتب', 'author-avatars', 1, '2026-07-17 02:36:10', '2026-07-17 02:36:10'),
(3, 'صور المقالات', 'article-images', 1, '2026-07-17 02:36:10', '2026-07-17 02:36:10'),
(4, 'بانرات', 'banners', NULL, '2026-07-17 02:36:10', '2026-07-17 02:36:10'),
(5, 'شعارات', 'logos', NULL, '2026-07-17 02:36:10', '2026-07-17 02:36:10'),
(6, 'وسائل التواصل', 'social-media', NULL, '2026-07-17 02:36:10', '2026-07-17 02:36:10');

-- -----------------------------------------------------------
-- 14. Media (7 rows)
-- -----------------------------------------------------------
INSERT INTO `media` (`id`, `user_id`, `file_name`, `original_name`, `file_path`, `file_url`, `mime_type`, `extension`, `size`, `width`, `height`, `alt_text`, `title`, `description`, `folder_id`, `disk`, `created_at`, `updated_at`) VALUES
(1, 1, 'marketing-banner.webp', 'marketing-banner.webp', 'media/images/marketing-banner.webp', NULL, 'image/webp', 'webp', 245000, 1200, 600, 'بانر التسويق الرقمي', 'بانر التسويق', NULL, 4, 'public', '2026-07-17 02:36:10', '2026-07-17 02:36:10'),
(2, 1, 'ecommerce-banner.webp', 'ecommerce-banner.webp', 'media/images/ecommerce-banner.webp', NULL, 'image/webp', 'webp', 320000, 1200, 600, 'بانر التجارة الإلكترونية', 'بانر التجارة', NULL, 4, 'public', '2026-07-17 02:36:10', '2026-07-17 02:36:10'),
(3, 1, 'ziad-avatar.jpg', 'ziad-avatar.jpg', 'media/images/ziad-avatar.jpg', NULL, 'image/jpeg', 'jpg', 45000, 200, 200, 'صورة زياد أيمن', 'صورة زياد', NULL, 1, 'public', '2026-07-17 02:36:10', '2026-07-17 02:36:10'),
(4, 1, 'nour-avatar.jpg', 'nour-avatar.jpg', 'media/images/nour-avatar.jpg', NULL, 'image/jpeg', 'jpg', 52000, 200, 200, 'صورة نور حسين', 'صورة نور', NULL, 1, 'public', '2026-07-17 02:36:10', '2026-07-17 02:36:10'),
(5, 1, 'alrab7on-logo.svg', 'alrab7on-logo.svg', 'media/images/alrab7on-logo.svg', NULL, 'image/svg+xml', 'svg', 12000, 400, 100, 'شعار طور نفسك', 'شعار طور نفسك', NULL, 5, 'public', '2026-07-17 02:36:10', '2026-07-17 02:36:10'),
(6, 1, 'seo-article.webp', 'seo-article.webp', 'media/images/seo-article.webp', NULL, 'image/webp', 'webp', 180000, 800, 500, 'صورة مقال SEO', 'صورة SEO', NULL, 1, 'public', '2026-07-17 02:36:10', '2026-07-17 02:36:10'),
(7, 1, 'guide-report.pdf', 'guide-report.pdf', 'media/documents/guide-report.pdf', NULL, 'application/pdf', 'pdf', 520000, NULL, NULL, 'تقرير الدليل الشامل', 'تقرير الدليل', NULL, NULL, 'public', '2026-07-17 02:36:10', '2026-07-17 02:36:10');

-- -----------------------------------------------------------
-- 15. Notifications (10 rows)
-- -----------------------------------------------------------
INSERT INTO `notifications` (`id`, `user_id`, `title`, `message`, `type`, `is_read`, `created_at`, `updated_at`) VALUES
(1, 1, 'تعليق جديد', 'أحمد علي علّق على مقال: الدليل الشامل للتسويق الرقمي', 'info', 0, '2026-07-17 02:36:10', '2026-07-17 02:36:10'),
(2, 1, 'رسالة جديدة', 'رسالة جديدة من خالد العلي بعنوان: اقتراح موضوع', 'info', 0, '2026-07-17 02:36:10', '2026-07-17 02:36:10'),
(3, 1, 'مستخدم جديد', 'Mohammed Alkamel سجل في الموقع', 'user_registered', 0, '2026-07-17 02:57:54', '2026-07-17 02:57:54'),
(4, 1, 'مستخدم جديد', 'kamel سجل في الموقع', 'user_registered', 0, '2026-07-17 03:57:49', '2026-07-17 03:57:49'),
(5, 1, 'مقال جديد', 'تم نشر مقال: mk', 'article', 0, '2026-07-17 04:34:42', '2026-07-17 04:34:42'),
(6, 1, 'تصنيف جديد', 'تم إنشاء تصنيف: Mohammed Alkamel', 'category', 0, '2026-07-17 04:35:38', '2026-07-17 04:35:38'),
(7, 1, 'مقال جديد', 'تم نشر مقال: mak', 'article', 1, '2026-07-17 04:36:56', '2026-07-17 05:47:56'),
(8, 1, 'تصنيف جديد', 'تم إنشاء تصنيف: mk', 'category', 0, '2026-07-18 21:18:26', '2026-07-18 21:18:26'),
(9, 1, 'تصنيف جديد', 'تم إنشاء تصنيف: mk1', 'category', 0, '2026-07-18 23:31:28', '2026-07-18 23:31:28'),
(10, 1, 'مقال جديد', 'تم نشر مقال: mk1', 'article', 0, '2026-07-18 23:33:37', '2026-07-18 23:33:37');

-- -----------------------------------------------------------
-- Reset AUTO_INCREMENT counters
-- -----------------------------------------------------------
ALTER TABLE `users` AUTO_INCREMENT = 5;
ALTER TABLE `categories` AUTO_INCREMENT = 9;
ALTER TABLE `articles` AUTO_INCREMENT = 14;
ALTER TABLE `comments` AUTO_INCREMENT = 7;
ALTER TABLE `messages` AUTO_INCREMENT = 4;
ALTER TABLE `settings` AUTO_INCREMENT = 7;
ALTER TABLE `seo_settings` AUTO_INCREMENT = 2;
ALTER TABLE `redirects` AUTO_INCREMENT = 3;
ALTER TABLE `media_folders` AUTO_INCREMENT = 7;
ALTER TABLE `media` AUTO_INCREMENT = 8;
ALTER TABLE `notifications` AUTO_INCREMENT = 11;
ALTER TABLE `roles` AUTO_INCREMENT = 6;
ALTER TABLE `permissions` AUTO_INCREMENT = 34;
ALTER TABLE `role_permission` AUTO_INCREMENT = 71;
ALTER TABLE `user_role` AUTO_INCREMENT = 5;

-- ============================================================
SET FOREIGN_KEY_CHECKS = 1;
-- ============================================================
-- End of dump for database: if0_42442745_twrnafsk2027
-- ============================================================
