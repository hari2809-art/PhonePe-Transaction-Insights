-- Create Database
CREATE DATABASE IF NOT EXISTS phonepe;
USE phonepe;

-- ===============================
-- 1. Aggregated Transaction Table
-- ===============================
CREATE TABLE IF NOT EXISTS aggregated_transaction (
    id INT AUTO_INCREMENT PRIMARY KEY,
    state VARCHAR(100),
    year INT,
    type VARCHAR(50),
    count BIGINT,
    amount DOUBLE
);

-- ===============================
-- 2. User Data Table
-- ===============================
CREATE TABLE IF NOT EXISTS user_data (
    id INT AUTO_INCREMENT PRIMARY KEY,
    state VARCHAR(100),
    year INT,
    brand VARCHAR(50),
    registeredUsers BIGINT,
    appOpens FLOAT
);

-- ===============================
-- 3. Insurance Data Table
-- ===============================
CREATE TABLE IF NOT EXISTS insurance_data (
    id INT AUTO_INCREMENT PRIMARY KEY,
    state VARCHAR(100),
    year INT,
    count BIGINT,
    amount DOUBLE
);