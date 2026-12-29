/*
--------------------------------------------------
Course       : MySQL Practical
Session      : CO2 - Activity 8
Topic        : Arithmetic Operators
Purpose      : Performing calculations using arithmetic operators
Author       : Sona Shajy
Date         : 17-12-2026
--------------------------------------------------
*/

USE college_db;

#1
-- Display the fee with an additional 500 administrative charge.
SELECT ProgramName, Fee, Fee + 500 AS TotalFee
FROM TrainingPrograms;


#2
-- Display the fee after a 10% increase.
SELECT ProgramName, Fee, Fee * 1.10 AS IncreasedFee
FROM TrainingPrograms;


#3
-- Display the fee after a 15% discount.
SELECT ProgramName, Fee, Fee * 0.85 AS DiscountedFee
FROM TrainingPrograms;


#4
-- Display CGPA multiplied by 10.
SELECT StudentName, CGPA, CGPA * 10 AS Percentage
FROM Students;


#5
-- Display the difference between CGPA and 8.0.
SELECT StudentName, CGPA, CGPA - 8.0 AS Difference
FROM Students;


#6
-- Display registration scores with 5 bonus marks.
SELECT RegistrationID, Score, Score + 5 AS BonusScore
FROM Registrations;


#7
-- Display the remaining fee after deducting 1000.
SELECT ProgramName, Fee, Fee - 1000 AS RemainingFee
FROM TrainingPrograms;