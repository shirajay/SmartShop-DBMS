USE SmartShop;

-- =========================================================================

-- Example 3.1: INNER JOIN (Get order list with customer name and email)
SELECT o.order_id, o.order_date, CONCAT(u.first_name, ' ', u.last_name) AS Customer_Name, u.email, o.status
FROM Orders o
INNER JOIN Users u ON o.user_id = u.user_id;

-- Example 3.2: LEFT JOIN (Get all products and their category names, including products with no category if any)
SELECT p.product_id, p.product_name, c.category_name, p.price
FROM Products p
LEFT JOIN Categories c ON p.category_id = c.category_id;

-- Example 3.3: RIGHT JOIN (Get all suppliers, list the products they supply)
SELECT s.supplier_name, s.city, p.product_name, p.price
FROM Products p
RIGHT JOIN Suppliers s ON p.supplier_id = s.supplier_id;

-- Example 3.4: CROSS JOIN (Combine all categories and suppliers to audit product combinations)
-- Explanation: Cross join generates a Cartesian product of both tables. It is useful here to establish a matrix
-- of which suppliers provide products in which categories.
SELECT c.category_name, s.supplier_name
FROM Categories c
CROSS JOIN Suppliers s;

-- Example 3.5: SELF JOIN (Find customers located in the same city)
SELECT u1.first_name AS Customer_A, u2.first_name AS Customer_B, u1.city
FROM Users u1
INNER JOIN Users u2 ON u1.city = u2.city AND u1.user_id < u2.user_id;


-- =========================================================================
