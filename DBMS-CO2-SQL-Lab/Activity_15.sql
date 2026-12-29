/*
--------------------------------------------------
Course       : MySQL Practical
Session      : CO2 - Activity 15
Topic        : Using IS NULL and IS NOT NULL
Purpose      : Retrieving records with or without NULL values
Author       : Sona Shajy
Date         : 29-12-2026
--------------------------------------------------
*/

USE college_db;

#1
-- Display students whose city is NULL.
SELECT * FROM Students
WHERE City IS NULL;


#2
-- Display students whose city is not NULL.
SELECT * FROM Students
WHERE City IS NOT NULL;


#3
-- Display registrations whose score is NULL.
SELECT * FROM Registrations
WHERE Score IS NULL;


#4
-- Display registrations whose score is not NULL.
SELECT * FROM Registrations
WHERE Score IS NOT NULL;


#5
-- Display students whose CGPA is NULL.
SELECT * FROM Students
WHERE CGPA IS NULL;