/*
--------------------------------------------------
Course       : MySQL Practical
Session      : CO2 - Activity 17
Topic        : Using OR
Purpose      : Retrieving records satisfying any specified condition
Author       : Sona Shajy
Date         : 29-12-2026
--------------------------------------------------
*/

USE college_db;

#1
-- Display students belonging to MCA or MBA.
SELECT * FROM Students
WHERE Department = 'MCA' OR Department = 'MBA';


#2
-- Display students from Kottayam or Idukki.
SELECT * FROM Students
WHERE City = 'Kottayam' OR City = 'Idukki';


#3
-- Display students whose CGPA is greater than 8.5 or semester is 4.
SELECT * FROM Students
WHERE CGPA > 8.5 OR Semester = 4;


#4
-- Display registrations with Registered or Completed status.
SELECT * FROM Registrations
WHERE Status = 'Registered' OR Status = 'Completed';