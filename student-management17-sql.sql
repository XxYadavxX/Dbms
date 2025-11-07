create database CollegeDB;


use CollegeDB;



CREATE TABLE students (
    student_id INT PRIMARY KEY,
    name VARCHAR(50) NOT NULL,
    age INT,
    marks DECIMAL(5,2),
    city VARCHAR(50)
);


CREATE TABLE alumni (
    alumni_id INT PRIMARY KEY,
    name VARCHAR(50),
    city VARCHAR(50)
);




INSERT INTO students VALUES
(1, 'Riya', 20, 85, 'Pune'),
(2, 'Aarav', 21, 72, 'Mumbai'),
(3, 'Neha', 22, 90, 'Pune'),
(4, 'Karan', 23, 65, 'Nashik'),
(5, 'Tina', 24, 45, 'Pune');


INSERT INTO alumni VALUES
(101, 'Riya', 'Pune'),
(102, 'Mehul', 'Mumbai'),
(103, 'Tina', 'Pune'),
(104, 'Rohan', 'Nashik');






 SELECT name, marks + 5 AS updated_marks
    FROM students
    WHERE marks > 80 AND city = 'Pune';




 SELECT
    name,
    AVG(marks) AS avg_marks,
    MAX(marks) AS max_marks,
    MIN(marks) AS min_marks,
    UPPER(name) AS upper_name,
    LENGTH(name) AS name_length
FROM students
GROUP BY name;




 SELECT * FROM students
    WHERE marks > 60
    ORDER BY marks DESC;


SELECT city, COUNT(*) AS total_students, AVG(marks) AS avg_marks
FROM students
GROUP BY city;



 UPDATE students
    SET marks = marks + 10
    WHERE city = 'Pune';

SELECT * FROM students;



 DELETE FROM students
    WHERE marks < 50;
Query OK, 0 rows affected (0.02 sec)

SELECT * FROM students;


 SELECT name FROM students
    UNION
    SELECT name FROM alumni;


SELECT s.name
FROM students s
INNER JOIN alumni a
ON s.name = a.name;


SELECT s.name
FROM students s
LEFT JOIN alumni a ON s.name = a.name
WHERE a.name IS NULL;



SELECT name, city
FROM alumni
WHERE name NOT IN (SELECT name FROM students);





