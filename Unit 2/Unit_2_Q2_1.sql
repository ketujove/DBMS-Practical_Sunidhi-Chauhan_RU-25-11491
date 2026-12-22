```sql
/*
Name: Sunidhi Chauhan
ERP ID: RU-25-11491
Unit: 2
Question: Q2.1
Title: ER Model for Campus Placement System

QUESTION:
Design an Entity Relationship (ER) Model for a Campus Placement
System. Identify entities, attributes, relationships, cardinality
and participation constraints.

REQUIREMENTS:
1. Identify entities and their attributes.
2. Identify primary keys.
3. Identify relationships and cardinalities.
4. Represent the ER diagram.
5. Convert the ER model into relational tables.
6. Implement the database using PostgreSQL.
*/


-- ============================================
-- PART 1: ENTITY IDENTIFICATION
-- ============================================

/*
1. Student
   student_id (PK)
   student_name
   email
   phone
   date_of_birth
   department_id (FK)

2. Department
   department_id (PK)
   department_name

3. Company
   company_id (PK)
   company_name
   location

4. Job
   job_id (PK)
   company_id (FK)
   job_role
   package
   eligibility_cgpa

5. Application
   application_id (PK)
   student_id (FK)
   job_id (FK)
   application_date
   application_status

6. Interview
   interview_id (PK)
   application_id (FK)
   interview_date
   interview_round
   result
*/


-- ============================================
-- PART 2: ER RELATIONSHIPS AND CARDINALITY
-- ============================================

/*
1. Department - Student:
   One-to-Many (1:M)

2. Company - Job:
   One-to-Many (1:M)

3. Student - Job:
   Many-to-Many (M:N)
   Resolved through Application.

4. Application - Interview:
   One-to-Many (1:M)

ER DIAGRAM:

Department (1) -------- (M) Student

Company (1) ------------ (M) Job

Student (1) ------------ (M) Application
Job (1) ---------------- (M) Application

Application (1) -------- (M) Interview


PARTICIPATION CONSTRAINTS:

- Every student must belong to a department.
- Every job must belong to a company.
- Every application must belong to a student and a job.
- An application may have zero or more interviews.
*/


-- ============================================
-- PART 3: ATTRIBUTE TYPES
-- ============================================

/*
1. Simple Attribute:
   student_name

2. Key Attribute:
   student_id

3. Composite Attribute:
   Full name can be divided into first_name and last_name.

4. Multivalued Attribute:
   A student may have multiple skills.

5. Derived Attribute:
   Age can be calculated from date_of_birth.
*/


-- ============================================
-- PART 4: CREATE DATABASE SCHEMA
-- ============================================

CREATE SCHEMA IF NOT EXISTS campus_placement;

SET search_path TO campus_placement;


-- ============================================
-- PART 5: CREATE TABLES
-- ============================================

CREATE TABLE Department (
    department_id INT PRIMARY KEY,
    department_name VARCHAR(100) UNIQUE NOT NULL
);


CREATE TABLE Student (
    student_id INT PRIMARY KEY,
    student_name VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    phone VARCHAR(15),
    date_of_birth DATE,
    department_id INT NOT NULL,

    FOREIGN KEY (department_id)
        REFERENCES Department(department_id)
);


-- Separate table for multivalued Student Skills

CREATE TABLE Student_Skill (
    student_id INT,
    skill_name VARCHAR(50),

    PRIMARY KEY (student_id, skill_name),

    FOREIGN KEY (student_id)
        REFERENCES Student(student_id)
);


CREATE TABLE Company (
    company_id INT PRIMARY KEY,
    company_name VARCHAR(100) NOT NULL,
    location VARCHAR(100)
);


CREATE TABLE Job (
    job_id INT PRIMARY KEY,
    company_id INT NOT NULL,
    job_role VARCHAR(100) NOT NULL,
    package DECIMAL(10,2) CHECK (package > 0),
    eligibility_cgpa DECIMAL(3,2)
        CHECK (eligibility_cgpa BETWEEN 0 AND 10),

    FOREIGN KEY (company_id)
        REFERENCES Company(company_id)
);


CREATE TABLE Application (
    application_id INT PRIMARY KEY,
    student_id INT NOT NULL,
    job_id INT NOT NULL,
    application_date DATE DEFAULT CURRENT_DATE,
    application_status VARCHAR(20)
        DEFAULT 'Applied'
        CHECK (
            application_status IN
            ('Applied', 'Shortlisted', 'Rejected', 'Selected')
        ),

    UNIQUE (student_id, job_id),

    FOREIGN KEY (student_id)
        REFERENCES Student(student_id),

    FOREIGN KEY (job_id)
        REFERENCES Job(job_id)
);


CREATE TABLE Interview (
    interview_id INT PRIMARY KEY,
    application_id INT NOT NULL,
    interview_date DATE,
    interview_round VARCHAR(50),
    result VARCHAR(20)
        CHECK (result IN ('Pending', 'Passed', 'Failed')),

    FOREIGN KEY (application_id)
        REFERENCES Application(application_id)
);


-- ============================================
-- PART 6: INSERT SAMPLE DATA
-- ============================================

INSERT INTO Department VALUES
(1, 'Computer Science'),
(2, 'Information Technology'),
(3, 'Electronics');


INSERT INTO Student VALUES
(101, 'Aman', 'aman@gmail.com', '9876543210', '2005-05-10', 1),
(102, 'Riya', 'riya@gmail.com', '9876543211', '2005-08-15', 1),
(103, 'Rahul', 'rahul@gmail.com', '9876543212', '2004-11-20', 2),
(104, 'Priya', 'priya@gmail.com', '9876543213', '2005-02-12', 3);


INSERT INTO Student_Skill VALUES
(101, 'Java'),
(101, 'SQL'),
(102, 'Python'),
(102, 'Communication'),
(103, 'C++'),
(104, 'Python');


INSERT INTO Company VALUES
(201, 'Google', 'Bangalore'),
(202, 'Microsoft', 'Hyderabad'),
(203, 'Infosys', 'Pune');


INSERT INTO Job VALUES
(301, 201, 'Software Engineer', 1200000, 8.00),
(302, 202, 'Data Analyst', 900000, 7.50),
(303, 203, 'System Engineer', 600000, 6.50);


INSERT INTO Application VALUES
(401, 101, 301, '2026-12-10', 'Shortlisted'),
(402, 102, 302, '2026-12-11', 'Applied'),
(403, 103, 303, '2026-12-12', 'Selected'),
(404, 101, 302, '2026-12-13', 'Applied');


INSERT INTO Interview VALUES
(501, 401, '2026-12-15', 'Technical Round', 'Passed'),
(502, 401, '2026-12-17', 'HR Round', 'Pending'),
(503, 403, '2026-12-18', 'Technical Round', 'Passed');


-- ============================================
-- PART 7: VERIFICATION QUERIES
-- ============================================

SELECT * FROM Department;

SELECT * FROM Student;

SELECT * FROM Student_Skill;

SELECT * FROM Company;

SELECT * FROM Job;

SELECT * FROM Application;

SELECT * FROM Interview;


-- ============================================
-- PART 8: STUDENT PLACEMENT DETAILS
-- ============================================

SELECT
    s.student_name,
    c.company_name,
    j.job_role,
    j.package,
    a.application_status
FROM Application a
JOIN Student s
ON a.student_id = s.student_id
JOIN Job j
ON a.job_id = j.job_id
JOIN Company c
ON j.company_id = c.company_id;


-- ============================================
-- PART 9: INTERVIEW DETAILS
-- ============================================

SELECT
    s.student_name,
    c.company_name,
    i.interview_round,
    i.interview_date,
    i.result
FROM Interview i
JOIN Application a
ON i.application_id = a.application_id
JOIN Student s
ON a.student_id = s.student_id
JOIN Job j
ON a.job_id = j.job_id
JOIN Company c
ON j.company_id = c.company_id;


-- ============================================
-- PART 10: STUDENT SKILLS
-- ============================================

SELECT
    s.student_name,
    ss.skill_name
FROM Student s
JOIN Student_Skill ss
ON s.student_id = ss.student_id;


-- ============================================
-- EXPECTED RECORD COUNT
-- ============================================

/*
Department: 3
Student: 4
Student_Skill: 6
Company: 3
Job: 3
Application: 4
Interview: 3
*/
```
