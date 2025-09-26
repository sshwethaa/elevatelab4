-- Step 1: Create Database and Tables
CREATE DATABASE salesdb;
USE salesdb;

-- Users Table
CREATE TABLE users (
    user_id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100),
    email VARCHAR(100),
    city VARCHAR(100)
);

-- Products Table
CREATE TABLE products (
    product_id INT AUTO_INCREMENT PRIMARY KEY,
    product_name VARCHAR(100),
    category VARCHAR(50),
    price DECIMAL(10,2)
);

-- Orders Table
CREATE TABLE orders (
    order_id INT AUTO_INCREMENT PRIMARY KEY,
    user_id INT,
    product_id INT,
    quantity INT,
    order_date DATE,
    FOREIGN KEY (user_id) REFERENCES users(user_id),
    FOREIGN KEY (product_id) REFERENCES products(product_id)
);

-- Step 2: Insert Sample Data
INSERT INTO users (name, email, city) VALUES
('Alice', 'alice@example.com', 'New York'),
('Bob', 'bob@example.com', 'Los Angeles'),
('Charlie', 'charlie@example.com', 'Chicago');

INSERT INTO products (product_name, category, price) VALUES
('Laptop', 'Electronics', 800.00),
('Smartphone', 'Electronics', 500.00),
('Table', 'Furniture', 150.00);

INSERT INTO orders (user_id, product_id, quantity, order_date) VALUES
(1, 1, 2, '2023-09-01'),
(2, 2, 1, '2023-09-02'),
(3, 3, 4, '2023-09-05');

-- Step 3a: SELECT, WHERE, ORDER BY, GROUP BY
SELECT name, city FROM users;
SELECT product_name, price FROM products WHERE price > 300;
SELECT * FROM orders ORDER BY order_date DESC;
SELECT product_id, SUM(quantity) AS total_sold FROM orders GROUP BY product_id;

-- Step 3b: JOINS (INNER, LEFT, RIGHT)
SELECT u.name, p.product_name, o.quantity
FROM orders o
INNER JOIN users u ON o.user_id = u.user_id
INNER JOIN products p ON o.product_id = p.product_id;

SELECT u.name, o.order_id
FROM users u
LEFT JOIN orders o ON u.user_id = o.user_id;

SELECT p.product_name, o.order_id
FROM products p
RIGHT JOIN orders o ON p.product_id = o.product_id;

-- Step 3c: Subqueries
SELECT name FROM users
WHERE user_id IN (SELECT user_id FROM orders WHERE quantity > 2);

SELECT product_name, price FROM products
WHERE price > (SELECT AVG(price) FROM products);

-- Step 3d: Aggregate Functions (SUM, AVG)
SELECT SUM(quantity) AS total_items_sold FROM orders;
SELECT AVG(price) AS average_price FROM products;
SELECT user_id, COUNT(*) AS order_count FROM orders GROUP BY user_id;

-- Step 3e: Create Views
CREATE VIEW user_orders AS
SELECT u.name, p.product_name, o.quantity, o.order_date
FROM orders o
INNER JOIN users u ON o.user_id = u.user_id
INNER JOIN products p ON o.product_id = p.product_id;

SELECT * FROM user_orders;

-- Step 3f: Optimize Queries with Indexes
SHOW INDEXES FROM orders;

DROP INDEX IF EXISTS idx_user_id ON orders;
DROP INDEX IF EXISTS idx_product_id ON orders;
DROP INDEX IF EXISTS idx_price ON products;

CREATE INDEX idx_orders_userid ON orders(user_id);
CREATE INDEX idx_orders_productid ON orders(product_id);
CREATE INDEX idx_products_price ON products(price);
