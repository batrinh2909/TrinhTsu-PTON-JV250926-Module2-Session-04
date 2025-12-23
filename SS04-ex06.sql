CREATE DATABASE IF NOT EXISTS SS04_ex06;
USE SS04_ex06;

CREATE TABLE IF NOT EXISTS products (
    product_id INT AUTO_INCREMENT PRIMARY KEY,
    product_name VARCHAR(200) NOT NULL,
    category VARCHAR(100),
    price DECIMAL(15, 2),
    quantity INT
);

INSERT INTO products (product_name, category, price, quantity) VALUES
('MSI Katana 15 ', 'Laptop', 25000000, 10),
('Dell Predator', 'Laptop', 14000000, 5),
('Samsung Galaxy S25 ultra', 'Phone', 18000000, 8),
('Samsung Tab S9', 'Tablet', 12000000, 0), 
('iPhone 18 Pro', 'Phone', 28000000, 15),
('Logitech Mouse', 'Accessory', 500000, 20);

SELECT * FROM products
WHERE price BETWEEN 5000000 AND 15000000;

SELECT * FROM products 
WHERE category IN ('Laptop', 'Tablet');

SELECT * FROM products 
WHERE product_name LIKE 'Sam%';

UPDATE products 
SET price = price * 0.95 
WHERE category = 'Laptop';
SELECT * FROM products WHERE category = 'Laptop';

DELETE FROM products 
WHERE quantity = 0;
SELECT * FROM products;
