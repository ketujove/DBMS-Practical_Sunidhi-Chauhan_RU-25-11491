```sql
/*
============================================================
Name       : Sunidhi Chauhan
ERP ID     : RU-25-11491
Unit       : 3
Question   : 3.1
Title      : Academic Records - DDL, DML & Constraints
DBMS       : PostgreSQL
============================================================

QUESTION:
Design an Academic Records Management System using SQL.
Create tables for Department, Student, Course and Enrollment.
Apply suitable integrity constraints and demonstrate DDL
and DML commands with sample records.

OBJECTIVES:
1. Create tables using CREATE command.
2. Modify table structure using ALTER command.
3. Insert records using INSERT command.
4. Retrieve records using SELECT command.
5. Modify records using UPDATE command.
6. Delete records using DELETE command.
7. Demonstrate PRIMARY KEY, FOREIGN KEY, UNIQUE,
   NOT NULL and CHECK constraints.
============================================================
*/

-- STEP 1: CREATE DATABASE
-- Run this command separately if required.
-- CREATE DATABASE academic_records;

-- STEP 2: CREATE SCHEMA

CREATE SCHEMA IF NOT EXISTS academic_records;

SET search_path TO academic_records;

-- STEP 3: CREATE DEPARTMENT TABLE

CREATE TABLE Department (
    Department_ID INT PRIMARY KEY,
    Department_Name VARCHAR(100) NOT NULL UNIQUE,
    HOD_Name VARCHAR(100)
);

-- STEP 4: CREATE STUDENT TABLE

CREATE TABLE Student (
    Student_ID INT PRIMARY KEY,
    Student_Name VARCHAR(100) NOT NULL,
    Email VARCHAR(100) UNIQUE NOT NULL,
    Age INT CHECK (Age >= 16),
    Gender VARCHAR(10),
    Department_ID INT,
    FOREIGN KEY (Department_ID)
        REFERENCES Department(Department_ID)
);

-- STEP 5: CREATE COURSE TABLE

CREATE TABLE Course (
    Course_ID INT PRIMARY KEY,
    Course_Name VARCHAR(100) NOT NULL,
    Credits INT CHECK (Credits BETWEEN 1 AND 6),
    Department_ID INT,
    FOREIGN KEY (Department_ID)
        REFERENCES Department(Department_ID)
);

-- STEP 6: CREATE ENROLLMENT TABLE

CREATE TABLE Enrollment (
    Enrollment_ID INT PRIMARY KEY,
    Student_ID INT,
    Course_ID INT,
    Enrollment_Date DATE DEFAULT CURRENT_DATE,
    Marks DECIMAL(5,2) CHECK (Marks BETWEEN 0 AND 100),

    FOREIGN KEY (Student_ID)
        REFERENCES Student(Student_ID),

    FOREIGN KEY (Course_ID)
        REFERENCES Course(Course_ID),

    UNIQUE (Student_ID, Course_ID)
);

-- STEP 7: INSERT DEPARTMENT RECORDS

INSERT INTO Department VALUES
(1, 'Computer Science', 'Dr. Sharma'),
(2, 'Information Technology', 'Dr. Verma'),
(3, 'Electronics', 'Dr. Singh');

-- STEP 8: INSERT STUDENT RECORDS

INSERT INTO Student VALUES
(101, 'Aman Kumar', 'aman@gmail.com', 20, 'Male', 1),
(102, 'Riya Sharma', 'riya@gmail.com', 21, 'Female', 2),
(103, 'Rahul Verma', 'rahul@gmail.com', 20, 'Male', 1),
(104, 'Priya Singh', 'priya@gmail.com', 22, 'Female', 3);

-- STEP 9: INSERT COURSE RECORDS

INSERT INTO Course VALUES
(201, 'Database Management System', 4, 1),
(202, 'Python Programming', 3, 1),
(203, 'Computer Networks', 4, 2),
(204, 'Digital Electronics', 3, 3);

-- STEP 10: INSERT ENROLLMENT RECORDS

INSERT INTO Enrollment
(Enrollment_ID, Student_ID, Course_ID, Enrollment_Date, Marks)
VALUES
(1, 101, 201, '2026-08-10', 85),
(2, 101, 202, '2026-08-11', 90),
(3, 102, 203, '2026-08-12', 78),
(4, 103, 201, '2026-08-13', 88),
(5, 104, 204, '2026-08-14', 92);

-- STEP 11: DISPLAY ALL RECORDS

SELECT * FROM Department;
SELECT * FROM Student;
SELECT * FROM Course;
SELECT * FROM Enrollment;

-- STEP 12: ALTER COMMAND
-- Add a phone number column to Student.

ALTER TABLE Student
ADD COLUMN Phone_Number VARCHAR(15);

-- Update phone numbers.

UPDATE Student
SET Phone_Number = '9876543210'
WHERE Student_ID = 101;

UPDATE Student
SET Phone_Number = '9876543211'
WHERE Student_ID = 102;

UPDATE Student
SET Phone_Number = '9876543212'
WHERE Student_ID = 103;

UPDATE Student
SET Phone_Number = '9876543213'
WHERE Student_ID = 104;

-- STEP 13: UPDATE COMMAND
-- Update marks of a student.

UPDATE Enrollment
SET Marks = 95
WHERE Enrollment_ID = 1;

-- STEP 14: DELETE COMMAND
-- Delete a particular enrollment record.

DELETE FROM Enrollment
WHERE Enrollment_ID = 5;

-- STEP 15: TRUNCATE COMMAND
-- Demonstration only. Do not execute unless you want
-- to remove ALL enrollment records.
-- TRUNCATE TABLE Enrollment;

-- STEP 16: DROP COMMAND
-- Demonstration only. Do not execute normally.
-- DROP TABLE Enrollment;

-- STEP 17: DISPLAY UPDATED STUDENT RECORDS

SELECT * FROM Student;

-- STEP 18: DISPLAY ENROLLMENT RECORDS

SELECT * FROM Enrollment;

-- STEP 19: JOIN QUERY
-- Display student names with their enrolled courses.

SELECT
    Student.Student_Name,
    Course.Course_Name,
    Enrollment.Marks
FROM Enrollment
INNER JOIN Student
    ON Enrollment.Student_ID = Student.Student_ID
INNER JOIN Course
    ON Enrollment.Course_ID = Course.Course_ID;

-- STEP 20: AGGREGATE QUERY
-- Calculate average marks of each course.

SELECT
    Course.Course_Name,
    AVG(Enrollment.Marks) AS Average_Marks
FROM Enrollment
INNER JOIN Course
    ON Enrollment.Course_ID = Course.Course_ID
GROUP BY Course.Course_Name;

-- STEP 21: COUNT RECORDS

SELECT COUNT(*) AS Total_Departments FROM Department;
SELECT COUNT(*) AS Total_Students FROM Student;
SELECT COUNT(*) AS Total_Courses FROM Course;
SELECT COUNT(*) AS Total_Enrollments FROM Enrollment;

-- STEP 22: VERIFY TABLE STRUCTURE

SELECT table_name
FROM information_schema.tables
WHERE table_schema = 'academic_records';

-- STEP 23: VERIFY CONSTRAINTS

SELECT
    table_name,
    constraint_name,
    constraint_type
FROM information_schema.table_constraints
WHERE table_schema = 'academic_records';
```

============================================================
EXPECTED FINAL RECORD COUNTS
============================================================

| Table | Records |
|---|---:|
| Department | 3 |
| Student | 4 |
| Course | 4 |
| Enrollment | 4 |

Note: DELETE command removes one enrollment record, so the final count is 4.
```
