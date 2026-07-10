-- =========================================================================
-- PROJECT TITLE: SmartShop  E-Commerce Database Management System
-- STUDENT NAME: Shir Ajay
-- ENROLLMENT NUMBER: 24s01bca0164
-- PROGRAM: Bachelor of Computer Application (BCA) - Semester 4
-- COLLEGE: Sigma University
-- SUBJECT: Advanced Database Management System (4BCA03)
-- ACADEMIC YEAR: 2025-26
-- =========================================================================

-- 1. CREATE DATABASE
CREATE DATABASE IF NOT EXISTS SmartShop;

-- 2. USE DATABASE
USE SmartShop;

-- 3. DROP TABLES IF THEY EXIST (To ensure clean setup in order of dependencies)
SET FOREIGN_KEY_CHECKS = 0;
DROP TABLE IF EXISTS Payments;
DROP TABLE IF EXISTS Order_Details;
DROP TABLE IF EXISTS Orders;
DROP TABLE IF EXISTS Products;
DROP TABLE IF EXISTS Suppliers;
DROP TABLE IF EXISTS Categories;
DROP TABLE IF EXISTS Users;
SET FOREIGN_KEY_CHECKS = 1;

-- =========================================================================
-- CREATE TABLES WITH CONSTRAINTS
-- =========================================================================
