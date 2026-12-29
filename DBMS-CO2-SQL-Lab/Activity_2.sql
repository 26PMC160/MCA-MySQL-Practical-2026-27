/*
--------------------------------------------------
Course       : MySQL Practical
Session      : CO2 - Activity 2
Topic        : Updating Existing Records
Purpose      : Updating student and training programme details
Author       : Sona Shajy
Date         : 14-12-2026
--------------------------------------------------
*/

USE college_db;

#1
-- Change the city of a student.
UPDATE Students
SET City = 'Kottayam'
WHERE StudentID = 102;
SELECT * FROM Students;

#2
-- Update the CGPA of a student.
UPDATE Students
SET CGPA = 8.00
WHERE StudentID = 103;
SELECT * FROM Students;

#3
-- Increase the programme fee by 10%.
UPDATE TrainingPrograms
SET Fee = Fee * 1.10
WHERE ProgramID = 201;

SELECT * FROM TrainingPrograms;


#4
-- Change registration status from Registered to Completed.
UPDATE Registrations
SET Status = 'Completed'
WHERE RegistrationID = 302;

SELECT * FROM Registrations;


#5
-- Update the scores of students in a particular programme.
UPDATE Registrations
SET Score = 80
WHERE ProgramID = 201;

SELECT * FROM Registrations;


#6
-- Update the status of registrations in a particular programme.
UPDATE Registrations
SET Status = 'Completed'
WHERE ProgramID = 203;

SELECT * FROM Registrations;