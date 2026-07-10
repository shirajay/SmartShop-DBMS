USE SmartShop;

-- =========================================================================

-- Insight 5.1: Most popular category (by total quantity ordered)
SELECT 
    c.category_name, 
    SUM(od.quantity) AS Total_Units_Sold
FROM Order_Details od
INNER JOIN Products p ON od.product_id = p.product_id
INNER JOIN Categories c ON p.category_id = c.category_id
GROUP BY c.category_id, c.category_name
ORDER BY Total_Units_Sold DESC
LIMIT 1;

-- Insight 5.2: Repeat customers (Placed more than 1 order)
SELECT 
    u.user_id, 
    CONCAT(u.first_name, ' ', u.last_name) AS Customer_Name, 
    COUNT(o.order_id) AS Number_Of_Orders
FROM Users u
INNER JOIN Orders o ON u.user_id = o.user_id
GROUP BY u.user_id, u.first_name, u.last_name
HAVING Number_Of_Orders > 1
ORDER BY Number_Of_Orders DESC;

-- Insight 5.3: Products with low stock and low sales
-- Stock is below 30 and quantity sold is below 5 units. Excellent target for clearance/promotions.
SELECT 
    p.product_id, 
    p.product_name, 
    p.stock_quantity, 
    COALESCE(SUM(od.quantity), 0) AS Total_Sold
FROM Products p
LEFT JOIN Order_Details od ON p.product_id = od.product_id
GROUP BY p.product_id, p.product_name, p.stock_quantity
HAVING p.stock_quantity < 30 AND Total_Sold < 5
ORDER BY p.stock_quantity ASC;

-- Insight 5.4: Monthly sales growth trend (Comparing months side by side)
SELECT 
    YEAR(payment_date) AS Year, 
    MONTH(payment_date) AS Month, 
    SUM(amount) AS Total_Sales_Amount
FROM Payments
WHERE status = 'Completed'
GROUP BY YEAR(payment_date), MONTH(payment_date)
ORDER BY Year ASC, Month ASC;
