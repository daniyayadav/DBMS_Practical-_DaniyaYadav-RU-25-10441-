
-- Name: Daniya Yadav
-- Roll Number: RU-25-10441
-- Unit: 1
-- Question: 1.2
-- Practical: Clinic Database

CREATE DATABASE clinic_db;

CREATE TABLE Patient (
    Patient_ID INT PRIMARY KEY,
    Patient_Name VARCHAR(100) NOT NULL,
    Age INT CHECK (Age > 0),
    Gender VARCHAR(10),
    Phone VARCHAR(15) UNIQUE
);

CREATE TABLE Doctor (
    Doctor_ID INT PRIMARY KEY,
    Doctor_Name VARCHAR(100) NOT NULL,
    Specialization VARCHAR(100),
    Phone VARCHAR(15)
);

CREATE TABLE Appointment (
    Appointment_ID INT PRIMARY KEY,
    Patient_ID INT REFERENCES Patient(Patient_ID),
    Doctor_ID INT REFERENCES Doctor(Doctor_ID),
    Appointment_Date DATE NOT NULL,
    Status VARCHAR(20)
);

CREATE TABLE Prescription (
    Prescription_ID INT PRIMARY KEY,
    Appointment_ID INT REFERENCES Appointment(Appointment_ID),
    Medicine VARCHAR(100),
    Dosage VARCHAR(50)
);

CREATE TABLE Billing (
    Bill_ID INT PRIMARY KEY,
    Patient_ID INT REFERENCES Patient(Patient_ID),
    Amount NUMERIC(10,2) CHECK (Amount >= 0),
    Payment_Status VARCHAR(20)
);

INSERT INTO Patient VALUES
(1, 'Aman', 25, 'Male', '9876543210'),
(2, 'Priya', 30, 'Female', '9876543211'),
(3, 'Rohan', 40, 'Male', '9876543212');

INSERT INTO Doctor VALUES
(101, 'Dr. Sharma', 'Cardiology', '9999991111'),
(102, 'Dr. Verma', 'Neurology', '9999992222');

INSERT INTO Appointment VALUES
(201, 1, 101, '2026-12-20', 'Completed'),
(202, 2, 102, '2026-12-21', 'Pending'),
(203, 3, 101, '2026-12-22', 'Completed');

INSERT INTO Prescription VALUES
(301, 201, 'Medicine A', '1 tablet daily'),
(302, 203, 'Medicine B', '2 tablets daily');

INSERT INTO Billing VALUES
(401, 1, 1500, 'Paid'),
(402, 2, 2000, 'Pending'),
(403, 3, 1200, 'Paid');

SELECT * FROM Patient;
SELECT * FROM Doctor;
SELECT * FROM Appointment;
SELECT * FROM Prescription;
SELECT * FROM Billing;

-- Display patient appointment details

SELECT
    Patient.Patient_Name,
    Doctor.Doctor_Name,
    Appointment.Appointment_Date,
    Appointment.Status
FROM Appointment
JOIN Patient
ON Appointment.Patient_ID = Patient.Patient_ID
JOIN Doctor
ON Appointment.Doctor_ID = Doctor.Doctor_ID;
