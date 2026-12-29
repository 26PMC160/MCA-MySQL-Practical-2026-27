/*
--------------------------------------------------
Course       : MySQL Practical
Session      : CO2 - Activity 20
Topic        : Consolidated Placement Challenge
Purpose      : Preparing the placement officer's report
Author       : Sona Shajy
Date         : 29-12-2026
--------------------------------------------------
*/

USE college_db;

#1
-- Display all students belonging to MCA and MBA.
SELECT * FROM Students
WHERE Department IN ('MCA', 'MBA');


#2
-- Identify students with CGPA above 8.0.
SELECT * FROM Students
WHERE CGPA > 8.0;


#3
-- Identify students whose CGPA is higher than every BCA student.
SELECT * FROM Students
WHERE CGPA > ALL
(SELECT CGPA FROM Students
WHERE Department = 'BCA');


#4
-- Display students from Kottayam, Idukki and Ernakulam.
SELECT * FROM Students
WHERE City IN ('Kottayam', 'Idukki', 'Ernakulam');


#5
-- Display students whose names start with A and CGPA is above 7.0.
SELECT * FROM Students
WHERE StudentName LIKE 'A%' AND CGPA > 7.0;


#6
-- Display students with CGPA between 7.0 and 9.0, excluding Kottayam.
SELECT * FROM Students
WHERE CGPA BETWEEN 7.0 AND 9.0
AND City <> 'Kottayam';


#7
-- Identify students who completed training with scores above 75.
SELECT * FROM Students
WHERE StudentID IN
(SELECT StudentID FROM Registrations
WHERE Status = 'Completed' AND Score > 75);


#8
-- Identify students who have not yet received their training scores.
SELECT * FROM Students
WHERE StudentID IN
(SELECT StudentID FROM Registrations
WHERE Score IS NULL);


#9
-- Calculate the training fee after applying a 10% discount.
SELECT ProgramName, Fee,
Fee - (Fee * 0.10) AS DiscountedFee
FROM TrainingPrograms;


#10
-- Insert eligible students into ScholarshipStudents using a subquery.
INSERT INTO ScholarshipStudents
(StudentID, StudentName, Department, CGPA)
SELECT StudentID, StudentName, Department, CGPA
FROM Students
WHERE CGPA >= 8.0
AND StudentID NOT IN
(SELECT StudentID FROM ScholarshipStudents);

-- Verify the insertion.
SELECT * FROM ScholarshipStudents;


#11
-- Update the status of selected registrations.
UPDATE Registrations
SET Status = 'Completed'
WHERE RegistrationID IN (305, 309);

-- Verify the update.
SELECT * FROM Registrations
WHERE RegistrationID IN (305, 309);


#12
-- Delete cancelled registrations.
DELETE FROM Registrations
WHERE Status = 'Cancelled';

-- Verify the deletion.
SELECT * FROM Registrations
WHERE Status = 'Cancelled';


#13
-- Demonstrate a transaction using COMMIT.

SELECT * FROM TrainingPrograms
WHERE ProgramID = 201;

START TRANSACTION;

UPDATE TrainingPrograms
SET Fee = Fee + 500
WHERE ProgramID = 201;

COMMIT;

-- Verify the committed change.
SELECT * FROM TrainingPrograms
WHERE ProgramID = 201;


#14
-- Demonstrate a transaction using ROLLBACK.

SELECT * FROM TrainingPrograms
WHERE ProgramID = 202;

START TRANSACTION;

UPDATE TrainingPrograms
SET Fee = 10000
WHERE ProgramID = 202;

-- Display the modified fee.
SELECT * FROM TrainingPrograms
WHERE ProgramID = 202;

ROLLBACK;

-- Verify that the original fee is restored.
SELECT * FROM TrainingPrograms
WHERE ProgramID = 202;