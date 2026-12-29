/*
--------------------------------------------------
Course       : MySQL Practical
Session      : CO2 - Activity 16
Topic        : Using AND
Purpose      : Retrieving records satisfying multiple conditions
Author       : Sona Shajy
Date         : 29-12-2026
--------------------------------------------------
*/

USE college_db;

#1
-- Display MCA students whose CGPA is greater than 7.5.
SELECT * FROM Students
WHERE CGPA > 7.5 AND Department = 'MCA';


#2
-- Display Semester 2 students whose CGPA is greater than 8.0.
SELECT * FROM Students
WHERE CGPA > 8.0 AND Semester = 2;


#3
-- Display students from Kottayam whose CGPA is greater than 7.0.
SELECT * FROM Students
WHERE City = 'Kottayam' AND CGPA > 7.0;


#4
-- Display completed registrations whose score is greater than 70.
SELECT * FROM Registrations
WHERE Status = 'Completed' AND Score > 70;