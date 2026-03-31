CREATE TABLE IF NOT EXISTS `users` (
  `id` BIGINT NOT NULL AUTO_INCREMENT COMMENT 'Primary key',
  `username` VARCHAR(64) NOT NULL COMMENT 'Login username',
  `password_hash` VARCHAR(255) NOT NULL COMMENT 'BCrypt password hash',
  `nickname` VARCHAR(64) DEFAULT NULL COMMENT 'Display name',
  `email` VARCHAR(128) DEFAULT NULL COMMENT 'Email address',
  `phone` VARCHAR(32) DEFAULT NULL COMMENT 'Phone number',
  `role` VARCHAR(32) NOT NULL DEFAULT 'user' COMMENT 'Role: admin/user',
  `status` TINYINT NOT NULL DEFAULT 1 COMMENT '1=active,0=disabled',
  `created_at` DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `uk_users_username` (`username`),
  KEY `idx_users_role` (`role`),
  KEY `idx_users_status` (`status`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='User table';

INSERT INTO `users` (
  `username`,
  `password_hash`,
  `nickname`,
  `email`,
  `phone`,
  `role`,
  `status`
) VALUES (
  'admin',
  '$2a$10$7Q5BZfAxd6c6kwwM6QvYwOnuQKx7f0GmH9sQfLhGmW5okYz0Dc8jS',
  'System Admin',
  'admin@example.com',
  '13800000000',
  'admin',
  1
);
