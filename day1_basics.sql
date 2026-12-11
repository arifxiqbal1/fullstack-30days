-- Create database college_db and table students (id, name, course, email, city, marks)

CREATE DATABASE college_db;


CREATE TABLE students (
    id INT PRIMARY KEY,
    name VARCHAR(100),
    course VARCHAR(50),
    email VARCHAR(100),
    city VARCHAR(50),
    marks DECIMAL(5,2)
);


INSERT INTO students
(id, name, course, email, city, marks)
VALUES
(1, 'Arif', 'CSE', 'arif@gmail.com', 'Garhwa', 85.50),
(2, 'Abdul', 'MCA', 'abdul@gmail.com', 'Bhubhneshwar', 78.00),
(3, 'Asfan', 'IT', 'Asfan@gmail.com', 'Sambalpur', 92.50),
(4, 'Aman', 'ECE', 'aman@gmail.com', 'Ranchi', 65.00),
(5, 'Sneha', 'CSE', 'sneha@gmail.com', 'Kolkata', 88.00),
(6, 'Rohit', 'ME', 'rohit@gmail.com', 'Ranchi', 72.50),
(7, 'Anjali', 'IT', 'anjali@gmail.com', 'Patna', 95.00),
(8, 'Vikash', 'CSE', 'vikash@gmail.com', 'Garhwa', 56.00),
(9, 'Neha', 'ECE', 'neha@gmail.com', 'Kolkata', 81.50),
(10, 'Karan', 'IT', 'karan@gmail.com', 'Ranchi', 69.00),
(11, 'Pooja', 'CSE', 'pooja@gmail.com', 'Patna', 90.00),
(12, 'Amit', 'ME', 'amit@gmail.com', 'Garhwa', 45.50),
(13, 'Riya', 'ECE', 'riya@gmail.com', 'Ranchi', 76.00),
(14, 'Sahil', 'CSE', 'sahil@gmail.com', 'Kolkata', 83.50),
(15, 'Raju', 'IT', 'raju@gmail.com', 'Patna', 97.00);


SELECT * FROM students
WHERE city = 'Garhwa';

SELECT * FROM students
WHERE city = 'Ranchi';

SELECT * FROM students
WHERE city = 'Kolkata';

SELECT * FROM students
WHERE course = 'CSE';

SELECT * FROM students
WHERE course = 'CSE' AND city = 'Garhwa';


SELECT * FROM students
WHERE marks > 80;

SELECT * FROM students
ORDER BY marks ASC;

SELECT * FROM students
ORDER BY marks DESC;

SELECT * FROM students
ORDER BY marks DESC
LIMIT 5;


-- update marks

UPDATE students
SET marks = 82.00
WHERE id = 2;


-- delete

DELETE FROM students
WHERE id = 12;