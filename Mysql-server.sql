CREATE DATABASE products
CHARACTER SET utf8mb4
COLLATE utf8mb4_unicode_ci;

USE products

CREATE USER 'sardor'@'localhost'
IDENTIFIED BY '5555'

GRANT ALL PRIVILEGES ON products.*
    TO 'sardor'@'localhost'

CREATE TABLE products (
    id INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    description TEXT,
    price DECIMAL(10,2) NOT NULL,
    category_id INT,
    stock INT DEFAULT 0,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
)ENGINE InnoDB;

SELECT * FROM products

INSERT INTO products (name, description, price, category_id, stock)
VALUES
('iPhone 14', 'Apple smartphone', 900.00, 1, 10),
('iPhone 14 Pro', 'Apple smartphone', 1100.00, 1, 8),
('Samsung Galaxy S23', 'Samsung smartphone', 850.00, 1, 15),
('Samsung Galaxy S23 Ultra', 'Samsung smartphone', 1150.00, 1, 5),
('Google Pixel 7', 'Google smartphone', 700.00, 1, 12),
('Google Pixel 7 Pro', 'Google smartphone', 900.00, 1, 6),
('OnePlus 11', 'OnePlus smartphone', 650.00, 1, 20),
('Xiaomi 13', 'Xiaomi smartphone', 600.00, 1, 25),
('Xiaomi 13 Pro', 'Xiaomi smartphone', 800.00, 1, 10),
('Sony Xperia 1 IV', 'Sony smartphone', 950.00, 1, 4),

('MacBook Air M2', 'Apple laptop', 1200.00, 2, 5),
('MacBook Pro M2', 'Apple laptop', 1800.00, 2, 3),
('Dell XPS 13', 'Dell ultrabook laptop', 1100.00, 2, 7),
('Dell XPS 15', 'Dell laptop', 1400.00, 2, 4),
('HP Spectre x360', 'HP convertible laptop', 1300.00, 2, 6),
('HP Envy 13', 'HP laptop', 1000.00, 2, 8),
('Lenovo ThinkPad X1', 'Lenovo ultrabook', 1500.00, 2, 5),
('Lenovo IdeaPad 5', 'Lenovo laptop', 900.00, 2, 10),
('Asus ZenBook 14', 'Asus ultrabook', 1100.00, 2, 7),
('Asus ROG Strix', 'Asus gaming laptop', 1600.00, 2, 3),

('AirPods Pro', 'Wireless headphones', 250.00, 3, 20),
('AirPods 3', 'Wireless headphones', 180.00, 3, 25),
('Samsung Galaxy Buds 2', 'Wireless headphones', 150.00, 3, 18),
('Sony WH-1000XM5', 'Noise cancelling headphones', 350.00, 3, 10),
('Logitech MX Master 3', 'Wireless mouse', 100.00, 3, 15),
('Logitech K380', 'Wireless keyboard', 50.00, 3, 20),
('Apple Magic Mouse', 'Wireless mouse', 80.00, 3, 12),
('Apple Magic Keyboard', 'Wireless keyboard', 120.00, 3, 10),
('Anker PowerBank 10000mAh', 'Portable charger', 40.00, 3, 30),
('Samsung 25W Charger', 'Fast charging adapter', 30.00, 3, 25);