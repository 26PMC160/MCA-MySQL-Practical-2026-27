/*
--------------------------------------------------
Course       : MySQL Practical
Session      : CO2 - Activity 10
Topic        : Comparison Operators
Purpose      : Retrieving records using comparison operators
Author       : Sona Shajy
Date         : 18-12-2026
--------------------------------------------------
*/

USE college_db;

#1
-- Display students whose CGPA is greater than 8.0.
SELECT * FROM Students
WHERE CGPA > 8.0;


#2
-- Display students whose CGPA is less than 6.0.
SELECT * FROM Students
WHERE CGPA < 6.0;


#3
-- Display students whose CGPA is equal to 8.5.
SELECT * FROM Students
WHERE CGPA = 8.5;


#4
-- Display students whose CGPA is not equal to 7.0.
SELECT * FROM Students
WHERE CGPA <> 7.0;


#5
-- Display students whose CGPA is greater than or equal to 7.0.
SELECT * FROM Students
WHERE CGPA >= 7.0;


#6
-- Display students whose CGPA is less than or equal to 6.5.
SELECT * FROM Students
WHERE CGPA <= 6.5;


#7
-- Display training programmes whose fees are greater than 5000.
SELECT * FROM TrainingPrograms
WHERE Fee > 5000;


#8
-- Display registrations whose score is less than 50.
SELECT * FROM Registrations
WHERE Score < 50;