USE SmartShop;

-- Stored Procedure: GetOrdersByUser
-- Description: Retrieves all orders placed by a specific user using their user ID.
DELIMITER //

DROP PROCEDURE IF EXISTS GetOrdersByUser //
CREATE PROCEDURE GetOrdersByUser(IN customer_id INT)
BEGIN
    SELECT 
        o.order_id, 
        o.order_date, 
        o.status AS Order_Status, 
        o.shipping_address,
        COALESCE(SUM(od.quantity * od.unit_price), 0) AS Order_Total
    FROM Orders o
    LEFT JOIN Order_Details od ON o.order_id = od.order_id
    WHERE o.user_id = customer_id
    GROUP BY o.order_id, o.order_date, o.status, o.shipping_address
    ORDER BY o.order_date DESC;
END //

DELIMITER ;

-- How to call Stored Procedure:
-- CALL GetOrdersByUser(1);
