/*
--------------------------------------------------
Course       : MySQL Practical
Session      : CO2 - Activity 19
Topic        : Combining Logical Operators
Purpose      : Retrieving records using combined logical conditions
Author       : Sona Shajy
Date         : 29-12-2026
--------------------------------------------------
*/

USE college_db;

#1
-- Display MCA students with CGPA greater than 8.0 in Semester 2 or 4.
SELECT * FROM Students
WHERE Department = 'MCA' AND CGPA > 8.0
AND (Semester = 2 OR Semester = 4);


#2
-- Display MCA or MBA students whose CGPA is greater than 7.5.
SELECT * FROM Students
WHERE (Department = 'MCA' OR Department = 'MBA')
AND CGPA > 7.5;


#3
-- Display completed registrations with scores above 70
-- or registered registrations with scores above 80.
SELECT * FROM Registrations
WHERE (Status = 'Completed' AND Score > 70)
OR (Status = 'Registered' AND Score > 80);


#4
-- Display students who are not from Kottayam and have CGPA above 7.0.
SELECT * FROM Students
WHERE NOT City = 'Kottayam' AND CGPA > 7.0;


#5
-- Display MCA or MBA students whose CGPA is between 7.0 and 9.0.
SELECT * FROM Students
WHERE CGPA BETWEEN 7.0 AND 9.0
AND (Department = 'MCA' OR Department = 'MBA');