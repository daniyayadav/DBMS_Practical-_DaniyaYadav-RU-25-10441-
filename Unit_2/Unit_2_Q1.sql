
-- Name: Daniya Yadav
-- Roll Number: RU-25-10441
-- Unit: 2
-- Question: 2.1
-- Practical: Campus Placement System

CREATE DATABASE placement_db;

CREATE TABLE Department (
    Dept_ID INT PRIMARY KEY,
    Dept_Name VARCHAR(100)
);

CREATE TABLE Student (
    Student_ID INT PRIMARY KEY,
    Student_Name VARCHAR(100),
    Email VARCHAR(100) UNIQUE,
    Phone VARCHAR(15),
    DOB DATE,
    Dept_ID INT REFERENCES Department(Dept_ID)
);

CREATE TABLE Company (
    Company_ID INT PRIMARY KEY,
    Company_Name VARCHAR(100),
    Location VARCHAR(100)
);

CREATE TABLE Job (
    Job_ID INT PRIMARY KEY,
    Company_ID INT REFERENCES Company(Company_ID),
    Job_Title VARCHAR(100),
    Salary NUMERIC(10,2)
);

CREATE TABLE Application (
    Application_ID INT PRIMARY KEY,
    Student_ID INT REFERENCES Student(Student_ID),
    Job_ID INT REFERENCES Job(Job_ID),
    Application_Date DATE,
    Status VARCHAR(30),
    UNIQUE(Student_ID, Job_ID)
);

CREATE TABLE Interview (
    Interview_ID INT PRIMARY KEY,
    Application_ID INT REFERENCES Application(Application_ID),
    Interview_Date DATE,
    Result VARCHAR(30)
);

INSERT INTO Department VALUES
(1, 'CSE'),
(2, 'IT'),
(3, 'ECE');

INSERT INTO Student VALUES
(101, 'Aman', 'aman@gmail.com', '9876543210', '2005-01-10', 1),
(102, 'Riya', 'riya@gmail.com', '9876543211', '2005-02-15', 2),
(103, 'Rahul', 'rahul@gmail.com', '9876543212', '2004-06-20', 1);

INSERT INTO Company VALUES
(1, 'Google', 'Bangalore'),
(2, 'Microsoft', 'Hyderabad');

INSERT INTO Job VALUES
(201, 1, 'Software Developer', 1200000),
(202, 2, 'Data Analyst', 900000);

INSERT INTO Application VALUES
(1, 101, 201, CURRENT_DATE, 'Applied'),
(2, 102, 202, CURRENT_DATE, 'Selected'),
(3, 103, 201, CURRENT_DATE, 'Applied');

INSERT INTO Interview VALUES
(301, 1, CURRENT_DATE, 'Pending'),
(302, 2, CURRENT_DATE, 'Passed');

SELECT * FROM Department;
SELECT * FROM Student;
SELECT * FROM Company;
SELECT * FROM Job;
SELECT * FROM Application;
SELECT * FROM Interview;

-- Student applications with company details

SELECT
    Student.Student_Name,
    Company.Company_Name,
    Job.Job_Title,
    Application.Status
FROM Application
JOIN Student
ON Application.Student_ID = Student.Student_ID
JOIN Job
ON Application.Job_ID = Job.Job_ID
JOIN Company
ON Job.Company_ID = Company.Company_ID;
