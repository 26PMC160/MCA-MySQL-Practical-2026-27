/*
--------------------------------------------------
Course       : MySQL Practical
Session      : CO2 - Activity 7
Topic        : Simple SELECT Statements
Purpose      : Retrieving records from existing tables
Author       : Sona Shajy
Date         : 29-12-2026
--------------------------------------------------
*/

USE college_db;

#1
-- Display all student records.
SELECT * FROM Students;


#2
-- Display all training programmes.
SELECT * FROM TrainingPrograms;


#3
-- Display all registration records.
SELECT * FROM Registrations;


#4
-- Display student name, department and CGPA.
SELECT StudentName, Department, CGPA
FROM Students;


#5
-- Display programme name and fee.
SELECT ProgramName, Fee
FROM TrainingPrograms;


#6
-- Display student ID, programme ID and status.
SELECT StudentID, ProgramID, Status
FROM Registrations;


#7
-- Display student names and CGPAs using aliases.
SELECT StudentName AS Student_Name, CGPA AS Student_CGPA
FROM Students;