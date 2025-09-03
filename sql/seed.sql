INSERT INTO user (first_name, last_name, email, password_hash, phone) VALUES
('Alice', 'Smith', 'alice.smith@email.com', 'hashed_password1', '01234567890'),
('Bob', 'Jones', 'bob.jones@email.com', 'hashed_password2', '09876543210'),
('Clara', 'Brown', 'clara.brown@email.com', 'hashed_password3', '07712345678');

INSERT INTO category (category_name) VALUES
('Furniture'),
('Utensils'),
('Decorative');

INSERT INTO homeware_items (user_id, name, brand, material, description, `condition`, price, category_id) VALUES
(1, 'Oak Dining Table', 'IKEA', 'Wood', 'Solid oak table, seats 6', 'like_new', 150.00, 1),
(2, 'Stainless Steel Spoon Set', 'Tesco', 'Steel', 'Set of 6 spoons', 'new', 10.00, 2),
(3, 'Vintage Wall Mirror', 'Antique Co', 'Glass', 'Ornate gold frame', 'good', 45.00, 3);

INSERT INTO furniture (item_id, dimensions, weight_kg) VALUES
(1, '180x90x75 cm', 30.50);

INSERT INTO utensils (item_id, utensil_type) VALUES
(2, 'Spoon');

INSERT INTO decorative_items (item_id, style) VALUES
(3, 'Vintage');

INSERT INTO shipping (address_line1, city, postcode, country) VALUES
('123 High Street', 'London', 'SW1A 1AA', 'UK'),
('45 Elm Road', 'Manchester', 'M1 1AB', 'UK'),
('78 Oak Lane', 'Birmingham', 'B1 1CD', 'UK');

INSERT INTO `orders` (user_id, total_amount, shipping_id) VALUES
(2, 160.00, 1),
(3, 45.00, 2),
(1, 10.00, 3);

INSERT INTO order_items (order_id, item_id, quantity, unit_price) VALUES
(1, 1, 1, 150.00),
(2, 3, 1, 45.00),
(3, 2, 1, 10.00);

INSERT INTO orders (user_id, order_date, total_amount, shipping_id)
    VALUES (p_user_id, CURDATE(), v_total_amount, p_shipping_id);

INSERT INTO order_items (order_id, item_id, quantity, unit_price)
    VALUES (p_order_id, p_item_id, p_quantity, v_unit_price);

INSERT INTO user (first_name, last_name, email, password_hash, phone) VALUES
('David', 'Wilson', 'david.wilson@email.com', 'hashed_password4', '07123456789'),
('Emma', 'Taylor', 'emma.taylor@email.com', 'hashed_password5', '07987654321'),
('Frank', 'Davis', 'frank.davis@email.com', 'hashed_password6', '07812345678'),
('Grace', 'Clark', 'grace.clark@email.com', 'hashed_password7', '07798765432'),
('Henry', 'Lewis', 'henry.lewis@email.com', 'hashed_password8', '07612345678'),
('Isabel', 'Walker', 'isabel.walker@email.com', 'hashed_password9', '07598765432'),
('Jack', 'Hall', 'jack.hall@email.com', 'hashed_password10', '07412345678');

INSERT INTO category (category_name) VALUES
('Lighting'),
('Textiles');

INSERT INTO homeware_items (user_id, name, brand, material, description, `condition`, price, category_id) VALUES
(4, 'Leather Sofa', 'DFS', 'Leather', 'Brown 3-seater sofa', 'good', 300.00, 1),
(5, 'Ceramic Plate Set', 'Denby', 'Ceramic', 'Set of 4 plates', 'new', 25.00, 2),
(6, 'Table Lamp', 'John Lewis', 'Metal', 'Brass base, cream shade', 'like_new', 35.00, 4),
(7, 'Cotton Throw', 'M&S', 'Cotton', 'Blue knitted throw', 'new', 20.00, 5),
(8, 'Bookshelf', 'Argos', 'Wood', 'Tall oak shelf', 'fair', 50.00, 1),
(9, 'Knife Set', 'Zwilling', 'Steel', 'Set of 3 knives', 'good', 40.00, 2),
(10, 'Framed Painting', 'Local Artist', 'Canvas', 'Abstract art', 'like_new', 60.00, 3);

INSERT INTO furniture (item_id, dimensions, weight_kg) VALUES
(4, '200x90x80 cm', 45.00),
(8, '180x30x80 cm', 20.50);

INSERT INTO utensils (item_id, utensil_type) VALUES
(5, 'Plate'),
(7, 'Knife');

INSERT INTO decorative_items (item_id, style) VALUES
(6, 'Modern'),
(10, 'Abstract');

INSERT INTO shipping (address_line1, city, postcode, country) VALUES
('12 Maple Drive', 'Leeds', 'LS1 1EF', 'UK'),
('34 Pine Road', 'Bristol', 'BS1 1GH', 'UK'),
('56 Cedar Avenue', 'Glasgow', 'G1 1IJ', 'UK'),
('89 Birch Lane', 'Cardiff', 'CF1 1KL', 'UK'),
('101 Willow Way', 'Edinburgh', 'EH1 1MN', 'UK'),
('23 Spruce Street', 'Liverpool', 'L1 1OP', 'UK'),
('67 Ash Road', 'Sheffield', 'S1 1QR', 'UK');

INSERT INTO `orders` (user_id, total_amount, shipping_id) VALUES
(4, 325.00, 4),
(5, 35.00, 5),
(6, 20.00, 6),
(7, 50.00, 7),
(8, 40.00, 8),
(9, 60.00, 9),
(10, 300.00, 10);

INSERT INTO order_items (order_id, item_id, quantity, unit_price) VALUES
(4, 4, 1, 300.00),
(4, 5, 1, 25.00),
(5, 6, 1, 35.00),
(6, 7, 1, 20.00),
(7, 8, 1, 50.00),
(8, 9, 1, 40.00),
(9, 10, 1, 60.00);