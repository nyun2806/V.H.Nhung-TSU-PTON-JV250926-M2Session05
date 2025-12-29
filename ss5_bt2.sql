CREATE DATABASE CompanyManagement;
USE CompanyManagement;


CREATE TABLE employees (
    emp_id INT PRIMARY KEY,
    full_name VARCHAR(100),
    department VARCHAR(50),
    salary DECIMAL(15, 2)
);


INSERT INTO employees VALUES 
(1, 'Nguyễn Minh An', 'IT', 15000000),
(2, 'Lê Quốc Bảo', 'IT', 12000000),
(3, 'Phạm Ngọc Anh', 'IT', 13000000),
(4, 'Đỗ Thanh Tùng', 'IT', 11000000),
(5, 'Vũ Khánh Linh', 'HR', 10000000),
(6, 'Bùi Thảo Vy', 'HR', 9000000),
(7, 'Trần Thu Hà', 'Marketing', 14000000),
(8, 'Hoàng Gia Huy', 'Marketing', 16000000);
SELECT * FROM employees;

SELECT department, 
	COUNT(emp_id) AS total_employees
FROM employees
GROUP BY department;

SELECT department, 
	AVG(salary) AS average_salary
FROM employees
GROUP BY department;

SELECT department, 
	COUNT(emp_id) AS total_employees
FROM employees
GROUP BY department
HAVING COUNT(emp_id) > 3;

SELECT department, 
	AVG(salary) AS average_salary
FROM employees
GROUP BY department
HAVING AVG(salary) > 12000000;