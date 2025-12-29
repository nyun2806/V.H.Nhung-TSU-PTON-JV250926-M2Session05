CREATE DATABASE SalesManagement;
USE SalesManagement;

CREATE TABLE Customers (
    customer_id INT PRIMARY KEY,
    customer_name VARCHAR(255)
);

CREATE TABLE Orders (
    order_id INT PRIMARY KEY,
    order_date DATE,
    customer_id INT,
    FOREIGN KEY (customer_id) REFERENCES Customers(customer_id)
);

CREATE TABLE Order_items (
    order_item_id INT PRIMARY KEY AUTO_INCREMENT, 
    order_id INT,
    product_name VARCHAR(255),
    quantity INT,
    price DECIMAL(15, 2), 
    FOREIGN KEY (order_id) REFERENCES Orders(order_id)
);

INSERT INTO Customers (customer_id, customer_name) VALUES
(1, 'Vu Hong Nhung'),
(2, 'Nguyen Thi Ngoc Thuy'),
(3, 'Cao Ly Nhu Nguyet');
SElECT * FROM Customers;

INSERT INTO Orders (order_id, order_date, customer_id) VALUES
(101, '2025-11-11', 1),
(102, '2025-11-25', 2),
(103, '2025-12-03', 1),
(104, '2025-12-19', 3);
SElECT * FROM Orders;

INSERT INTO Order_items (order_id, product_name, quantity, price) VALUES
(101, 'Chuột không dây', 2, 250000),
(101, 'Bàn phím cơ', 1, 1000000),
(102, 'Laptop Gaming', 1, 15000000),
(103, 'Tai nghe', 1, 600000),
(104, 'iPhone 15', 1, 20000000),
(104, 'Ốp lưng', 2, 150000);
SElECT * FROM Order_items;

SELECT 
    o.order_id, 
    o.order_date, 
    c.customer_name
FROM Orders o
JOIN Customers c ON o.customer_id = c.customer_id;

SELECT 
    order_id, 
    product_name, 
    quantity, 
    price
FROM Order_items;

SELECT 
    order_id, 
    SUM(quantity * price) AS total_amount
FROM Order_items
GROUP BY order_id;

SELECT 
    order_id, 
    SUM(quantity * price) AS total_amount
FROM Order_items
GROUP BY order_id
HAVING total_amount > 10000000;