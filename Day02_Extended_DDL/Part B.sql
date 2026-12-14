/*
--------------------------------------------------
Course       : MySQL Practical
Session      : 13A - Extended DDL Assignment
Topic        : ALTER TABLE
Purpose      : Modifying Existing Tables
Author       : Sona Shajy
Date         : 11-12-2026
--------------------------------------------------
*/

USE college_db;


-- Q6. Add a new column phone VARCHAR(15) to the student table.

ALTER TABLE student
ADD COLUMN phone VARCHAR(15);

DESCRIBE student;

-- Q7. Modify the phone column to VARCHAR(20) and place it after email.

ALTER TABLE student
MODIFY COLUMN phone VARCHAR(20)
AFTER email;

DESCRIBE student;

-- Q8. Rename the column phone to mobile_number.

ALTER TABLE student
RENAME COLUMN phone TO mobile_number;

DESCRIBE student;

-- Q9. Add a CHECK constraint to ensure age is less than or equal to 60.

ALTER TABLE student
ADD CONSTRAINT chk_age_max
CHECK (age <= 60);

-- Q10. Add a DEFAULT value to the building column of department.

ALTER TABLE department
ADD COLUMN building VARCHAR(50);

ALTER TABLE department
ALTER COLUMN building SET DEFAULT 'Main Block';

INSERT INTO department (department_name)
VALUES ('Mathematics');

SELECT * FROM department;

-- Q11. Drop the mobile_number column from the student table.

ALTER TABLE student
DROP COLUMN mobile_number;

DESCRIBE student;

-- Q12. Rename the course table to course_master and rename it back

ALTER TABLE course
RENAME TO course_master;

ALTER TABLE course_master
RENAME TO course;

SHOW TABLES;