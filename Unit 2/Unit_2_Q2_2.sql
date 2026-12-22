```sql
/*
Name: Sunidhi Chauhan
ERP ID: RU-25-11491
Unit: 2
Question: Q2.2

Title: Relational Model, Keys and Integrity Constraints

QUESTION:
Design a relational database model for an Online Examination
System. Identify primary keys, candidate keys, foreign keys
and integrity constraints. Implement the relational model
using PostgreSQL.

REQUIREMENTS:
1. Identify relations and attributes.
2. Identify primary and candidate keys.
3. Identify foreign keys.
4. Implement entity integrity.
5. Implement referential integrity.
6. Implement domain constraints.
7. Demonstrate invalid operations.
*/


-- ============================================
-- PART 1: RELATIONAL MODEL
-- ============================================

/*
1. Student
   Student_ID (PK)
   Student_Name
   Email (Candidate Key)

2. Subject
   Subject_ID (PK)
   Subject_Name

3. Exam
   Exam_ID (PK)
   Subject_ID (FK)
   Exam_Date
   Total_Marks

4. Question
   Question_ID (PK)
   Exam_ID (FK)
   Question_Text
   Marks

5. Student_Response
   Response_ID (PK)
   Student_ID (FK)
   Question_ID (FK)
   Answer
   Marks_Obtained
*/


-- ============================================
-- PART 2: TYPES OF KEYS
-- ============================================

/*
Primary Key:
Uniquely identifies each record in a table.

Candidate Key:
A minimal attribute or combination of attributes
that can uniquely identify a record.

Foreign Key:
An attribute that references the primary key
of another table.

Alternate Key:
A candidate key that is not selected as the primary key.

Example:

Student Table:

student_id = Primary Key
email = Candidate Key and Alternate Key
*/


-- ============================================
-- PART 3: INTEGRITY CONSTRAINTS
-- ============================================

/*
1. Entity Integrity:
   Primary key cannot contain NULL values.

2. Referential Integrity:
   Foreign key must reference an existing record.

3. Domain Integrity:
   Values must satisfy specified data types and conditions.

4. UNIQUE Constraint:
   Prevents duplicate values.

5. NOT NULL Constraint:
   Prevents NULL values.
*/


-- ============================================
-- PART 4: CREATE DATABASE SCHEMA
-- ============================================

CREATE SCHEMA IF NOT EXISTS online_exam;

SET search_path TO online_exam;


-- ============================================
-- PART 5: CREATE STUDENT TABLE
-- ============================================

CREATE TABLE Student (
    student_id INT PRIMARY KEY,
    student_name VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL
);


-- ============================================
-- PART 6: CREATE SUBJECT TABLE
-- ============================================

CREATE TABLE Subject (
    subject_id INT PRIMARY KEY,
    subject_name VARCHAR(100) UNIQUE NOT NULL
);


-- ============================================
-- PART 7: CREATE EXAM TABLE
-- ============================================

CREATE TABLE Exam (
    exam_id INT PRIMARY KEY,
    subject_id INT NOT NULL,
    exam_date DATE NOT NULL,
    total_marks INT CHECK (total_marks > 0),

    FOREIGN KEY (subject_id)
        REFERENCES Subject(subject_id)
);


-- ============================================
-- PART 8: CREATE QUESTION TABLE
-- ============================================

CREATE TABLE Question (
    question_id INT PRIMARY KEY,
    exam_id INT NOT NULL,
    question_text VARCHAR(500) NOT NULL,
    marks INT CHECK (marks > 0),

    FOREIGN KEY (exam_id)
        REFERENCES Exam(exam_id)
);


-- ============================================
-- PART 9: CREATE STUDENT RESPONSE TABLE
-- ============================================

CREATE TABLE Student_Response (
    response_id INT PRIMARY KEY,
    student_id INT NOT NULL,
    question_id INT NOT NULL,
    answer TEXT,
    marks_obtained INT DEFAULT 0
        CHECK (marks_obtained >= 0),

    UNIQUE (student_id, question_id),

    FOREIGN KEY (student_id)
        REFERENCES Student(student_id),

    FOREIGN KEY (question_id)
        REFERENCES Question(question_id)
);


-- ============================================
-- PART 10: INSERT SAMPLE DATA
-- ============================================

INSERT INTO Student VALUES
(101, 'Aman', 'aman@gmail.com'),
(102, 'Riya', 'riya@gmail.com'),
(103, 'Rahul', 'rahul@gmail.com');


INSERT INTO Subject VALUES
(201, 'Database Management System'),
(202, 'Data Structures'),
(203, 'Python Programming');


INSERT INTO Exam VALUES
(301, 201, '2026-12-20', 100),
(302, 202, '2026-12-21', 100),
(303, 203, '2026-12-22', 100);


INSERT INTO Question VALUES
(401, 301, 'What is a Primary Key?', 5),
(402, 301, 'Explain Foreign Key.', 5),
(403, 302, 'What is a Stack?', 5),
(404, 302, 'Explain Binary Search.', 10),
(405, 303, 'What is Python?', 5);


INSERT INTO Student_Response VALUES
(501, 101, 401, 'A key that uniquely identifies a record.', 5),
(502, 101, 402, 'A key that references another table.', 4),
(503, 102, 403, 'Stack follows LIFO principle.', 5),
(504, 103, 405, 'Python is a programming language.', 5);


-- ============================================
-- PART 11: VERIFY TABLE DATA
-- ============================================

SELECT * FROM Student;

SELECT * FROM Subject;

SELECT * FROM Exam;

SELECT * FROM Question;

SELECT * FROM Student_Response;


-- ============================================
-- PART 12: DEMONSTRATE CANDIDATE KEYS
-- ============================================

/*
Student Table:

Candidate Keys:
1. student_id
2. email

Primary Key:
student_id

Alternate Key:
email

Both student_id and email uniquely identify a student.
*/


-- ============================================
-- PART 13: ENTITY INTEGRITY
-- ============================================

/*
The following query will fail because
student_id is a PRIMARY KEY and cannot be NULL.

EXPECTED ERROR:

INSERT INTO Student
VALUES (NULL, 'Test Student', 'test@gmail.com');
*/


-- ============================================
-- PART 14: REFERENTIAL INTEGRITY
-- ============================================

/*
The following query will fail because
subject_id 999 does not exist in Subject table.

EXPECTED ERROR:

INSERT INTO Exam
VALUES (999, 999, '2026-12-25', 100);
*/


-- ============================================
-- PART 15: DOMAIN INTEGRITY
-- ============================================

/*
The following query will fail because
total_marks must be greater than zero.

EXPECTED ERROR:

INSERT INTO Exam
VALUES (999, 201, '2026-12-25', -10);
*/


-- ============================================
-- PART 16: STUDENT EXAM REPORT
-- ============================================

SELECT
    s.student_name,
    sub.subject_name,
    e.exam_date,
    q.question_text,
    sr.answer,
    sr.marks_obtained
FROM Student_Response sr
JOIN Student s
ON sr.student_id = s.student_id
JOIN Question q
ON sr.question_id = q.question_id
JOIN Exam e
ON q.exam_id = e.exam_id
JOIN Subject sub
ON e.subject_id = sub.subject_id;


-- ============================================
-- PART 17: TOTAL MARKS OBTAINED
-- ============================================

SELECT
    s.student_name,
    SUM(sr.marks_obtained) AS total_marks_obtained
FROM Student_Response sr
JOIN Student s
ON sr.student_id = s.student_id
GROUP BY s.student_id, s.student_name;


-- ============================================
-- EXPECTED RECORD COUNT
-- ============================================

/*
Student: 3
Subject: 3
Exam: 3
Question: 5
Student_Response: 4
*/
```
