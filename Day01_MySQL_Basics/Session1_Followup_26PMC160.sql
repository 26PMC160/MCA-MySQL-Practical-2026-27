/*
--------------------------------------------------
Course       : MySQL Practical
Session      : Day 01 - Follow up session : MySQL Basics
Topic        : Insert Values into database
Purpose      : Insert values into department, student and course tables
Author       : Sona Shajy
Date         : 05-12-2026
--------------------------------------------------
*/

-- Part A: Populating the Database 
USE college_db;

INSERT INTO department (department_name, building) 
VALUES 
('Science', 'Block C'),
('Arts', 'Block D');


INSERT INTO student (student_name, email, age, admission_date, department_id) 
VALUES 
('Priya Sharma', 'priya@gmail.com', 21, '2026-06-15', 1),
('Rahul Nair', 'rahul@gmail.com', 22, '2025-06-01', 2),
('Meera Joseph', 'meera@gmail.com', 20, '2026-07-10', 1),
('Amit Singh', 'amit@gmail.com', 18, '2026-06-20', 9),
('Arun kumar', 'arun@gmail.com', 21, '2026-06-18', 9);


INSERT INTO course (course_name, course_code, course_duration, course_fee, course_status) 
VALUES 
('BSc Computer Science', 'CS101', 3, 45000.00, 'Active'),
('BCom', 'CM101', 3, 30000.00, 'Active'),
('BA English', 'EN101', 3, 25000.00, 'Inactive');

SELECT * FROM department; 
SELECT * FROM course;
SELECT * FROM student;


-- Part B: Modifying Data (UPDATE & DELETE)
-- Exercise 1: Update a single record 
UPDATE student 
SET student_id = 2 
WHERE student_name = 'Arun Kumar';

-- Exercise 2: Update multiple records 
UPDATE course 
SET course_fee = course_fee + 0.10*course_fee;

-- Exercise 3: Delete a record 
DELETE FROM student 
WHERE student_name = 'Amit Singh';

-- Exercise 4: Safe delete practice 
DELETE FROM department 
WHERE department_id = 3;


-- Part C: Altering Table Structure 
-- Exercise 5: Add a column
ALTER TABLE student 
ADD phone_number VARCHAR(15);

-- Exercise 6: Modify a column
ALTER TABLE student 
MODIFY student_name VARCHAR(100);

-- Exercise 7: Drop a column
ALTER TABLE department 
DROP COLUMN building;

SELECT * FROM student;
SELECT * FROM department;


-- Part D: Querying Data (The Next Level)
-- Exercise 8: Basic filtering with AND/OR
SELECT * 
FROM student 
WHERE age >= 20 AND department_id = 1;

-- Exercise 9: Pattern matching with LIKE
SELECT * 
FROM student 
WHERE email LIKE '%@gmail.com';

-- Exercise 10: Sorting results
SELECT * 
FROM student 
ORDER BY admission_date DESC;

-- Exercise 11: Aggregation (COUNT, AVG)
SELECT COUNT(*) AS total_students 
FROM student;

SELECT AVG(age) AS average_age 
FROM student;

-- Exercise 12: Grouping data (GROUP BY)
SELECT department_id, COUNT(*) AS student_count 
FROM student 
GROUP BY department_id;

-- Exercise 13: Joining tables (INNER JOIN)
SELECT s.student_name, s.email, d.department_name 
FROM student s 
INNER JOIN department d ON s.department_id = d.department_id;