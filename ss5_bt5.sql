CREATE DATABASE StudentManagement;
USE StudentManagement;

CREATE TABLE scores (
    student_id INT,
    subject VARCHAR(100),
    score DECIMAL(4, 2) 
);

INSERT INTO scores (student_id, subject, score) VALUES
(1, 'Toán', 8.5), (1, 'Lý', 7.0), (1, 'Hóa', 9.0),
(2, 'Toán', 5.0), (2, 'Lý', 6.0), (2, 'Hóa', 5.5),
(3, 'Toán', 9.5), (3, 'Lý', 9.0), (3, 'Hóa', 10.0),
(4, 'Toán', 7.0), (4, 'Lý', 7.5), (4, 'Hóa', 6.5);
SELECT * FROM scores;

SELECT 
    student_id, 
    AVG(score) AS average_score
FROM scores
GROUP BY student_id;

SELECT 
    student_id, 
    AVG(score) AS average_score
FROM scores
GROUP BY student_id
HAVING average_score >= 7.0;

SELECT 
    student_id, 
    AVG(score) AS max_avg
FROM scores
GROUP BY student_id
ORDER BY max_avg DESC
LIMIT 1; 

SELECT 
    student_id, 
    AVG(score) AS student_avg
FROM scores
GROUP BY student_id
HAVING student_avg > (
    SELECT AVG(score) FROM scores
);