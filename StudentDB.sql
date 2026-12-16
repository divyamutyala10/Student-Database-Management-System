CREATE DATABASE StudentDB;

USE StudentDB;

CREATE TABLE Departments (
    department_id INT PRIMARY KEY,
    department_name VARCHAR(50) NOT NULL
);

CREATE TABLE Students (
    student_id INT PRIMARY KEY,
    student_name VARCHAR(100) NOT NULL,
    age INT,
    gender VARCHAR(10),
    email VARCHAR(100),
    department_id INT,
    FOREIGN KEY (department_id)
    REFERENCES Departments(department_id)
);

SHOW TABLES;

INSERT INTO Departments VALUES
(1, 'Electronics'),
(2, 'Computer Science'),
(3, 'Electrical'),
(4, 'Mechanical');

INSERT INTO Students VALUES
(101, 'Arjun', 20, 'Male', 'arjun@gmail.com', 1),
(102, 'Priya', 21, 'Female', 'priya@gmail.com', 2),
(103, 'Rahul', 20, 'Male', 'rahul@gmail.com', 1),
(104, 'Sneha', 22, 'Female', 'sneha@gmail.com', 3),
(105, 'Kiran', 21, 'Male', 'kiran@gmail.com', 4),
(106, 'Ananya', 20, 'Female', 'ananya@gmail.com', 2);

SELECT * FROM Students;

SELECT * FROM Departments;

SELECT
    Students.student_id,
    Students.student_name,
    Students.age,
    Students.email,
    Departments.department_name
FROM Students
INNER JOIN Departments
ON Students.department_id = Departments.department_id;

SELECT
    Departments.department_name,
    COUNT(Students.student_id) AS total_students
FROM Departments
LEFT JOIN Students
ON Departments.department_id = Students.department_id
GROUP BY Departments.department_name;

SELECT *
FROM Students
ORDER BY student_name ASC;

SELECT *
FROM Students
ORDER BY age DESC;

UPDATE Students
SET age = 22
WHERE student_id = 102;

SELECT * FROM Students
WHERE student_id = 102;

DELETE FROM Students
WHERE student_id = 106;

SELECT * FROM Students;

SELECT
    COUNT(*) AS total_students,
    AVG(age) AS average_age,
    MAX(age) AS highest_age,
    MIN(age) AS lowest_age
FROM Students;

SELECT *
FROM Students
WHERE age > (
    SELECT AVG(age)
    FROM Students
);