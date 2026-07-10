USE SmartShop;

-- Description: Creates an order safely using transactions. If anything fails, it rolls back.
-- We will write a transaction that inserts an Order and Order Details, checking for stock availability.

-- Example 2.3.1: Commit Scenario (Successful transaction)
START TRANSACTION;

-- Place the Order
INSERT INTO Orders (user_id, order_date, status, shipping_address)
VALUES (2, NOW(), 'Pending', '63, Subhash Road, Ahmedabad');

-- Save the generated Order ID to a session variable to prevent it from being overwritten by subsequent auto-increments
SET @new_order_id = LAST_INSERT_ID();

-- Retrieve generated ID and insert Details
INSERT INTO Order_Details (order_id, product_id, quantity, unit_price)
VALUES (@new_order_id, 12, 1, 2107.58);

-- Log Payment record
INSERT INTO Payments (order_id, payment_date, amount, payment_method, status)
VALUES (@new_order_id, NOW(), 2107.58, 'UPI', 'Completed');

-- Commit changes permanently
COMMIT;


-- Example 2.3.2: Rollback Scenario (Simulating a failure)
START TRANSACTION;

-- Place a test Order
INSERT INTO Orders (user_id, order_date, status, shipping_address)
VALUES (3, NOW(), 'Pending', '9, Subhash Road, Surat');

-- Suppose product Stock check fails or wrong data is supplied (e.g. quantity = -5 which violates CHECK constraint)
-- MySQL will raise an error, or the application decides to abort:
-- To prevent bad state, we abort the entire order insertion:
ROLLBACK;


-- =========================================================================
