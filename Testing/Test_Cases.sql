-- =========================================================================
-- FILE: Test_Cases.sql
-- PROJECT: SmartShop Database Integrity Testing
-- STUDENT: Shir Ajay (24s01bca0164)
-- COLLEGE: Sigma University
-- PROGRAM: BCA Semester-4 (Academic Year 2025-26)
-- =========================================================================

USE SmartShop;

-- ----------------------------------------------------
-- TEST CASE 1: Primary Key / UNIQUE Constraint Test
-- ----------------------------------------------------
-- Attempt to insert a user with an email that already exists
-- Expected: Error (Duplicate entry 'ajay.shir1@example.com' for key 'email')
INSERT INTO Users (first_name, last_name, email, phone, address, city, state, zip_code)
VALUES ('Duplicate', 'User', 'ajay.shir1@example.com', '9999999999', '12, New Road', 'Vadodara', 'Gujarat', '390001');

-- ----------------------------------------------------
-- TEST CASE 2: NOT NULL Constraint Test
-- ----------------------------------------------------
-- Attempt to insert a user without a first name (NULL value)
-- Expected: Error (Column 'first_name' cannot be null)
INSERT INTO Users (first_name, last_name, email, phone, address, city, state, zip_code)
VALUES (NULL, 'Test', 'test.null@example.com', '9898989898', '12, New Road', 'Vadodara', 'Gujarat', '390001');

-- ----------------------------------------------------
-- TEST CASE 3: CHECK Constraint Test (Product Price)
-- ----------------------------------------------------
-- Attempt to insert a product with a negative price (-150.00)
-- Expected: Error (Check constraint 'chk_product_price' is violated)
INSERT INTO Products (product_name, category_id, supplier_id, price, stock_quantity, description)
VALUES ('Negative Price Product', 1, 1, -150.00, 50, 'Invalid price test product');

-- ----------------------------------------------------
-- TEST CASE 4: CHECK Constraint Test (Order Quantity)
-- ----------------------------------------------------
-- Attempt to insert order details with quantity = 0
-- Expected: Error (Check constraint 'chk_detail_quantity' is violated)
INSERT INTO Order_Details (order_id, product_id, quantity, unit_price)
VALUES (1, 5, 0, 912.43);

-- ----------------------------------------------------
-- TEST CASE 5: Foreign Key Referential Integrity Test
-- ----------------------------------------------------
-- Attempt to insert an order referencing a user_id that does not exist (e.g., user_id = 999)
-- Expected: Error (Cannot add or update a child row: a foreign key constraint fails)
INSERT INTO Orders (user_id, order_date, status, shipping_address)
VALUES (999, NOW(), 'Pending', '999, Fake Address Road, Surat');

-- ----------------------------------------------------
-- TEST CASE 6: Database Trigger stock reduction validation
-- ----------------------------------------------------
-- Check current stock of Product ID 1 (e.g. Smartphone)
SELECT stock_quantity FROM Products WHERE product_id = 1;

-- Insert a new Order Details row for Product ID 1
INSERT INTO Order_Details (order_id, product_id, quantity, unit_price)
VALUES (15, 1, 2, 21394.27);

-- Recheck stock of Product ID 1. It should be reduced by 2 units.
SELECT stock_quantity FROM Products WHERE product_id = 1;
