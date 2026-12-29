/*
--------------------------------------------------
Course       : MySQL Practical
Session      : CO2 - Activity 9
Topic        : Using DISTINCT
Purpose      : Retrieving unique values from tables
Author       : Sona Shajy
Date         : 29-12-2026
--------------------------------------------------
*/

USE college_db;

#1
-- Display different departments.
SELECT DISTINCT Department
FROM Students;


#2
-- Display different cities.
SELECT DISTINCT City
FROM Students;


#3
-- Display different registration statuses.
SELECT DISTINCT Status
FROM Registrations;


#4
-- Display different semesters.
SELECT DISTINCT Semester
FROM Students;


#5
-- Display unique combinations of department and city.
SELECT DISTINCT Department, City
FROM Students;


#6
-- Display different training programmes for which students have registered.
SELECT DISTINCT ProgramID
FROM Registrations;