/*
--------------------------------------------------
Course       : MySQL Practical
Session      : CO2 - Activity 3
Topic        : Deleting Records
Purpose      : Deleting student registration details
Author       : Sona Shajy
Date         : 15-12-2026
--------------------------------------------------
*/

USE college_db;

#1
DELETE FROM Registrations WHERE RegistrationID = 312;

#2
DELETE FROM Registrations WHERE Status = 'Cancelled';

#3
DELETE FROM Registrations WHERE ProgramID = 203;

#4
SELECT * FROM Registrations;


#5
DELETE FROM Students WHERE StudentID = 101;
-- Expected Error: Cannot delete a parent row because of a FOREIGN KEY constraint.

SELECT * FROM Students;