/*
--------------------------------------------------
Course       : MySQL Practical
Session      : Database design and Implementation
Topic        : Create database
Purpose      : Database Design and Implementation from a Scenario
Author       : Sona Shajy
Date         : 05-12-2026
--------------------------------------------------
*/

-- 1 Database Creation
CREATE DATABASE citycare_db;
SHOW DATABASES;
USE citycare_db;

SELECT DATABASE();

-- 2 & 3 Entity Identification and Table Design and CREATE TABLE Statements
CREATE TABLE department (
    department_id   INT AUTO_INCREMENT PRIMARY KEY,
    department_name VARCHAR(100) NOT NULL UNIQUE,
    floor_number    INT NOT NULL
);

CREATE TABLE doctor (
    doctor_id       INT AUTO_INCREMENT PRIMARY KEY,
    registration_no VARCHAR(50) NOT NULL UNIQUE,
    full_name       VARCHAR(100) NOT NULL,
    specialization  VARCHAR(100) NOT NULL,
    email           VARCHAR(100) NOT NULL UNIQUE,
    department_id   INT NOT NULL,
    FOREIGN KEY (department_id) REFERENCES department(department_id)
);

CREATE TABLE patient (
    patient_id   INT AUTO_INCREMENT PRIMARY KEY,
    full_name    VARCHAR(100) NOT NULL,
    date_of_birth DATE NOT NULL,
    phone_number VARCHAR(15) NOT NULL UNIQUE,
    blood_group  VARCHAR(3) NOT NULL CHECK (blood_group IN ('A+','A-','B+','B-','AB+','AB-','O+','O-'))  
);

CREATE TABLE appointment (
    appointment_id   INT AUTO_INCREMENT PRIMARY KEY,
    appointment_date DATETIME NOT NULL,
    status           VARCHAR(20) NOT NULL DEFAULT 'Scheduled' CHECK (status IN ('Scheduled','Completed','Cancelled')),
    doctor_id        INT NOT NULL,
    patient_id       INT NOT NULL,
    FOREIGN KEY (doctor_id) REFERENCES doctor(doctor_id),
    FOREIGN KEY (patient_id) REFERENCES patient(patient_id)
);

-- 4 Verify Your Structure
SHOW TABLES;

DESCRIBE department;
DESCRIBE doctor;
DESCRIBE patient;
DESCRIBE appointment;


-- 5 Populate the Database
INSERT INTO department (department_name, floor_number) 
VALUES 
('Cardiology', 2),
('Pediatrics', 3),
('Orthopedics', 1),
('General Medicine', 1);

INSERT INTO doctor (registration_no, full_name, specialization, email, department_id) 
VALUES 
('MCI-1001', 'Dr. Anil Menon', 'Cardiologist', 'anil.menon@citycare.com', 1),
('MCI-1002', 'Dr. Sneha Rao', 'Pediatrician', 'sneha.rao@citycare.com', 2),
('MCI-1003', 'Dr. Vikram Iyer', 'Orthopedic Surgeon', 'vikram.iyer@citycare.com', 3);

INSERT INTO patient (full_name, date_of_birth, phone_number, blood_group) 
VALUES 
('Ravi Kumar', '1990-05-14', '9876543210', 'O+'),
('Anita Desai', '1985-11-23', '9876543211', 'A-'),
('Joseph Mathew', '2001-02-08', '9876543212', 'B+');

INSERT INTO appointment (appointment_date, status, doctor_id, patient_id) 
VALUES 
('2026-12-10 10:30:00', 'Scheduled', 1, 1),
('2026-12-11 14:00:00', 'Completed', 2, 2),
('2026-12-12 09:15:00', DEFAULT, 3, 3); 

-- 6 Testing Constraints
#1
INSERT INTO doctor
(registration_number, doctor_name, specialization, email, department_id)
VALUES ('MCI-1004', 'Dr. Jahan Sofia', 'Dermatologist','jahan@gmail.com', 351);
-- Reason of error: FOREIGN KEY constraint violation because Department ID 999 does not exist.

#2
INSERT INTO patient
(patient_name, date_of_birth, phone_number, blood_group)
VALUES('Arnav S', '2002-05-16', '9876556789', 'C+');
-- Reason of error: CHECK constraint violation because C+ is not an allowed blood group.

#3
INSERT INTO patient
(patient_name, date_of_birth, phone_number, blood_group)
VALUES('George Martin', '2000-05-18', '9988776655', 'A+');

INSERT INTO patient
(patient_name, date_of_birth, phone_number, blood_group)
VALUES('Joseph Mathew', '2002-02-15', '9988776655', 'B-');
-- Reason of error: This should give an error because the phone number must be UNIQUE.

#4
INSERT INTO doctor
(registration_number, specialization, email, department_id)
VALUES('/MCI-1005', 'Physician', 'xxx@gmail.com', 1);
-- Reason of error: NOT NULL constraint violation beacuse doctor name cannot be empty or NULL.