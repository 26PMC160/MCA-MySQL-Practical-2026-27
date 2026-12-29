/*
--------------------------------------------------
Course       : MySQL Practical
Session      : CO2 - Activity 5
Topic        : Transaction Management - COMMIT
Purpose      : Updating and permanently saving the training programme fee
Author       : Sona Shajy
Date         : 17-12-2026
--------------------------------------------------
*/

USE college_db;

#1
-- Display the existing programme fee.
SELECT * FROM TrainingPrograms
WHERE ProgramID = 201;


#2
-- Increase the programme fee by 500.
START TRANSACTION;

UPDATE TrainingPrograms
SET Fee = Fee + 500
WHERE ProgramID = 201;


#3
-- Verify the updated fee.
SELECT * FROM TrainingPrograms
WHERE ProgramID = 201;


#4
-- Permanently save the changes.
COMMIT;


#5
-- Verify the fee after COMMIT.
SELECT * FROM TrainingPrograms
WHERE ProgramID = 201;