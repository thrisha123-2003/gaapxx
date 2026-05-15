-- ============================================================
--  gapx Database Schema
--  Run this file once to set up the database:
--    mysql -u root -p < schema.sql
-- ============================================================

CREATE DATABASE IF NOT EXISTS gapx_db CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE gapx_db;

-- Users table
CREATE TABLE IF NOT EXISTS users (
    id              INT AUTO_INCREMENT PRIMARY KEY,
    first_name      VARCHAR(100) NOT NULL,
    last_name       VARCHAR(100) NOT NULL,
    email           VARCHAR(255) NOT NULL UNIQUE,
    phone           VARCHAR(20),
    aspiring_role   VARCHAR(150),
    target_company  VARCHAR(150),
    password_hash   VARCHAR(64),
    is_active       TINYINT(1) DEFAULT 1,
    created_at      TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Analyses table
CREATE TABLE IF NOT EXISTS analyses (
    id              INT AUTO_INCREMENT PRIMARY KEY,
    user_id         INT NOT NULL,
    role            VARCHAR(150) NOT NULL,
    skills_input    TEXT,
    readiness_score TINYINT UNSIGNED,
    created_at      TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (user_id) REFERENCES users(id) ON DELETE CASCADE
);

-- Admins table
CREATE TABLE IF NOT EXISTS admins (
    id            INT AUTO_INCREMENT PRIMARY KEY,
    name          VARCHAR(150) NOT NULL,
    email         VARCHAR(255) NOT NULL UNIQUE,
    password_hash VARCHAR(64) NOT NULL,
    created_at    TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Default admin account (set password via environment or manually)
-- INSERT IGNORE INTO admins (name, email, password_hash)
-- VALUES ('Super Admin', 'admin@gapx.ai', SHA2('your_secure_password', 256));

-- Demo user (optional - remove in production)
-- INSERT IGNORE INTO users (first_name, last_name, email, password_hash, aspiring_role, target_company)
-- VALUES ('Demo', 'User', 'demo@gapx.ai', SHA2('secure_demo_password', 256), 'Software Engineer', 'Google');
