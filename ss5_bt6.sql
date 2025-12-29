CREATE DATABASE SalesReporting;
USE SalesReporting;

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
    order_id INT,
    product_name VARCHAR(255),
    quantity INT,
    price DECIMAL(15, 2),
    FOREIGN KEY (order_id) REFERENCES Orders(order_id)
);

INSERT INTO Customers (customer_id, customer_name) VALUES
(1, 'Công ty Công nghệ An Lạc'),
(2, 'Cửa hàng Bất động sản Hải Hà'),
(3, 'Anh Cường'),
(4, 'Chị Nhung');
SELECT * FROM Customers;

INSERT INTO Orders (order_id, order_date, customer_id) VALUES
(201, '2025-12-01', 1), 
(202, '2025-12-05', 1), 
(203, '2025-12-10', 2), 
(204, '2025-12-15', 3), 
(205, '2025-12-20', 4); 
SELECT * FROM Orders;

INSERT INTO Order_items (order_id, product_name, quantity, price) VALUES
(201, 'Máy chủ Dell PowerEdge', 1, 25000000),
(202, 'Màn hình 4K', 2, 6000000),
(203, 'Lô hàng iPhone 15', 3, 15000000),
(204, 'Máy in HP', 1, 5000000),
(205, 'Macbook Air M2', 1, 21000000);
SELECT * FROM Order_items;

SELECT 
    o.order_id, 
    c.customer_name, 
    SUM(oi.quantity * oi.price) AS total_order_value
FROM Orders o
JOIN Customers c ON o.customer_id = c.customer_id
JOIN Order_items oi ON o.order_id = oi.order_id
GROUP BY o.order_id, c.customer_name;

SELECT 
    c.customer_name, 
    SUM(oi.quantity * oi.price) AS total_revenue
FROM Customers c
JOIN Orders o ON c.customer_id = o.customer_id
JOIN Order_items oi ON o.order_id = oi.order_id
GROUP BY c.customer_id, c.customer_name;

SELECT 
    c.customer_name, 
    SUM(oi.quantity * oi.price) AS total_revenue
FROM Customers c
JOIN Orders o ON c.customer_id = o.customer_id
JOIN Order_items oi ON o.order_id = oi.order_id
GROUP BY c.customer_id, c.customer_name
HAVING total_revenue > 20000000;

SELECT 
    c.customer_name, 
    SUM(oi.quantity * oi.price) AS total_revenue
FROM Customers c
JOIN Orders o ON c.customer_id = o.customer_id
JOIN Order_items oi ON o.order_id = oi.order_id
GROUP BY c.customer_id, c.customer_name
ORDER BY total_revenue DESC
LIMIT 1;