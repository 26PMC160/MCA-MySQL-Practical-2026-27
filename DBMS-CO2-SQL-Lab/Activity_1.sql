/*
--------------------------------------------------
Course       : MySQL Practical
Session      : CO2 - Activity 1
Topic        : Inserting Records into Tables
Purpose      : Inserting student, training programme and registration details
Author       : Sona Shajy
Date         : 14-12-2026
--------------------------------------------------
*/

USE college_db;

CREATE TABLE Students
(
    StudentID INT PRIMARY KEY AUTO_INCREMENT,
    StudentName VARCHAR(100) NOT NULL,
    Gender VARCHAR(10),
    Department VARCHAR(50),
    Semester INT,
    CGPA DECIMAL(4,2) CHECK (CGPA BETWEEN 0 AND 10),
    City VARCHAR(50)
);

CREATE TABLE TrainingPrograms
(
    ProgramID INT PRIMARY KEY AUTO_INCREMENT,
    ProgramName VARCHAR(100) NOT NULL,
    Trainer VARCHAR(100),
    Fee DECIMAL(10,2) CHECK (Fee >= 0),
    Duration INT
);

CREATE TABLE Registrations
(
    RegistrationID INT PRIMARY KEY AUTO_INCREMENT,
    StudentID INT NOT NULL,
    ProgramID INT NOT NULL,
    RegistrationDate DATE,
    Status VARCHAR(20) DEFAULT 'Registered',
    Score INT CHECK (Score BETWEEN 0 AND 100),
    FOREIGN KEY (StudentID)
    REFERENCES Students(StudentID),
    FOREIGN KEY (ProgramID)
    REFERENCES TrainingPrograms(ProgramID)
);

CREATE TABLE ScholarshipStudents
(
    StudentID INT PRIMARY KEY,
    StudentName VARCHAR(100),
    Department VARCHAR(50),
    CGPA DECIMAL(4,2),
    FOREIGN KEY (StudentID)
    REFERENCES Students(StudentID)
);

SHOW TABLES;
DESCRIBE Students;
DESCRIBE TrainingPrograms;
DESCRIBE Registrations;
DESCRIBE ScholarshipStudents;
USE college_db;

#1
-- Insert details of 10 students.
INSERT INTO Students
(StudentID, StudentName, Gender, Department, Semester, CGPA, City)
VALUES
(101, 'Anjali', 'Female', 'MCA', 2, 8.50, 'Kottayam'),
(102, 'Rahul', 'Male', 'MBA', 4, 7.50, 'Idukki'),
(103, 'Meera', 'Female', 'BCA', 3, 7.00, 'Ernakulam'),
(104, 'Arjun', 'Male', 'MCA', 2, 9.20, 'Thrissur'),
(105, 'Diya', 'Female', 'MBA', 2, 8.20, 'Kottayam'),
(106, 'Kevin', 'Male', 'BCA', 4, 6.50, 'Idukki'),
(107, 'Anna', 'Female', 'MCA', 4, 8.80, 'Ernakulam'),
(108, 'Alan', 'Male', 'BCom', 2, 5.80, 'Alappuzha'),
(109, 'Sandra', 'Female', 'BCA', 3, 7.80, NULL),
(110, 'Nandana', 'Female', 'MBA', 4, 6.00, 'Kollam');

SELECT * FROM Students;

#2
-- Insert details of 4 training programmes.
-- Duration is represented in days.
INSERT INTO TrainingPrograms
(ProgramID, ProgramName, Trainer, Fee, Duration)
VALUES
(201, 'Python Programming', 'Rajesh Kumar', 4000, 30),
(202, 'Java Programming', 'Anil Thomas', 6000, 45),
(203, 'Web Development', 'Rajesh Kumar', 7500, 60),
(204, 'Cyber Security', 'Joseph Mathew', 9000, 45);
SELECT * FROM TrainingPrograms;

#3
-- Insert details of 12 student registrations.
INSERT INTO Registrations
(RegistrationID, StudentID, ProgramID, RegistrationDate, Status, Score)
VALUES
(301, 101, 201, '2026-12-01', 'Completed', 85),
(302, 102, 202, '2026-12-01', 'Registered', NULL),
(303, 103, 203, '2026-12-02', 'Completed', 65),
(304, 104, 204, '2026-12-02', 'Completed', 95),
(305, 105, 201, '2026-12-03', 'Registered', NULL),
(306, 106, 202, '2026-12-03', 'Cancelled', NULL),
(307, 107, 203, '2026-12-04', 'Completed', 88),
(308, 108, 204, '2026-12-04', 'Completed', 45),
(309, 109, 201, '2026-12-05', 'Registered', NULL),
(310, 110, 202, '2026-12-05', 'Cancelled', NULL),
(311, 101, 203, '2026-12-06', 'Completed', 78),
(312, 104, 202, '2026-12-06', 'Registered', NULL);
SELECT * FROM Registrations;

#4
-- Verify different departments, cities, CGPAs and fees.
SELECT * FROM Students;

#5
-- Verify different registration statuses.
SELECT Status FROM Registrations;