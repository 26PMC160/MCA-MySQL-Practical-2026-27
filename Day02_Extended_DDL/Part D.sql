/*
--------------------------------------------------
Course       : MySQL Practical
Session      : 13A - Extended DDL Assignment
Topic        : DROP TABLE
Purpose      : Removing Existing Tables
Author       : Sona Shajy
Date         : 11-12-2026
--------------------------------------------------
*/

USE college_db;

-- Q16. Create, insert and drop the temp_test table.

CREATE TABLE temp_test
(
    id INT PRIMARY KEY,
    note VARCHAR(50)
);

INSERT INTO temp_test
VALUES (1, 'Sample Record');

SELECT * FROM temp_test;

DROP TABLE temp_test;

SHOW TABLES;

-- Q17. Drop department_copy only if it exists.

DROP TABLE IF EXISTS department_copy;
SHOW TABLES;

/*Q18
DROP TABLE department;
The above command fails because department is referenced by the student table through a FOREIGN KEY 
constraint.
First, remove the FOREIGN KEY constraint from the student table or drop the dependent table if it is
no longer required. Then the department table can be dropped.*/