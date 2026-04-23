CREATE DATABASE CourseSaleDB;
USE CourseSaleDB;

CREATE TABLE Courses (
    course_id INT PRIMARY KEY,
    title VARCHAR(255)
);

CREATE TABLE Enrollments (
    enroll_id INT PRIMARY KEY AUTO_INCREMENT,
    course_id INT
);

INSERT INTO Courses (course_id, title) VALUES
(1, 'SQL cơ bản'),
(2, 'Java'),
(3, 'Python'),
(4, 'C++');

INSERT INTO Enrollments (course_id) VALUES
(1),
(2),
(NULL);  

-- LỖI: NULL trong subquery làm sai toàn bộ logic

SELECT *
FROM Courses
WHERE course_id NOT IN (
    SELECT course_id FROM Enrollments
);

-- Loại bỏ NULL ngay trong subquery

SELECT *
FROM Courses
WHERE course_id NOT IN (
    SELECT course_id 
    FROM Enrollments
    WHERE course_id IS NOT NULL  
);
