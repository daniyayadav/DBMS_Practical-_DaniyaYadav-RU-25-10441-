
-- Name: Daniya Yadav
-- Roll Number:RU-24-10441
-- Unit: 1
-- Question: 1.1
-- Practical: University Database Blueprint

CREATE DATABASE university_db;

-- Connect to university_db before executing below.

CREATE TABLE Department (
    Dept_ID INT PRIMARY KEY,
    Dept_Name VARCHAR(100) NOT NULL UNIQUE
);

CREATE TABLE Student (
    Student_ID INT PRIMARY KEY,
    Student_Name VARCHAR(100) NOT NULL,
    Email VARCHAR(100) UNIQUE,
    Dept_ID INT REFERENCES Department(Dept_ID)
);

CREATE TABLE Course (
    Course_ID INT PRIMARY KEY,
    Course_Name VARCHAR(100) NOT NULL,
    Credits INT CHECK (Credits > 0),
    Dept_ID INT REFERENCES Department(Dept_ID)
);

CREATE TABLE Enrollment (
    Enrollment_ID INT PRIMARY KEY,
    Student_ID INT REFERENCES Student(Student_ID),
    Course_ID INT REFERENCES Course(Course_ID),
    Grade CHAR(2)
);

INSERT INTO Department VALUES
(1, 'Computer Science'),
(2, 'Information Technology'),
(3, 'Electronics');

INSERT INTO Student VALUES
(101, 'Aarav', 'aarav@gmail.com', 1),
(102, 'Riya', 'riya@gmail.com', 2),
(103, 'Rahul', 'rahul@gmail.com', 1);

INSERT INTO Course VALUES
(201, 'DBMS', 4, 1),
(202, 'Operating Systems', 4, 1),
(203, 'Networking', 3, 2);

INSERT INTO Enrollment VALUES
(1, 101, 201, 'A'),
(2, 102, 203, 'B'),
(3, 103, 202, 'A');

-- Display all records

SELECT * FROM Department;
SELECT * FROM Student;
SELECT * FROM Course;
SELECT * FROM Enrollment;

-- Student details with department

SELECT Student.Student_ID,
       Student.Student_Name,
       Department.Dept_Name
FROM Student
JOIN Department
ON Student.Dept_ID = Department.Dept_ID;
