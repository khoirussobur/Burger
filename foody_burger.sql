CREATE DATABASE IF NOT EXISTS foody_burger;
USE foody_burger;

CREATE TABLE users (
    id_user INT AUTO_INCREMENT PRIMARY KEY,
    username VARCHAR(50) NOT NULL UNIQUE,
    password VARCHAR(255) NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE menu (
    id_menu INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    price INT NOT NULL CHECK (price > 0),
    image VARCHAR(255)
);

CREATE TABLE orders (
    id_order INT AUTO_INCREMENT PRIMARY KEY,
    id_user INT NOT NULL,
    total_price INT CHECK (total_price >= 0),
    order_date DATETIME DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (id_user) REFERENCES users(id_user)
        ON UPDATE CASCADE
        ON DELETE CASCADE
);


CREATE TABLE order_items (
    id_item INT AUTO_INCREMENT PRIMARY KEY,
    id_order INT NOT NULL,
    id_menu INT NOT NULL,
    qty INT NOT NULL CHECK (qty > 0),
    FOREIGN KEY (id_order) REFERENCES orders(id_order)
        ON UPDATE CASCADE
        ON DELETE CASCADE,
    FOREIGN KEY (id_menu) REFERENCES menu(id_menu)
        ON UPDATE CASCADE
        ON DELETE RESTRICT
);

DELIMITER //

CREATE FUNCTION hitung_total_order(input_id_order INT) 
RETURNS INT
DETERMINISTIC
BEGIN
    DECLARE total INT;

    -- Logika: Sum (Harga Menu * Qty) berdasarkan ID Order
    SELECT COALESCE(SUM(m.price * oi.qty), 0) INTO total
    FROM order_items oi
    JOIN menu m ON oi.id_menu = m.id_menu
    WHERE oi.id_order = input_id_order;

    RETURN total;
END //

DELIMITER ;

INSERT INTO menu (name, price, image) VALUES
('Classic Beef Burger', 30000, 'photos_menu/ClassicBeefBurger.jpg'),
('Cheese Lava Burger', 35000, 'photos_menu/ChessLava.jpg'),
('Chicken Crunch Burger', 28000, 'photos_menu/ChickenCrunchBurger.jpg'),
('Double Trouble Burger', 45000, 'photos_menu/DoubleTroubleBurger.jpg'),
('Vegan Delight Burger', 33000, 'photos_menu/VeganBurger.jpg');