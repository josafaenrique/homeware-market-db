DELIMITER //
CREATE TRIGGER before_order_item_insert
BEFORE INSERT ON order_items
FOR EACH ROW
BEGIN
    DECLARE v_stock_status VARCHAR(20);
    DECLARE v_price DECIMAL(10,2);

    SELECT stock_status, price INTO v_stock_status, v_price
    FROM homeware_items
    WHERE item_id = NEW.item_id;

    IF v_stock_status IS NULL THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Item does not exist';
    END IF;

    IF v_stock_status <> 'available' THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Error: Item is not available for purchase';
    END IF;

    -- Stamp the price at time of purchase
    SET NEW.unit_price = v_price;
END //
DELIMITER ;