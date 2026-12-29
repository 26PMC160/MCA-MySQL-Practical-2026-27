/*
--------------------------------------------------
Course       : MySQL Practical
Session      : CO2 - Activity 6
Topic        : Transaction Management - ROLLBACK
Purpose      : Restoring the original fee using ROLLBACK
Author       : Sona Shajy
Date         : 17-12-2026
--------------------------------------------------
*/

USE college_db;

#1
-- Display the current programme fee.
SELECT * FROM TrainingPrograms
WHERE ProgramID = 202;


#2
-- Update the fee to an incorrect amount.
START TRANSACTION;

UPDATE TrainingPrograms
SET Fee = 10000
WHERE ProgramID = 202;


#3
-- Display the modified fee.
SELECT * FROM TrainingPrograms
WHERE ProgramID = 202;


#4
-- Undo the changes.
ROLLBACK;


#5
-- Verify that the original fee is restored.
SELECT * FROM TrainingPrograms
WHERE ProgramID = 202;


#6
-- Perform another update and permanently save it.
START TRANSACTION;

UPDATE TrainingPrograms
SET Fee = 6500
WHERE ProgramID = 202;

COMMIT;

SELECT * FROM TrainingPrograms
WHERE ProgramID = 202;