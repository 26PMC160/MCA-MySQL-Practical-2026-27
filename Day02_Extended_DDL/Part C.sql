/*
--------------------------------------------------
Course       : MySQL Practical
Session      : 13A - Extended DDL Assignment
Topic        : TRUNCATE TABLE
Purpose      : Removing Records from Tables
Author       : Sona Shajy
Date         : 11-12-2026
--------------------------------------------------
*/

USE college_db;

-- Q13. Create a copy of the department table and truncate it.

CREATE TABLE department_copy AS
SELECT * FROM department;

INSERT INTO department_copy
(department_id, department_name, building)
VALUES
(10, 'Physics', 'Block E'),
(11, 'Chemistry', 'Block F'),
(12, 'Mathematics', 'Block G');

SELECT * FROM department_copy;
TRUNCATE TABLE department_copy;

SELECT COUNT(*) FROM department_copy;

-- Q14. Differences between TRUNCATE TABLE and DELETE FROM.

/* TRUNCATE TABLE	                             DELETE FROM
Generally faster for removing all records.	    Generally slower when removing all records.
Does not support the WHERE clause.	            Supports the WHERE clause.
Resets the AUTO_INCREMENT counter.	            Does not reset the AUTO_INCREMENT counter.
Cannot be rolled back in MySQL.	                Can be rolled back before commit in transactional tables such as InnoDB. */


-- Q15. Truncate a table referenced by a FOREIGN KEY.

/* Expected Error: Cannot truncate a table referenced in foreign key constraint because department 
is referenced by the student table through a FOREIGN KEY.
Solution: Back up the required data and delete the dependent student records first. Then delete the department records.
This maintains referential integrity.
To use TRUNCATE specifically, the referencing FOREIGN KEY constraint must first be removed and recreated after truncation. */