USE SmartShop;

-- Trigger: trg_update_stock_on_order
-- Description: Auto-decrements the stock level of a product when an item is ordered.
DELIMITER //

DROP TRIGGER IF EXISTS trg_update_stock_on_order //
CREATE TRIGGER trg_update_stock_on_order
AFTER INSERT ON Order_Details
FOR EACH ROW
BEGIN
    UPDATE Products
    SET stock_quantity = stock_quantity - NEW.quantity
    WHERE product_id = NEW.product_id;
END //

DELIMITER ;
