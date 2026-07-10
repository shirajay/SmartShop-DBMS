USE SmartShop;

-- =========================================================================

-- Report 3.1: Top 5 selling products (by total quantity ordered)
SELECT 
    p.product_name, 
    c.category_name, 
    SUM(od.quantity) AS Total_Quantity_Ordered
FROM Order_Details od
INNER JOIN Products p ON od.product_id = p.product_id
INNER JOIN Categories c ON p.category_id = c.category_id
GROUP BY p.product_id, p.product_name, c.category_name
ORDER BY Total_Quantity_Ordered DESC
LIMIT 5;

-- Report 3.2: Monthly revenue (for last 6 months)
SELECT 
    DATE_FORMAT(payment_date, '%Y-%m') AS Month, 
    SUM(amount) AS Total_Revenue,
    COUNT(payment_id) AS Successful_Transactions
FROM Payments
WHERE status = 'Completed' AND payment_date >= DATE_SUB('2026-07-10', INTERVAL 6 MONTH)
GROUP BY DATE_FORMAT(payment_date, '%Y-%m')
ORDER BY Month DESC;

-- Report 3.3: Category-wise total sales
SELECT 
    c.category_name, 
    COUNT(DISTINCT p.product_id) AS Number_Of_Products,
    SUM(od.quantity) AS Total_Items_Sold,
    SUM(od.quantity * od.unit_price) AS Total_Sales_Value
FROM Categories c
LEFT JOIN Products p ON c.category_id = p.category_id
LEFT JOIN Order_Details od ON p.product_id = od.product_id
GROUP BY c.category_id, c.category_name
ORDER BY Total_Sales_Value DESC;

-- Report 3.4: Supplier-wise total sales
SELECT 
    s.supplier_name, 
    s.city, 
    SUM(od.quantity) AS Total_Products_Supplied,
    SUM(od.quantity * od.unit_price) AS Total_Revenue_Generated
FROM Suppliers s
LEFT JOIN Products p ON s.supplier_id = p.supplier_id
LEFT JOIN Order_Details od ON p.product_id = od.product_id
GROUP BY s.supplier_id, s.supplier_name, s.city
ORDER BY Total_Revenue_Generated DESC;

-- Report 3.5: Best customer (By total spend on completed payments)
SELECT 
    u.user_id, 
    CONCAT(u.first_name, ' ', u.last_name) AS Customer_Name, 
    u.email, 
    u.city,
    COUNT(DISTINCT o.order_id) AS Total_Orders,
    SUM(p.amount) AS Total_Spend
FROM Users u
INNER JOIN Orders o ON u.user_id = o.user_id
INNER JOIN Payments p ON o.order_id = p.order_id
WHERE p.status = 'Completed'
GROUP BY u.user_id, u.first_name, u.last_name, u.email, u.city
ORDER BY Total_Spend DESC
LIMIT 1;

-- Report 3.6: Average order value (AOV)
SELECT 
    ROUND(AVG(Order_Total), 2) AS Average_Order_Value
FROM (
    SELECT order_id, SUM(quantity * unit_price) AS Order_Total
    FROM Order_Details
    GROUP BY order_id
) AS SubQuery;


-- =========================================================================
