/*
--------------------------------------------------
Course       : MySQL Practical
Session      : CO2 - Activity 13
Topic        : Using ALL with a Subquery
Purpose      : Comparing values with all values returned by a subquery
Author       : Sona Shajy
Date         : 18-12-2026
--------------------------------------------------
*/

USE college_db;

#1
-- Display students whose CGPA is greater than all BCA students.
SELECT * FROM Students
WHERE CGPA > ALL
(SELECT CGPA FROM Students
WHERE Department = 'BCA');


#2
-- Display registrations whose score is greater than all scores in programme 201.
SELECT * FROM Registrations
WHERE Score > ALL
(SELECT Score FROM Registrations
WHERE ProgramID = 201 AND Score IS NOT NULL);


#3
-- Display programmes whose fees are greater than all fees of programmes conducted by Rajesh Kumar.
SELECT * FROM TrainingPrograms
WHERE Fee > ALL
(SELECT Fee FROM TrainingPrograms
WHERE Trainer = 'Rajesh Kumar');