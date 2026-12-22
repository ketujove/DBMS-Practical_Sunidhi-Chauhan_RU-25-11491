```sql
/*
============================================================
Name       : Sunidhi Chauhan
ERP ID     : RU-25-11491
Unit       : 5
Question   : 5.1
Title      : PL/pgSQL Stored Procedure & Function Toolkit
DBMS       : PostgreSQL
============================================================

QUESTION:

Create a Student Academic Management System using
PL/pgSQL stored procedures and functions.

Perform the following operations:
1. Create Student and Marks tables.
2. Create a stored procedure to insert student records.
3. Create a stored procedure to update student marks.
4. Create a function to calculate total marks.
5. Create a function to calculate average marks.
6. Create a function to determine student grades.
7. Execute and verify all procedures and functions.

============================================================
THEORY:

PL/pgSQL:
Procedural Language for PostgreSQL used to write
functions and procedures.

Stored Procedure:
A database program that performs a particular operation.
It is executed using CALL.

Function:
A database program that performs an operation and
returns a value. It is executed using SELECT.

============================================================
*/

-- STEP 1: CREATE SCHEMA

CREATE SCHEMA IF NOT EXISTS academic_toolkit;

SET search_path TO academic_toolkit;

-- STEP 2: CREATE STUDENT TABLE

CREATE TABLE Student (
    Student_ID INT PRIMARY KEY,
    Student_Name VARCHAR(100) NOT NULL,
    Department VARCHAR(50) NOT NULL,
    Email VARCHAR(100) UNIQUE NOT NULL
);

-- STEP 3: CREATE MARKS TABLE

CREATE TABLE Marks (
    Marks_ID INT PRIMARY KEY,
    Student_ID INT,
    Subject_Name VARCHAR(100) NOT NULL,
    Marks_Obtained DECIMAL(5,2)
        CHECK (Marks_Obtained BETWEEN 0 AND 100),

    FOREIGN KEY (Student_ID)
        REFERENCES Student(Student_ID)
);

-- STEP 4: INSERT SAMPLE STUDENT RECORDS

INSERT INTO Student VALUES
(101, 'Aman Kumar', 'CSE', 'aman@gmail.com'),
(102, 'Riya Sharma', 'IT', 'riya@gmail.com'),
(103, 'Rahul Verma', 'CSE', 'rahul@gmail.com');

-- STEP 5: INSERT SAMPLE MARKS

INSERT INTO Marks VALUES
(1, 101, 'DBMS', 85),
(2, 101, 'Python', 90),
(3, 101, 'Java', 80),
(4, 102, 'DBMS', 78),
(5, 102, 'Python', 88),
(6, 102, 'Java', 92),
(7, 103, 'DBMS', 70),
(8, 103, 'Python', 75),
(9, 103, 'Java', 80);

-- STEP 6: CREATE STORED PROCEDURE
-- Procedure to insert a new student.

CREATE OR REPLACE PROCEDURE Add_Student(
    p_student_id INT,
    p_student_name VARCHAR(100),
    p_department VARCHAR(50),
    p_email VARCHAR(100)
)
LANGUAGE plpgsql
AS $$
BEGIN
    INSERT INTO Student
    VALUES (
        p_student_id,
        p_student_name,
        p_department,
        p_email
    );

    RAISE NOTICE 'Student added successfully!';
END;
$$;

-- EXECUTE PROCEDURE

CALL Add_Student(
    104,
    'Priya Singh',
    'ECE',
    'priya@gmail.com'
);

-- STEP 7: CREATE STORED PROCEDURE
-- Procedure to update student marks.

CREATE OR REPLACE PROCEDURE Update_Marks(
    p_marks_id INT,
    p_new_marks DECIMAL(5,2)
)
LANGUAGE plpgsql
AS $$
BEGIN
    UPDATE Marks
    SET Marks_Obtained = p_new_marks
    WHERE Marks_ID = p_marks_id;

    IF NOT FOUND THEN
        RAISE NOTICE 'Marks record not found!';
    ELSE
        RAISE NOTICE 'Marks updated successfully!';
    END IF;
END;
$$;

-- EXECUTE PROCEDURE

CALL Update_Marks(1, 95);

-- STEP 8: CREATE FUNCTION
-- Function to calculate total marks of a student.

CREATE OR REPLACE FUNCTION Calculate_Total(
    p_student_id INT
)
RETURNS DECIMAL(10,2)
LANGUAGE plpgsql
AS $$
DECLARE
    total DECIMAL(10,2);
BEGIN
    SELECT COALESCE(SUM(Marks_Obtained), 0)
    INTO total
    FROM Marks
    WHERE Student_ID = p_student_id;

    RETURN total;
END;
$$;

-- EXECUTE FUNCTION

SELECT Calculate_Total(101) AS Total_Marks;

-- STEP 9: CREATE FUNCTION
-- Function to calculate average marks.

CREATE OR REPLACE FUNCTION Calculate_Average(
    p_student_id INT
)
RETURNS DECIMAL(10,2)
LANGUAGE plpgsql
AS $$
DECLARE
    average_marks DECIMAL(10,2);
BEGIN
    SELECT COALESCE(AVG(Marks_Obtained), 0)
    INTO average_marks
    FROM Marks
    WHERE Student_ID = p_student_id;

    RETURN average_marks;
END;
$$;

-- EXECUTE FUNCTION

SELECT Calculate_Average(101) AS Average_Marks;

-- STEP 10: CREATE FUNCTION
-- Function to calculate student grade.

CREATE OR REPLACE FUNCTION Get_Grade(
    p_student_id INT
)
RETURNS VARCHAR(20)
LANGUAGE plpgsql
AS $$
DECLARE
    avg_marks DECIMAL(10,2);
    student_grade VARCHAR(20);
BEGIN
    SELECT COALESCE(AVG(Marks_Obtained), 0)
    INTO avg_marks
    FROM Marks
    WHERE Student_ID = p_student_id;

    IF avg_marks >= 90 THEN
        student_grade := 'A+';

    ELSIF avg_marks >= 80 THEN
        student_grade := 'A';

    ELSIF avg_marks >= 70 THEN
        student_grade := 'B';

    ELSIF avg_marks >= 60 THEN
        student_grade := 'C';

    ELSIF avg_marks >= 40 THEN
        student_grade := 'D';

    ELSE
        student_grade := 'Fail';
    END IF;

    RETURN student_grade;
END;
$$;

-- EXECUTE FUNCTION

SELECT Get_Grade(101) AS Student_Grade;

-- STEP 11: DISPLAY COMPLETE STUDENT REPORT

SELECT
    S.Student_ID,
    S.Student_Name,
    S.Department,
    Calculate_Total(S.Student_ID) AS Total_Marks,
    Calculate_Average(S.Student_ID) AS Average_Marks,
    Get_Grade(S.Student_ID) AS Grade
FROM Student S;

-- STEP 12: DISPLAY ALL STUDENT RECORDS

SELECT * FROM Student;

-- STEP 13: DISPLAY ALL MARKS RECORDS

SELECT * FROM Marks;

-- STEP 14: VERIFY PROCEDURES AND FUNCTIONS

SELECT
    routine_name,
    routine_type
FROM information_schema.routines
WHERE routine_schema = 'academic_toolkit';

-- STEP 15: COUNT RECORDS

SELECT COUNT(*) AS Total_Students
FROM Student;

SELECT COUNT(*) AS Total_Marks_Records
FROM Marks;

/*
============================================================
EXPECTED FINAL RECORD COUNTS:

Student       : 4
Marks         : 9

EXPECTED RESULT FOR STUDENT 101:

DBMS       : 95
Python     : 90
Java       : 80

Total Marks   : 265
Average Marks : 88.33
Grade         : A

============================================================
END OF UNIT 5 - QUESTION 5.1
============================================================
*/
```
