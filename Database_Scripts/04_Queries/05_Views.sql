USE SmartShop;

-- =========================================================================

-- View 1.1: Customer_Order_Summary
-- Returns: Customer Name, total number of orders placed, and total amount spent.
CREATE OR REPLACE VIEW Customer_Order_Summary AS
SELECT 
    CONCAT(u.first_name, ' ', u.last_name) AS Customer_Name,
    u.email AS Email,
    COUNT(DISTINCT o.order_id) AS Total_Orders,
    COALESCE(SUM(p.amount), 0) AS Total_Spent
FROM Users u
LEFT JOIN Orders o ON u.user_id = o.user_id
LEFT JOIN Payments p ON o.order_id = p.order_id AND p.status = 'Completed'
GROUP BY u.user_id, u.first_name, u.last_name, u.email;

-- View 1.2: Top_Products (Top 5 products by revenue generated)
CREATE OR REPLACE VIEW Top_Products AS
SELECT 
    p.product_id,
    p.product_name,
    SUM(od.quantity) AS Total_Quantity_Sold,
    SUM(od.quantity * od.unit_price) AS Total_Revenue
FROM Products p
INNER JOIN Order_Details od ON p.product_id = od.product_id
INNER JOIN Orders o ON od.order_id = o.order_id
INNER JOIN Payments pay ON o.order_id = pay.order_id
WHERE pay.status = 'Completed'
GROUP BY p.product_id, p.product_name
ORDER BY Total_Revenue DESC
LIMIT 5;

-- View 1.3: Monthly_Sales
-- Returns: Month name, year, and total revenue collected.
CREATE OR REPLACE VIEW Monthly_Sales AS
SELECT 
    YEAR(pay.payment_date) AS Sales_Year,
    MONTHNAME(pay.payment_date) AS Sales_Month,
    SUM(pay.amount) AS Monthly_Revenue
FROM Payments pay
WHERE pay.status = 'Completed'
GROUP BY YEAR(pay.payment_date), MONTH(pay.payment_date), MONTHNAME(pay.payment_date)
ORDER BY Sales_Year DESC, MONTH(pay.payment_date) DESC;

-- Verification Queries for Views:
-- SELECT * FROM Customer_Order_Summary LIMIT 5;
-- SELECT * FROM Top_Products;
-- SELECT * FROM Monthly_Sales;


-- =========================================================================
-- 2. STORED PROCEDURES & TRIGGERS & TRANSACTIONS
-- =========================================================================
