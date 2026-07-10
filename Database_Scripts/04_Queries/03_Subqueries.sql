USE SmartShop;

-- =========================================================================

-- Example 4.1: Find products priced above the overall average price
SELECT product_id, product_name, price
FROM Products
WHERE price > (SELECT AVG(price) FROM Products);

-- Example 4.2: Find the customer who has spent the absolute most money
SELECT user_id, first_name, last_name, email
FROM Users
WHERE user_id = (
    SELECT o.user_id
    FROM Orders o
    INNER JOIN Payments p ON o.order_id = p.order_id
    WHERE p.status = 'Completed'
    GROUP BY o.user_id
    ORDER BY SUM(p.amount) DESC
    LIMIT 1
);

-- Example 4.3: Find products that have NEVER been ordered
SELECT product_id, product_name, price
FROM Products
WHERE product_id NOT IN (
    SELECT DISTINCT product_id
    FROM Order_Details
);

-- Example 4.4: Find users who have placed no orders in the last 30 days (relative to July 2026)
SELECT user_id, first_name, last_name, email
FROM Users
WHERE user_id NOT IN (
    SELECT DISTINCT user_id
    FROM Orders
    WHERE order_date >= DATE_SUB('2026-07-10', INTERVAL 30 DAY)
);

-- Example 4.5: Find the top supplier name by revenue generated
SELECT supplier_name, city
FROM Suppliers
WHERE supplier_id = (
    SELECT p.supplier_id
    FROM Products p
    INNER JOIN Order_Details od ON p.product_id = od.product_id
    INNER JOIN Orders o ON od.order_id = o.order_id
    INNER JOIN Payments pay ON o.order_id = pay.order_id
    WHERE pay.status = 'Completed'
    GROUP BY p.supplier_id
    ORDER BY SUM(od.quantity * od.unit_price) DESC
    LIMIT 1
);


-- =========================================================================
