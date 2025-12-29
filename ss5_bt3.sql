CREATE DATABASE ProductManagement;
USE ProductManagement;

CREATE TABLE products (
    product_id INT PRIMARY KEY,
    product_name VARCHAR(100),
    category VARCHAR(50),
    price DECIMAL(15, 2)
);

INSERT INTO products (product_id, product_name, category, price) VALUES
(1, 'Tivi Samsung', 'Electronics', 12000000),
(2, 'iPhone 15', 'Electronics', 25000000),
(3, 'Laptop Dell', 'Electronics', 15000000),
(4, 'Bàn làm việc', 'Furniture', 2500000),
(5, 'Ghế xoay', 'Furniture', 1500000),
(6, 'Tủ quần áo', 'Furniture', 22000000); 
SELECT * FROM products;

SELECT AVG(price) FROM products;

SELECT * FROM products
WHERE price > (SELECT AVG(price) FROM products);

SELECT * FROM products p1
WHERE price = (
    SELECT MAX(price) 
    FROM products p2 
    WHERE p2.category = p1.category
);

SELECT * FROM products
WHERE category IN (
    SELECT DISTINCT category 
    FROM products 
    WHERE price > 20000000
);



