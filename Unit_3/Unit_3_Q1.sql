
-- Name: Daniya Yadav
-- Roll Number: RU-25-10441
-- Unit: 3
-- Question: 3.1
-- Practical: Academic Records

CREATE DATABASE academic_db;

CREATE TABLE Department (
    Dept_ID INT PRIMARY KEY,
    Dept_Name VARCHAR(100) UNIQUE NOT NULL
);

CREATE TABLE Student (
    Student_ID INT PRIMARY KEY,
    Student_Name VARCHAR(100) NOT NULL,
    Email VARCHAR(100) UNIQUE,
    Age INT CHECK (Age >= 17),
    Dept_ID INT REFERENCES Department(Dept_ID)
);

CREATE TABLE Faculty (
    Faculty_ID INT PRIMARY KEY,
    Faculty_Name VARCHAR(100),
    Dept_ID INT REFERENCES Department(Dept_ID)
);

CREATE TABLE Course (
    Course_ID INT PRIMARY KEY,
    Course_Name VARCHAR(100),
    Faculty_ID INT REFERENCES Faculty(Faculty_ID)
);

CREATE TABLE Enrollment (
    Enrollment_ID INT PRIMARY KEY,
    Student_ID INT REFERENCES Student(Student_ID),
    Course_ID INT REFERENCES Course(Course_ID),
    Grade VARCHAR(2)
);

INSERT INTO Department VALUES
(1, 'CSE'),
(2, 'IT'),
(3, 'ECE');

INSERT INTO Student VALUES
(101, 'Aman', 'aman@gmail.com', 20, 1),
(102, 'Riya', 'riya@gmail.com', 19, 2),
(103, 'Rahul', 'rahul@gmail.com', 21, 1),
(104, 'Priya', 'priya@gmail.com', 20, 3),
(105, 'Karan', 'karan@gmail.com', 22, 1),
(106, 'Neha', 'neha@gmail.com', 19, 2),
(107, 'Arjun', 'arjun@gmail.com', 21, 3),
(108, 'Sneha', 'sneha@gmail.com', 20, 2);

INSERT INTO Faculty VALUES
(201, 'Dr. Sharma', 1),
(202, 'Dr. Verma', 2),
(203, 'Dr. Gupta', 3),
(204, 'Dr. Singh', 1);

INSERT INTO Course VALUES
(301, 'DBMS', 201),
(302, 'Java', 204),
(303, 'Networking', 202),
(304, 'Electronics', 203),
(305, 'Python', 201),
(306, 'Operating Systems', 202);

INSERT INTO Enrollment VALUES
(1, 101, 301, 'A'),
(2, 102, 303, 'B'),
(3, 103, 302, 'A'),
(4, 104, 304, 'B'),
(5, 105, 305, 'A'),
(6, 106, 306, 'B'),
(7, 107, 304, 'A'),
(8, 108, 303, 'A'),
(9, 101, 302, 'B'),
(10, 102, 306, 'A'),
(11, 103, 301, 'A'),
(12, 105, 302, 'B');

-- ALTER operation

ALTER TABLE Student
ADD COLUMN City VARCHAR(50);

UPDATE Student
SET City = 'Bhopal'
WHERE Student_ID = 101;

-- UPDATE operation

UPDATE Student
SET Age = 22
WHERE Student_ID = 101;

-- DELETE operation

DELETE FROM Enrollment
WHERE Enrollment_ID = 12;

-- Display data

SELECT * FROM Department;
SELECT * FROM Student;
SELECT * FROM Faculty;
SELECT * FROM Course;
SELECT * FROM Enrollment;

-- Demonstrate constraint

INSERT INTO Student VALUES
(109, 'Test', 'aman@gmail.com', 18, 1, 'Bhopal');
