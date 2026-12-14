-- Smart Pill Dispenser: kumpletong schema (rebuilt mula sa code)
-- I-import sa database na "pillbox" (phpMyAdmin > Import, o mysql CLI).

CREATE TABLE IF NOT EXISTS users (
  id INT AUTO_INCREMENT PRIMARY KEY,
  name VARCHAR(60) NOT NULL,
  email VARCHAR(120) NOT NULL UNIQUE,
  password_hash VARCHAR(255) NOT NULL,
  role ENUM('owner','family') NOT NULL DEFAULT 'family',
  patient_id INT NOT NULL DEFAULT 0,
  device_key VARCHAR(40) NULL UNIQUE,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  INDEX (patient_id)
) CHARACTER SET utf8mb4;

CREATE TABLE IF NOT EXISTS settings (
  patient_id INT NOT NULL,
  k VARCHAR(40) NOT NULL,
  v VARCHAR(255) NOT NULL,
  PRIMARY KEY (patient_id, k),
  INDEX (k, v)
) CHARACTER SET utf8mb4;

CREATE TABLE IF NOT EXISTS schedule (
  patient_id INT NOT NULL,
  dose_name VARCHAR(20) NOT NULL,
  minutes INT NOT NULL,
  PRIMARY KEY (patient_id, dose_name)
) CHARACTER SET utf8mb4;

CREATE TABLE IF NOT EXISTS dose_log (
  id INT AUTO_INCREMENT PRIMARY KEY,
  patient_id INT NOT NULL,
  dose_name VARCHAR(20) NOT NULL,
  status VARCHAR(20) NOT NULL,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  INDEX (patient_id, created_at)
) CHARACTER SET utf8mb4;

CREATE TABLE IF NOT EXISTS device_cmd (
  id INT AUTO_INCREMENT PRIMARY KEY,
  patient_id INT NOT NULL,
  type VARCHAR(10) NOT NULL,
  value INT NOT NULL DEFAULT 0,
  done TINYINT NOT NULL DEFAULT 0,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  INDEX (patient_id, done)
) CHARACTER SET utf8mb4;
