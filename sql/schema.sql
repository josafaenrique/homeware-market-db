CREATE TABLE user (
    user_id INT AUTO_INCREMENT PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) NOT NULL UNIQUE,
    password_hash VARCHAR(256) NOT NULL,
    phone VARCHAR(15),
    registration_date DATE DEFAULT CURRENT_DATE
);

CREATE TABLE category (
    category_id INT AUTO_INCREMENT PRIMARY KEY,
    category_name VARCHAR(50) NOT NULL UNIQUE
);

CREATE TABLE homeware_items (
    item_id INT AUTO_INCREMENT PRIMARY KEY,
    user_id INT NOT NULL,
    name VARCHAR(100) NOT NULL,
    brand VARCHAR(50),
    material VARCHAR(50),
    description VARCHAR(500),
    `condition` VARCHAR(20) CHECK (`condition` IN ('new','like_new','good','fair','poor')),
    price DECIMAL(10,2) NOT NULL,
    stock_status VARCHAR(20) DEFAULT 'available',
    category_id INT NOT NULL,
    FOREIGN KEY (user_id) REFERENCES user(user_id),
    FOREIGN KEY (category_id) REFERENCES category(category_id)
);

CREATE TABLE furniture (
    item_id INT PRIMARY KEY,
    dimensions VARCHAR(50),
    weight_kg DECIMAL(5,2),
    FOREIGN KEY (item_id) REFERENCES homeware_items(item_id)
);

CREATE TABLE utensils (
    item_id INT PRIMARY KEY,
    utensil_type VARCHAR(50),
    FOREIGN KEY (item_id) REFERENCES homeware_items(item_id)
);

CREATE TABLE decorative_items (
    item_id INT PRIMARY KEY,
    style VARCHAR(50),
    FOREIGN KEY (item_id) REFERENCES homeware_items(item_id)
);

CREATE TABLE shipping (
    shipping_id INT AUTO_INCREMENT PRIMARY KEY,
    address_line1 VARCHAR(100) NOT NULL,
    city VARCHAR(50) NOT NULL,
    postcode VARCHAR(10) NOT NULL,
    country VARCHAR(50) NOT NULL,
    shipping_status VARCHAR(20) DEFAULT 'pending'
);

CREATE TABLE orders (
    order_id INT AUTO_INCREMENT PRIMARY KEY,
    user_id INT NOT NULL,
    order_date DATE DEFAULT CURRENT_DATE,
    total_amount DECIMAL(10,2) NOT NULL,
    shipping_id INT NOT NULL,
    FOREIGN KEY (user_id) REFERENCES user(user_id),
    FOREIGN KEY (shipping_id) REFERENCES shipping(shipping_id)
);

CREATE TABLE order_items (
    order_id INT NOT NULL,
    item_id INT NOT NULL,
    quantity INT NOT NULL,
    unit_price DECIMAL(10,2) NOT NULL,
    PRIMARY KEY (order_id, item_id),
    FOREIGN KEY (order_id) REFERENCES orders(order_id),
    FOREIGN KEY (item_id) REFERENCES homeware_items(item_id)
);