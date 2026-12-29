/*
--------------------------------------------------
Course       : MySQL Practical
Session      : CO2 - Activity 11
Topic        : Using BETWEEN
Purpose      : Retrieving records within a specified range
Author       : Sona Shajy
Date         : 18-12-2026
--------------------------------------------------
*/

USE college_db;

#1
-- Display students whose CGPA is between 7.0 and 8.5.
SELECT * FROM Students
WHERE CGPA BETWEEN 7.0 AND 8.5;


#2
-- Display students whose CGPA is between 6.0 and 7.5.
SELECT * FROM Students
WHERE CGPA BETWEEN 6.0 AND 7.5;


#3
-- Display training programmes whose fees are between 3000 and 8000.
SELECT * FROM TrainingPrograms
WHERE Fee BETWEEN 3000 AND 8000;


#4
-- Display registrations with scores between 60 and 80.
SELECT * FROM Registrations
WHERE Score BETWEEN 60 AND 80;


#5
-- Display students whose semester is between 2 and 4.
SELECT * FROM Students
WHERE Semester BETWEEN 2 AND 4;