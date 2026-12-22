
-- Name: Daniya Yadav
-- Roll Number: RU-25-10441
-- Unit: 2
-- Question: 2.2
-- Practical: Online Examination System

CREATE DATABASE examination_db;

CREATE TABLE Student (
    Student_ID INT PRIMARY KEY,
    Student_Name VARCHAR(100) NOT NULL,
    Email VARCHAR(100) UNIQUE
);

CREATE TABLE Subject (
    Subject_ID INT PRIMARY KEY,
    Subject_Name VARCHAR(100) NOT NULL UNIQUE
);

CREATE TABLE Exam (
    Exam_ID INT PRIMARY KEY,
    Subject_ID INT REFERENCES Subject(Subject_ID),
    Exam_Date DATE
);

CREATE TABLE Question (
    Question_ID INT PRIMARY KEY,
    Exam_ID INT REFERENCES Exam(Exam_ID),
    Question_Text TEXT NOT NULL,
    Marks INT CHECK (Marks > 0)
);

CREATE TABLE Student_Response (
    Response_ID INT PRIMARY KEY,
    Student_ID INT REFERENCES Student(Student_ID),
    Question_ID INT REFERENCES Question(Question_ID),
    Answer TEXT,
    UNIQUE(Student_ID, Question_ID)
);

INSERT INTO Student VALUES
(1, 'Aman', 'aman@gmail.com'),
(2, 'Riya', 'riya@gmail.com');

INSERT INTO Subject VALUES
(101, 'DBMS'),
(102, 'Java');

INSERT INTO Exam VALUES
(201, 101, '2026-12-20'),
(202, 102, '2026-12-21');

INSERT INTO Question VALUES
(301, 201, 'What is DBMS?', 5),
(302, 201, 'Define Primary Key.', 5),
(303, 202, 'What is OOP?', 5);

INSERT INTO Student_Response VALUES
(401, 1, 301, 'Database Management System'),
(402, 2, 302, 'Unique identifier');

SELECT * FROM Student;
SELECT * FROM Subject;
SELECT * FROM Exam;
SELECT * FROM Question;
SELECT * FROM Student_Response;

-- Invalid insert: Student does not exist

INSERT INTO Student_Response VALUES
(403, 999, 301, 'Invalid student');

-- Invalid update: Marks cannot be negative

UPDATE Question
SET Marks = -5
WHERE Question_ID = 301;
