```sql
/*
============================================================
Name       : Sunidhi Chauhan
ERP ID     : RU-25-11491
Unit       : 4
Question   : 4.2
Title      : Normalization Case Study - 1NF to BCNF
DBMS       : PostgreSQL
============================================================

QUESTION:
Demonstrate normalization of a Student Course Enrollment
relation from First Normal Form (1NF) to Boyce-Codd
Normal Form (BCNF).

Identify functional dependencies, candidate keys,
partial dependencies and transitive dependencies.
Decompose the relation into smaller relations to reduce
data redundancy and avoid insertion, deletion and
update anomalies.

============================================================
THEORY:

1NF:
A relation is in 1NF if all attributes contain atomic values.

2NF:
A relation is in 2NF if it is in 1NF and has no partial
dependency on a candidate key.

3NF:
A relation is in 3NF if it is in 2NF and has no transitive
dependency of non-prime attributes on candidate keys.

BCNF:
A relation is in BCNF if every determinant is a candidate
key or super key.

============================================================
*/

-- STEP 1: CREATE SCHEMA

CREATE SCHEMA IF NOT EXISTS normalization_case;

SET search_path TO normalization_case;

-- STEP 2: CREATE 1NF TABLE

CREATE TABLE Student_Course_1NF (
    Student_ID INT,
    Student_Name VARCHAR(100),
    Course_ID INT,
    Course_Name VARCHAR(100),
    Instructor VARCHAR(100),
    Instructor_Office VARCHAR(100),
    Grade VARCHAR(5),

    PRIMARY KEY (Student_ID, Course_ID)
);

-- STEP 3: INSERT SAMPLE RECORDS

INSERT INTO Student_Course_1NF VALUES
(101, 'Aman Kumar', 201, 'DBMS', 'Dr. Sharma', 'Room 101', 'A'),
(101, 'Aman Kumar', 202, 'Python', 'Dr. Verma', 'Room 102', 'B'),
(102, 'Riya Sharma', 201, 'DBMS', 'Dr. Sharma', 'Room 101', 'A'),
(103, 'Rahul Verma', 203, 'Java', 'Dr. Singh', 'Room 103', 'B'),
(104, 'Priya Singh', 202, 'Python', 'Dr. Verma', 'Room 102', 'A');

-- STEP 4: DISPLAY 1NF TABLE

SELECT * FROM Student_Course_1NF;

/*
FUNCTIONAL DEPENDENCIES:

Student_ID -> Student_Name

Course_ID -> Course_Name, Instructor

Instructor -> Instructor_Office

(Student_ID, Course_ID) -> Grade

CANDIDATE KEY:
(Student_ID, Course_ID)

PARTIAL DEPENDENCIES:
Student_ID -> Student_Name
Course_ID -> Course_Name, Instructor

TRANSITIVE DEPENDENCY:
Course_ID -> Instructor -> Instructor_Office

============================================================
*/

-- STEP 5: CONVERT INTO 2NF
-- Remove partial dependencies by separating Student
-- and Course information.

CREATE TABLE Student_2NF (
    Student_ID INT PRIMARY KEY,
    Student_Name VARCHAR(100) NOT NULL
);

CREATE TABLE Course_2NF (
    Course_ID INT PRIMARY KEY,
    Course_Name VARCHAR(100) NOT NULL,
    Instructor VARCHAR(100) NOT NULL,
    Instructor_Office VARCHAR(100)
);

CREATE TABLE Enrollment_2NF (
    Student_ID INT,
    Course_ID INT,
    Grade VARCHAR(5),

    PRIMARY KEY (Student_ID, Course_ID),

    FOREIGN KEY (Student_ID)
        REFERENCES Student_2NF(Student_ID),

    FOREIGN KEY (Course_ID)
        REFERENCES Course_2NF(Course_ID)
);

-- INSERT STUDENT DATA

INSERT INTO Student_2NF
SELECT DISTINCT Student_ID, Student_Name
FROM Student_Course_1NF;

-- INSERT COURSE DATA

INSERT INTO Course_2NF
SELECT DISTINCT
    Course_ID,
    Course_Name,
    Instructor,
    Instructor_Office
FROM Student_Course_1NF;

-- INSERT ENROLLMENT DATA

INSERT INTO Enrollment_2NF
SELECT Student_ID, Course_ID, Grade
FROM Student_Course_1NF;

-- DISPLAY 2NF TABLES

SELECT * FROM Student_2NF;
SELECT * FROM Course_2NF;
SELECT * FROM Enrollment_2NF;

/*
============================================================
2NF RESULT:

Partial dependencies have been removed.

However, the following transitive dependency still exists:

Course_ID -> Instructor -> Instructor_Office

Therefore, Course_2NF is not in 3NF.

============================================================
*/

-- STEP 6: CONVERT INTO 3NF
-- Remove transitive dependency by separating Instructor.

CREATE TABLE Instructor_3NF (
    Instructor_ID INT PRIMARY KEY,
    Instructor_Name VARCHAR(100) UNIQUE NOT NULL,
    Instructor_Office VARCHAR(100)
);

CREATE TABLE Course_3NF (
    Course_ID INT PRIMARY KEY,
    Course_Name VARCHAR(100) NOT NULL,
    Instructor_ID INT,

    FOREIGN KEY (Instructor_ID)
        REFERENCES Instructor_3NF(Instructor_ID)
);

CREATE TABLE Student_3NF (
    Student_ID INT PRIMARY KEY,
    Student_Name VARCHAR(100) NOT NULL
);

CREATE TABLE Enrollment_3NF (
    Student_ID INT,
    Course_ID INT,
    Grade VARCHAR(5),

    PRIMARY KEY (Student_ID, Course_ID),

    FOREIGN KEY (Student_ID)
        REFERENCES Student_3NF(Student_ID),

    FOREIGN KEY (Course_ID)
        REFERENCES Course_3NF(Course_ID)
);

-- INSERT INSTRUCTOR RECORDS

INSERT INTO Instructor_3NF VALUES
(1, 'Dr. Sharma', 'Room 101'),
(2, 'Dr. Verma', 'Room 102'),
(3, 'Dr. Singh', 'Room 103');

-- INSERT COURSE RECORDS

INSERT INTO Course_3NF VALUES
(201, 'DBMS', 1),
(202, 'Python', 2),
(203, 'Java', 3);

-- INSERT STUDENT RECORDS

INSERT INTO Student_3NF
SELECT * FROM Student_2NF;

-- INSERT ENROLLMENT RECORDS

INSERT INTO Enrollment_3NF
SELECT * FROM Enrollment_2NF;

-- DISPLAY 3NF TABLES

SELECT * FROM Instructor_3NF;
SELECT * FROM Course_3NF;
SELECT * FROM Student_3NF;
SELECT * FROM Enrollment_3NF;

/*
============================================================
3NF RESULT:

The transitive dependency has been removed.

Instructor_ID -> Instructor_Name, Instructor_Office

Course_ID -> Course_Name, Instructor_ID

Student_ID -> Student_Name

(Student_ID, Course_ID) -> Grade

============================================================
*/

-- STEP 7: VERIFY BCNF
-- Every determinant in these relations is a candidate key.

-- Instructor relation:
-- Instructor_ID is the primary key.
-- Instructor_Name is UNIQUE.

-- Course relation:
-- Course_ID is the primary key.

-- Student relation:
-- Student_ID is the primary key.

-- Enrollment relation:
-- (Student_ID, Course_ID) is the composite primary key.

-- DISPLAY FINAL BCNF STRUCTURE

SELECT * FROM Student_3NF;
SELECT * FROM Instructor_3NF;
SELECT * FROM Course_3NF;
SELECT * FROM Enrollment_3NF;

-- STEP 8: DISPLAY COMPLETE ENROLLMENT REPORT

SELECT
    S.Student_ID,
    S.Student_Name,
    C.Course_Name,
    I.Instructor_Name,
    I.Instructor_Office,
    E.Grade
FROM Enrollment_3NF E
INNER JOIN Student_3NF S
    ON E.Student_ID = S.Student_ID
INNER JOIN Course_3NF C
    ON E.Course_ID = C.Course_ID
INNER JOIN Instructor_3NF I
    ON C.Instructor_ID = I.Instructor_ID;

-- STEP 9: COUNT FINAL RECORDS

SELECT COUNT(*) AS Total_Students
FROM Student_3NF;

SELECT COUNT(*) AS Total_Instructors
FROM Instructor_3NF;

SELECT COUNT(*) AS Total_Courses
FROM Course_3NF;

SELECT COUNT(*) AS Total_Enrollments
FROM Enrollment_3NF;

/*
============================================================
EXPECTED FINAL RECORD COUNTS:

Student       : 4
Instructor    : 3
Course        : 3
Enrollment    : 5

NORMALIZATION SUMMARY:

1NF  : Atomic values; no repeating groups.
2NF  : Partial dependencies removed.
3NF  : Transitive dependencies removed.
BCNF : Every determinant is a candidate key or super key.

NOTE:
The final decomposed relations satisfy BCNF for the
functional dependencies specified in this case study.

============================================================
END OF UNIT 4 - QUESTION 4.2
============================================================
*/
```
