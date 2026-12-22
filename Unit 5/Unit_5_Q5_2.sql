```sql
/*
============================================================
Name       : Sunidhi Chauhan
ERP ID     : RU-25-11491
Unit       : 5
Question   : 5.2
Title      : Automated Audit Trail Using Triggers
DBMS       : PostgreSQL
============================================================

QUESTION:

Create an automated audit trail system using PostgreSQL
triggers.

Create an Employee table and an Audit_Log table.
Implement triggers to automatically record INSERT,
UPDATE and DELETE operations performed on Employee.

The audit log should store:
1. Operation type
2. Employee ID
3. Old record values
4. New record values
5. Operation timestamp
6. Database username

============================================================
THEORY:

Trigger:
A trigger is a database object that automatically executes
a specified function when an event occurs on a table.

Audit Trail:
An audit trail maintains a record of changes made to
database records.

Trigger Events:
1. INSERT - New record is added.
2. UPDATE - Existing record is modified.
3. DELETE - Existing record is removed.

============================================================
*/

-- STEP 1: CREATE SCHEMA

CREATE SCHEMA IF NOT EXISTS audit_system;

SET search_path TO audit_system;

-- STEP 2: CREATE EMPLOYEE TABLE

CREATE TABLE Employee (
    Employee_ID INT PRIMARY KEY,
    Employee_Name VARCHAR(100) NOT NULL,
    Department VARCHAR(50),
    Salary DECIMAL(10,2) CHECK (Salary > 0),
    Email VARCHAR(100) UNIQUE
);

-- STEP 3: CREATE AUDIT LOG TABLE

CREATE TABLE Audit_Log (
    Audit_ID SERIAL PRIMARY KEY,
    Employee_ID INT,
    Operation_Type VARCHAR(10),
    Old_Data JSONB,
    New_Data JSONB,
    Operation_Time TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    Database_User VARCHAR(100)
);

-- STEP 4: CREATE TRIGGER FUNCTION

CREATE OR REPLACE FUNCTION Employee_Audit_Function()
RETURNS TRIGGER
LANGUAGE plpgsql
AS $$
BEGIN

    IF TG_OP = 'INSERT' THEN

        INSERT INTO Audit_Log (
            Employee_ID,
            Operation_Type,
            Old_Data,
            New_Data,
            Database_User
        )
        VALUES (
            NEW.Employee_ID,
            'INSERT',
            NULL,
            TO_JSONB(NEW),
            CURRENT_USER
        );

    ELSIF TG_OP = 'UPDATE' THEN

        INSERT INTO Audit_Log (
            Employee_ID,
            Operation_Type,
            Old_Data,
            New_Data,
            Database_User
        )
        VALUES (
            NEW.Employee_ID,
            'UPDATE',
            TO_JSONB(OLD),
            TO_JSONB(NEW),
            CURRENT_USER
        );

    ELSIF TG_OP = 'DELETE' THEN

        INSERT INTO Audit_Log (
            Employee_ID,
            Operation_Type,
            Old_Data,
            New_Data,
            Database_User
        )
        VALUES (
            OLD.Employee_ID,
            'DELETE',
            TO_JSONB(OLD),
            NULL,
            CURRENT_USER
        );

    END IF;

    RETURN NULL;

END;
$$;

-- STEP 5: CREATE TRIGGER

CREATE OR REPLACE TRIGGER Employee_Audit_Trigger
AFTER INSERT OR UPDATE OR DELETE
ON Employee
FOR EACH ROW
EXECUTE FUNCTION Employee_Audit_Function();

-- STEP 6: INSERT EMPLOYEE RECORDS

INSERT INTO Employee VALUES
(101, 'Aman Kumar', 'IT', 45000, 'aman@gmail.com'),
(102, 'Riya Sharma', 'HR', 50000, 'riya@gmail.com'),
(103, 'Rahul Verma', 'Finance', 40000, 'rahul@gmail.com');

-- STEP 7: VERIFY INSERT AUDIT RECORDS

SELECT * FROM Employee;

SELECT * FROM Audit_Log;

-- STEP 8: UPDATE EMPLOYEE RECORD

UPDATE Employee
SET Salary = 55000
WHERE Employee_ID = 101;

-- STEP 9: VERIFY UPDATE AUDIT

SELECT * FROM Audit_Log
WHERE Operation_Type = 'UPDATE';

-- STEP 10: DELETE EMPLOYEE RECORD

DELETE FROM Employee
WHERE Employee_ID = 103;

-- STEP 11: VERIFY DELETE AUDIT

SELECT * FROM Audit_Log
WHERE Operation_Type = 'DELETE';

-- STEP 12: DISPLAY COMPLETE AUDIT HISTORY

SELECT
    Audit_ID,
    Employee_ID,
    Operation_Type,
    Old_Data,
    New_Data,
    Operation_Time,
    Database_User
FROM Audit_Log
ORDER BY Audit_ID;

-- STEP 13: COUNT OPERATIONS

SELECT
    Operation_Type,
    COUNT(*) AS Total_Operations
FROM Audit_Log
GROUP BY Operation_Type;

-- STEP 14: VERIFY TRIGGER EXISTS

SELECT
    Trigger_Name,
    Event_Manipulation,
    Event_Object_Table
FROM information_schema.triggers
WHERE Trigger_Schema = 'audit_system';

-- STEP 15: DISPLAY FINAL EMPLOYEE RECORDS

SELECT * FROM Employee;

-- STEP 16: DISPLAY TOTAL RECORD COUNTS

SELECT COUNT(*) AS Total_Employees
FROM Employee;

SELECT COUNT(*) AS Total_Audit_Records
FROM Audit_Log;

/*
============================================================
EXPECTED RESULTS:

Initially inserted employees : 3

INSERT operations             : 3
UPDATE operations             : 1
DELETE operations             : 1

Total Audit Records           : 5
Final Employee Records        : 2

AUDIT LOG:

INSERT:
Stores new employee data in New_Data.

UPDATE:
Stores previous values in Old_Data and updated
values in New_Data.

DELETE:
Stores deleted employee data in Old_Data.

============================================================

CONCLUSION:

The automated audit trail system successfully records
INSERT, UPDATE and DELETE operations using PostgreSQL
triggers.

It helps maintain database history and track changes
made to employee records.

============================================================
END OF UNIT 5 - QUESTION 5.2
============================================================
*/
```
