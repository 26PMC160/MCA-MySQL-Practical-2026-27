/*
--------------------------------------------------
Course       : MySQL Practical
Session      : CO2 - Activity 4
Topic        : Inserting Records Using a Subquery
Purpose      : Inserting eligible students into ScholarshipStudents
Author       : Sona Shajy
Date         : 16-12-2026
--------------------------------------------------
*/

USE college_db;

#1
-- Insert students eligible for scholarship.
INSERT INTO ScholarshipStudents
(StudentID, StudentName, Department, CGPA)
SELECT StudentID, StudentName, Department, CGPA
FROM Students
WHERE CGPA >= 8.0;


#2
-- Display scholarship students.
SELECT * FROM ScholarshipStudents;


#3
-- Update the CGPA of a student to make them eligible.
UPDATE Students
SET CGPA = 8.20
WHERE StudentID = 109;

SELECT * FROM Students;


#4
-- Insert newly eligible students without duplicates.
INSERT INTO ScholarshipStudents
(StudentID, StudentName, Department, CGPA)
SELECT StudentID, StudentName, Department, CGPA
FROM Students
WHERE CGPA >= 8.0
AND StudentID NOT IN
(SELECT StudentID FROM ScholarshipStudents);


#5
-- Verify scholarship records.
SELECT * FROM ScholarshipStudents;