/*
--------------------------------------------------
Course       : MySQL Practical
Session      : CO2 - Activity 14
Topic        : Using LIKE
Purpose      : Retrieving records using pattern matching
Author       : Sona Shajy
Date         : 29-12-2026
--------------------------------------------------
*/

USE college_db;

#1
-- Display students whose names begin with A.
SELECT * FROM Students
WHERE StudentName LIKE 'A%';


#2
-- Display students whose names end with a.
SELECT * FROM Students
WHERE StudentName LIKE '%a';


#3
-- Display students whose names contain an.
SELECT * FROM Students
WHERE StudentName LIKE '%an%';


#4
-- Display students whose names have a as the second character.
SELECT * FROM Students
WHERE StudentName LIKE '_a%';


#5
-- Display training programmes whose names contain Java.
SELECT * FROM TrainingPrograms
WHERE ProgramName LIKE '%Java%';


#6
-- Display students whose names contain exactly five characters.
SELECT * FROM Students
WHERE StudentName LIKE '_____';