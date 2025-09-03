-- Stored Procedure: create_new_order
DELIMITER //
CREATE PROCEDURE create_new_order(
    IN p_user_id INT,
    IN p_shipping_id INT,
    IN p_item_id INT,
    IN p_quantity INT,
    OUT p_order_id INT
)
BEGIN
    DECLARE v_unit_price DECIMAL(10,2);
    DECLARE v_total_amount DECIMAL(10,2);

    -- Ensure quantity is positive
    IF p_quantity <= 0 THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Quantity must be greater than zero';
    END IF;

    -- Get item price only if available
    SELECT price INTO v_unit_price
    FROM homeware_items
    WHERE item_id = p_item_id AND stock_status = 'available';

    IF v_unit_price IS NULL THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Item not available';
    END IF;

    SET v_total_amount = v_unit_price * p_quantity;

    START TRANSACTION;

    INSERT INTO orders (user_id, order_date, total_amount, shipping_id)
    VALUES (p_user_id, CURDATE(), v_total_amount, p_shipping_id);

    SET p_order_id = LAST_INSERT_ID();

    INSERT INTO order_items (order_id, item_id, quantity, unit_price)
    VALUES (p_order_id, p_item_id, p_quantity, v_unit_price);

    -- Mark item as no longer available (simple model)
    UPDATE homeware_items
    SET stock_status = 'sold'
    WHERE item_id = p_item_id;

    COMMIT;
END //
DELIMITER ;

-- Stored Procedure: update_item_price
DELIMITER //
CREATE PROCEDURE update_item_price(
    IN p_item_id INT,
    IN p_new_price DECIMAL(10,2),
    IN p_user_id INT,
    OUT p_status VARCHAR(100)
)
BEGIN
    DECLARE v_owner_id INT;

    IF p_new_price <= 0 THEN
        SET p_status = 'Error: New price must be positive';
        LEAVE proc_end;
    END IF;

    SELECT user_id INTO v_owner_id
    FROM homeware_items
    WHERE item_id = p_item_id;

    IF v_owner_id = p_user_id THEN
        UPDATE homeware_items
        SET price = p_new_price
        WHERE item_id = p_item_id;

        SET p_status = CONCAT('Price updated to £', p_new_price, ' for item ID ', p_item_id);
    ELSE
        SET p_status = 'Error: User does not own this item';
    END IF;

    proc_end: BEGIN END;
END //
DELIMITER ;