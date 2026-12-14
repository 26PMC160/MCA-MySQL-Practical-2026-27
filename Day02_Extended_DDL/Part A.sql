/*
--------------------------------------------------
Course       : MySQL Practical
Session      : 13A - Extended DDL Assignment
Topic        : CREATE INDEX
Purpose      : Creating and Managing Indexes
Author       : Sona Shajy
Date         : 11-12-2026
--------------------------------------------------
*/


-- Q1. Create an index named idx_student_name on the student_name column.

CREATE INDEX idx_student_name
ON student(student_name);

SHOW INDEX FROM student;

-- Q2. Create a unique index named idx_course_code on course_code.

CREATE UNIQUE INDEX idx_course_code
ON course(course_code);

SHOW INDEX FROM course;

-- Q3. Create a composite index on (department_id, status).

CREATE INDEX idx_dept_status
ON student(department_id, status);

SHOW INDEX FROM student;

-- Q4. Drop the index idx_student_name.

DROP INDEX idx_student_name
ON student;

SHOW INDEX FROM student;

-- Q5. Difference between PRIMARY KEY and UNIQUE index.

/* PRIMARY KEY	                       UNIQUE Index
Uniquely identifies each record.	   Prevents duplicate values.
Does not allow NULL values.	           Allows NULL values (MySQL permits multiple NULLs).
Only one PRIMARY KEY per table.	       Multiple UNIQUE indexes are allowed. */

