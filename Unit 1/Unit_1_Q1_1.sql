
/*
=========================================================
Name: Sunidhi Chauhan
Roll Number: RU-25-11491
Unit Number: 1
Question Number: 1.1

Practical Title:
University Database Blueprint

QUESTION:
A university plans to replace spreadsheet-based student
records with a centralized DBMS.

Requirements:
1. Identify database users and their responsibilities
   and required data.
2. Draw a three-schema architecture representation
   (External, Conceptual and Internal levels).
3. Propose a logical schema for Student, Department,
   Course and Enrollment.
4. Explain logical and physical data independence
   with examples.

=========================================================
PART A: DATABASE USERS AND RESPONSIBILITIES

1. Database Administrator (DBA):
   - Manages the database.
   - Controls security and permissions.
   - Performs backup and recovery.

2. Faculty:
   - Views student information.
   - Accesses course and enrollment details.
   - Updates academic records where permitted.

3. Student:
   - Views personal information.
   - Checks enrolled courses.
   - Views grades.

4. Examination Cell:
   - Manages examination records.
   - Maintains student grades.
   - Generates examination reports.


=========================================================
PART B: THREE-SCHEMA ARCHITECTURE

                 USERS
                   |
          EXTERNAL LEVEL
       (Different User Views)
                   |
          CONCEPTUAL LEVEL
       (Complete Logical Schema)
                   |
           INTERNAL LEVEL
       (Physical Data Storage)
                   |
              DATABASE


EXPLANATION:

1. External Level:
   Different users see different views of the database.
   Example: Students can view their grades but cannot
   modify examination records.

2. Conceptual Level:
   Defines the complete logical structure of the database.
   Example: Student, Department, Course and Enrollment.

3. Internal Level:
   Defines how data is physically stored.
   Example: Files, indexes and storage blocks.


=========================================================
PART C: LOGICAL SCHEMA

Department(
    department_id PRIMARY KEY,
    department_name,
    building
)

Student(
    student_id PRIMARY KEY,
    student_name,
    email,
    department_id FOREIGN KEY
)

Course(
    course_id PRIMARY KEY,
    course_name,
    credits,
    department_id FOREIGN KEY
)

Enrollment(
    student_id FOREIGN KEY,
    course_id FOREIGN KEY,
    semester,
    grade,
    PRIMARY KEY(student_id, course_id, semester)
)


=========================================================
PART D: DATA INDEPENDENCE

1. Logical Data Independence:
   Changes in the conceptual schema should not affect
   external user views unnecessarily.

   Example:
   Adding a new column called phone_number to the
   Student table should not break an existing student
   portal view.

2. Physical Data Independence:
   Changes in physical storage should not affect the
   logical database structure.

   Example:
   Creating an index on student_id improves searching
   without changing the table structure.


=========================================================
PART E: SQL IMPLEMENTATION
=========================================================
*/

-- Create database schema
CREATE SCHEMA IF NOT EXISTS university_blueprint;

SET search_path TO university_blueprint;

-- 1. Department Table

CREATE TABLE Department (
    department_id INT PRIMARY KEY,
    department_name VARCHAR(100) NOT NULL UNIQUE,
    building VARCHAR(100)
);

-- 2. Student Table

CREATE TABLE Student (
    student_id INT PRIMARY KEY,
    student_name VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE,
    department_id INT,

    CONSTRAINT fk_student_department
    FOREIGN KEY (department_id)
    REFERENCES Department(department_id)
);

-- 3. Course Table

CREATE TABLE Course (
    course_id INT PRIMARY KEY,
    course_name VARCHAR(100) NOT NULL,
    credits INT CHECK (credits BETWEEN 1 AND 6),
    department_id INT,

    CONSTRAINT fk_course_department
    FOREIGN KEY (department_id)
    REFERENCES Department(department_id)
);

-- 4. Enrollment Table

CREATE TABLE Enrollment (
    student_id INT,
    course_id INT,
    semester VARCHAR(20),
    grade VARCHAR(2),

    PRIMARY KEY (student_id, course_id, semester),

    FOREIGN KEY (student_id)
    REFERENCES Student(student_id),

    FOREIGN KEY (course_id)
    REFERENCES Course(course_id),

    CHECK (grade IN ('A', 'B', 'C', 'D', 'F'))
);

-- Insert Department Records

INSERT INTO Department VALUES
(1, 'Computer Science', 'Block A'),
(2, 'Mechanical Engineering', 'Block B'),
(3, 'Electronics', 'Block C');

-- Insert Student Records

INSERT INTO Student VALUES
(101, 'Aarav Sharma', 'aarav@gmail.com', 1),
(102, 'Riya Verma', 'riya@gmail.com', 1),
(103, 'Rahul Singh', 'rahul@gmail.com', 2),
(104, 'Neha Gupta', 'neha@gmail.com', 3);

-- Insert Course Records

INSERT INTO Course VALUES
(201, 'Database Management System', 4, 1),
(202, 'Python Programming', 3, 1),
(203, 'Thermodynamics', 4, 2),
(204, 'Digital Electronics', 3, 3);

-- Insert Enrollment Records

INSERT INTO Enrollment VALUES
(101, 201, 'Semester 3', 'A'),
(101, 202, 'Semester 3', 'B'),
(102, 201, 'Semester 3', 'A'),
(102, 202, 'Semester 3', 'A'),
(103, 203, 'Semester 3', 'B'),
(104, 204, 'Semester 3', 'A');

-- Create an External View for Students

CREATE VIEW Student_Portal_View AS
SELECT
    s.student_id,
    s.student_name,
    c.course_name,
    e.semester,
    e.grade
FROM Student s
JOIN Enrollment e
    ON s.student_id = e.student_id
JOIN Course c
    ON e.course_id = c.course_id;

-- Create an External View for Examination Cell

CREATE VIEW Examination_View AS
SELECT
    s.student_id,
    s.student_name,
    c.course_name,
    e.grade
FROM Student s
JOIN Enrollment e
    ON s.student_id = e.student_id
JOIN Course c
    ON e.course_id = c.course_id;

-- Create Index for Physical Data Independence Example

CREATE INDEX idx_student_id
ON Student(student_id);

-- Add a new column to demonstrate logical changes

ALTER TABLE Student
ADD COLUMN phone_number VARCHAR(15);

-- Add a phone number to one student

UPDATE Student
SET phone_number = '9876543210'
WHERE student_id = 101;


/*
=========================================================
PART F: OUTPUT / VERIFICATION QUERIES
=========================================================
*/

-- Display all departments

SELECT * FROM Department;

-- Display all students

SELECT * FROM Student;

-- Display all courses

SELECT * FROM Course;

-- Display all enrollments

SELECT * FROM Enrollment;

-- Display Student Portal View

SELECT * FROM Student_Portal_View;

-- Display Examination View

SELECT * FROM Examination_View;

-- Display student names with department names

SELECT
    s.student_name,
    d.department_name
FROM Student s
JOIN Department d
ON s.department_id = d.department_id;
