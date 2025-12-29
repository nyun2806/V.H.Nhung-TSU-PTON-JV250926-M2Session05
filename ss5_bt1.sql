CREATE DATABASE SchoolManagement;
USE SchoolManagement;

CREATE TABLE students (
    student_id INT PRIMARY KEY,
    full_name VARCHAR(100),
    birth_year INT,
    gender VARCHAR(10),
    score FLOAT
);


INSERT INTO students VALUES 
(1, 'nguyen ngoc nam', 1996, 'Nam', 8.69),
(2, 'le thu ha', 1997, 'Nu', 7.56),
(3, 'tran duc anh', 1992, 'Nam', 9.73);

SELECT student_id, 
	UPPER(full_name) AS ho_ten_viet_hoa 
FROM students;

SELECT full_name, 
	(2025 - birth_year) AS tuoi 
FROM students;

SELECT 
	ROUND(score, 1) AS diem_lam_tron 
FROM students;

SELECT 
    COUNT(*) AS tong_sinh_vien, 
    MAX(score) AS diem_cao_nhat, 
    MIN(score) AS diem_thap_nhat 
FROM students;