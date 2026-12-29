/*
--------------------------------------------------
Course       : MySQL Practical
Session      : CO2 - Activity 12
Topic        : Using IN
Purpose      : Retrieving records matching specified values
Author       : Sona Shajy
Date         : 18-12-2026
--------------------------------------------------
*/

USE college_db;

#1
-- Display students belonging to MCA, MBA or BCA.
SELECT * FROM Students
WHERE Department IN ('MCA', 'MBA', 'BCA');


#2
-- Display students from Kottayam, Idukki or Ernakulam.
SELECT * FROM Students
WHERE City IN ('Kottayam', 'Idukki', 'Ernakulam');


#3
-- Display registrations with Registered or Completed status.
SELECT * FROM Registrations
WHERE Status IN ('Registered', 'Completed');


#4
-- Display training programmes conducted by two specified trainers.
SELECT * FROM TrainingPrograms
WHERE Trainer IN ('Rajesh Kumar', 'Anil Thomas');


#5
-- Display students belonging to Semester 2, 3 or 4.
SELECT * FROM Students
WHERE Semester IN (2, 3, 4);