```sql
/*
============================================================
Name       : Sunidhi Chauhan
ERP ID     : RU-25-11491
Unit       : 4
Question   : 4.1
Title      : Functional Dependency & Candidate-Key Analyzer
DBMS       : PostgreSQL
============================================================

QUESTION:
Demonstrate functional dependencies and identify candidate
keys in a relation. Create a Student_Course relation and
analyze its functional dependencies, super keys, candidate
keys and primary key.

THEORY:

Functional Dependency:
If attribute A uniquely determines attribute B, it is
represented as A -> B.

Super Key:
A set of one or more attributes that uniquely identifies
each row in a relation.

Candidate Key:
A minimal super key.

Primary Key:
The candidate key selected to identify records uniquely.

============================================================
*/

-- STEP 1: CREATE SCHEMA

CREATE SCHEMA IF NOT EXISTS fd_analysis;

SET search_path TO fd_analysis;

-- STEP 2: CREATE STUDENT TABLE

CREATE TABLE Student (
    Student_ID INT PRIMARY KEY,
    Student_Name VARCHAR(100) NOT NULL,
    Email VARCHAR(100) UNIQUE NOT NULL,
    Department VARCHAR(50)
);

-- STEP 3: CREATE COURSE TABLE

CREATE TABLE Course (
    Course_ID INT PRIMARY KEY,
    Course_Name VARCHAR(100) NOT NULL,
    Credits INT CHECK (Credits > 0)
);

-- STEP 4: CREATE ENROLLMENT TABLE

CREATE TABLE Enrollment (
    Student_ID INT,
    Course_ID INT,
    Semester INT CHECK (Semester > 0),
    Grade VARCHAR(5),

    PRIMARY KEY (Student_ID, Course_ID),

    FOREIGN KEY (Student_ID)
        REFERENCES Student(Student_ID),

    FOREIGN KEY (Course_ID)
        REFERENCES Course(Course_ID)
);

-- STEP 5: INSERT STUDENT DATA

INSERT INTO Student VALUES
(101, 'Aman Kumar', 'aman@gmail.com', 'CSE'),
(102, 'Riya Sharma', 'riya@gmail.com', 'IT'),
(103, 'Rahul Verma', 'rahul@gmail.com', 'CSE'),
(104, 'Priya Singh', 'priya@gmail.com', 'ECE');

-- STEP 6: INSERT COURSE DATA

INSERT INTO Course VALUES
(201, 'DBMS', 4),
(202, 'Python', 3),
(203, 'Computer Networks', 4);

-- STEP 7: INSERT ENROLLMENT DATA

INSERT INTO Enrollment VALUES
(101, 201, 3, 'A'),
(101, 202, 3, 'B'),
(102, 201, 3, 'A'),
(103, 203, 3, 'B'),
(104, 202, 3, 'A');

-- STEP 8: DISPLAY TABLES

SELECT * FROM Student;
SELECT * FROM Course;
SELECT * FROM Enrollment;

/*
============================================================
FUNCTIONAL DEPENDENCIES

STUDENT RELATION:
Student_ID -> Student_Name, Email, Department
Email -> Student_ID, Student_Name, Department

COURSE RELATION:
Course_ID -> Course_Name, Credits

ENROLLMENT RELATION:
(Student_ID, Course_ID) -> Semester, Grade

CANDIDATE KEYS:

Student:
1. Student_ID
2. Email

Course:
1. Course_ID

Enrollment:
1. (Student_ID, Course_ID)

PRIMARY KEYS:

Student       : Student_ID
Course        : Course_ID
Enrollment    : Student_ID + Course_ID

============================================================
*/

-- STEP 9: FIND DUPLICATE EMAILS

SELECT
    Email,
    COUNT(*) AS Total
FROM Student
GROUP BY Email
HAVING COUNT(*) > 1;

-- STEP 10: FIND UNIQUE STUDENT IDENTIFIERS

SELECT DISTINCT Student_ID
FROM Student;

-- STEP 11: DISPLAY STUDENT AND COURSE DETAILS

SELECT
    Student.Student_ID,
    Student.Student_Name,
    Course.Course_Name,
    Enrollment.Semester,
    Enrollment.Grade
FROM Enrollment
INNER JOIN Student
    ON Enrollment.Student_ID = Student.Student_ID
INNER JOIN Course
    ON Enrollment.Course_ID = Course.Course_ID;

-- STEP 12: VERIFY PRIMARY AND UNIQUE CONSTRAINTS

SELECT
    table_name,
    constraint_name,
    constraint_type
FROM information_schema.table_constraints
WHERE table_schema = 'fd_analysis';

-- STEP 13: VERIFY TABLE RECORD COUNTS

SELECT COUNT(*) AS Total_Students FROM Student;
SELECT COUNT(*) AS Total_Courses FROM Course;
SELECT COUNT(*) AS Total_Enrollments FROM Enrollment;

/*
============================================================
EXPECTED RECORD COUNTS

Student       : 4
Course        : 3
Enrollment    : 5

EXPECTED DUPLICATE EMAIL RESULT:
No records.

============================================================
END OF UNIT 4 - QUESTION 4.1
============================================================
*/
```
