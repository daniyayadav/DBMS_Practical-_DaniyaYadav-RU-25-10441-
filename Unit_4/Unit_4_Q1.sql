
-- Name: Daniya Yadav
-- Roll Number: RU-25-10441
-- Unit: 4
-- Question: 4.1
-- Practical: Functional Dependency and Candidate Key

CREATE TABLE UNIVERSITY_RECORD (
    Student_ID INT,
    Student_Name VARCHAR(100),
    Dept_ID INT,
    Dept_Name VARCHAR(100),
    Course_ID INT,
    Course_Name VARCHAR(100),
    Faculty_ID INT,
    Faculty_Name VARCHAR(100),
    Grade VARCHAR(2),
    PRIMARY KEY (Student_ID, Course_ID)
);

INSERT INTO UNIVERSITY_RECORD VALUES
(1, 'Aman', 10, 'CSE', 101, 'DBMS', 201, 'Dr Sharma', 'A'),
(1, 'Aman', 10, 'CSE', 102, 'Java', 202, 'Dr Verma', 'B'),
(2, 'Riya', 20, 'IT', 103, 'Python', 203, 'Dr Gupta', 'A'),
(3, 'Rahul', 10, 'CSE', 101, 'DBMS', 201, 'Dr Sharma', 'B');

SELECT * FROM UNIVERSITY_RECORD;

-- Find student details

SELECT DISTINCT Student_ID, Student_Name
FROM UNIVERSITY_RECORD;

-- Find course details

SELECT DISTINCT Course_ID, Course_Name
FROM UNIVERSITY_RECORD;

-- Find faculty details

SELECT DISTINCT Faculty_ID, Faculty_Name
FROM UNIVERSITY_RECORD;

-- Find grades

SELECT Student_ID, Course_ID, Grade
FROM UNIVERSITY_RECORD;
