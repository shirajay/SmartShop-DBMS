USE SmartShop;

-- =========================================================================

-- INSERT EXAMPLES
-- Example 1.1: Add a new Customer (User)
INSERT INTO Users (first_name, last_name, email, phone, address, city, state, zip_code, registration_date)
VALUES ('Rahul', 'Kumar', 'rahul.kumar2026@example.com', '9876599999', '102, Gokul Flats', 'Vadodara', 'Gujarat', '390015', NOW());

-- Example 1.2: Add a new Product
INSERT INTO Products (product_name, category_id, supplier_id, price, stock_quantity, description)
VALUES ('Noise Cancellation Headphones', 1, 1, 4999.00, 50, 'Premium sound over-ear headphones with ANC');

-- Example 1.3: Add a new Order
INSERT INTO Orders (user_id, order_date, status, shipping_address)
VALUES (21, NOW(), 'Pending', '102, Gokul Flats, Vadodara');

-- SELECT EXAMPLES
-- Example 1.4: Select all records from Users
SELECT * FROM Users;

-- Example 1.5: Select products under Category 1 (Electronics) priced above 5000 INR
SELECT product_id, product_name, price, stock_quantity
FROM Products
WHERE category_id = 1 AND price > 5000.00;

-- UPDATE EXAMPLES
-- Example 1.6: Change the price of a product (Increase by 10% for a specific smartphone)
UPDATE Products
SET price = price * 1.10
WHERE product_name = 'Smartphone';

-- Example 1.7: Update stock level for a product after restocking
UPDATE Products
SET stock_quantity = stock_quantity + 20
WHERE product_id = 5;

-- Example 1.8: Update order status to 'Shipped'
UPDATE Orders
SET status = 'Shipped'
WHERE order_id = 1;

-- DELETE EXAMPLES
-- Example 1.9: Delete a failed payment (Safe delete of a single record)
-- Note: Check if any constraints are violated. Since payments is a child table, this is always safe.
DELETE FROM Payments
WHERE status = 'Failed' AND payment_id = 1;

-- Example 1.10: Safe deletion of an order (and cascading details if set up)
-- Since order_details has ON DELETE CASCADE, removing the order deletes its details automatically.
DELETE FROM Orders
WHERE order_id = 60;


-- =========================================================================
