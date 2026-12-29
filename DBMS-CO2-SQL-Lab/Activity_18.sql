/*
--------------------------------------------------
Course       : MySQL Practical
Session      : CO2 - Activity 18
Topic        : Using NOT
Purpose      : Retrieving records by negating conditions
Author       : Sona Shajy
Date         : 29-12-2026
--------------------------------------------------
*/

USE college_db;

#1
-- Display students who do not belong to MCA.
SELECT * FROM Students
WHERE NOT Department = 'MCA';


#2
-- Display registrations whose status is not Cancelled.
SELECT * FROM Registrations
WHERE NOT Status = 'Cancelled';


#3
-- Display students whose CGPA is not between 6.0 and 8.0.
SELECT * FROM Students
WHERE CGPA NOT BETWEEN 6.0 AND 8.0;


#4
-- Display students who are not from Kottayam or Idukki.
SELECT * FROM Students
WHERE City NOT IN ('Kottayam', 'Idukki');


#5
-- Display training programmes whose fees are not between 3000 and 8000.
SELECT * FROM TrainingPrograms
WHERE Fee NOT BETWEEN 3000 AND 8000;