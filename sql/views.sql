CREATE VIEW user_order_summary AS
SELECT 
    u.user_id,
    CONCAT(u.first_name, ' ', u.last_name) AS full_name,
    u.email,
    COUNT(o.order_id) AS total_orders,
    COALESCE(SUM(oi.quantity * oi.unit_price), 0) AS total_spent,
    ROUND(AVG(oi.quantity * oi.unit_price), 2) AS avg_order_value
FROM user u
LEFT JOIN orders o ON u.user_id = o.user_id
LEFT JOIN order_items oi ON o.order_id = oi.order_id
GROUP BY u.user_id, full_name, u.email
HAVING total_orders > 0
ORDER BY total_spent DESC;

CREATE VIEW item_inventory_report AS
SELECT 
    hi.item_id,
    hi.name AS item_name,
    c.category_name,
    hi.condition,
    hi.price,
    CASE 
        WHEN hi.stock_status = 'available' THEN 'In Stock'
        ELSE 'Out of Stock'
    END AS stock_availability,
    COALESCE(SUM(oi.quantity), 0) AS total_sold,
    DATEDIFF(CURDATE(), MAX(o.order_date)) AS days_since_last_sale
FROM homeware_items hi
JOIN category c ON hi.category_id = c.category_id
LEFT JOIN order_items oi ON hi.item_id = oi.item_id
LEFT JOIN orders o ON oi.order_id = o.order_id
GROUP BY hi.item_id, hi.name, c.category_name, hi.condition, hi.price, hi.stock_status
ORDER BY total_sold DESC;