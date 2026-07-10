USE SmartShop;

-- =========================================================================

-- 2.1 AGGREGATE FUNCTIONS (COUNT, SUM, AVG, MIN, MAX)
-- Example 2.1.1: Count total customers and categories
SELECT 
    (SELECT COUNT(*) FROM Users) AS Total_Customers, 
    (SELECT COUNT(*) FROM Categories) AS Total_Categories;

-- Example 2.1.2: Get minimum, maximum, and average price of products
SELECT MIN(price) AS Cheapest_Product, MAX(price) AS Most_Expensive, AVG(price) AS Average_Price
FROM Products;

-- Example 2.1.3: Get total revenue collected from completed payments
SELECT SUM(amount) AS Total_Revenue_Collected
FROM Payments
WHERE status = 'Completed';

-- 2.2 STRING FUNCTIONS (UPPER, LOWER, LENGTH, SUBSTRING, CONCAT)
-- Example 2.2.1: Concatenate first and last name, convert email to uppercase
SELECT CONCAT(first_name, ' ', last_name) AS Full_Name, UPPER(email) AS Capital_Email
FROM Users;

-- Example 2.2.2: Extract phone prefix and check the character length of addresses
SELECT first_name, SUBSTRING(phone, 1, 5) AS Phone_Area_Code, LENGTH(address) AS Address_Length
FROM Users;

-- Example 2.2.3: Lowercase supplier city names and prefix the names
SELECT LOWER(city) AS Lower_City, CONCAT('Supplier: ', supplier_name) AS Supplier_Label
FROM Suppliers;

-- 2.3 DATE FUNCTIONS (NOW, CURDATE, YEAR, MONTH, DAY)
-- Example 2.3.1: Get current date and timestamp
SELECT NOW() AS Current_Timestamp, CURDATE() AS Current_Date;

-- Example 2.3.2: Extract year, month, and day from orders
SELECT order_id, order_date, YEAR(order_date) AS Order_Year, MONTH(order_date) AS Order_Month, DAY(order_date) AS Order_Day
FROM Orders
LIMIT 5;

-- Example 2.3.3: Find orders placed in the last 90 days
SELECT order_id, order_date, status
FROM Orders
WHERE order_date >= DATE_SUB('2026-07-10', INTERVAL 90 DAY);

-- 2.4 NUMERIC FUNCTIONS (ROUND, ABS, MOD)
-- Example 2.4.1: Round product prices to nearest integer and decimal
SELECT product_name, price, ROUND(price) AS Rounded_Price, ROUND(price, 1) AS Rounded_1_Decimal
FROM Products
LIMIT 5;

-- Example 2.4.2: Demonstrate MOD (Modulo) to find odd-numbered orders
SELECT order_id, user_id, order_date
FROM Orders
WHERE MOD(order_id, 2) <> 0
LIMIT 5;

-- Example 2.4.3: Demonstrate ABS (Absolute value)
SELECT ABS(-125.45) AS Absolute_Value, ABS(price - 1000) AS Price_Difference_From_1000
FROM Products
LIMIT 5;


-- =========================================================================
