/*
=========================================================
Name: Sunidhi Chauhan
Roll Number: RU-25-11491
Unit Number: 1
Question Number: 1.2

Practical Title:
Relational Database Design for a Clinic

QUESTION:
Design a database solution for a clinic managing
patients, doctors, appointments, prescriptions and billing.

Requirements:
1. Identify entities, attributes and suitable data types.
2. Prepare a data dictionary.
3. Distinguish database schema from database instance
   using sample records.
4. Explain why a DBMS is preferable to independent files
   for controlling redundancy, consistency, concurrent
   access and recovery.

=========================================================
PART A: IDENTIFIED ENTITIES

1. Patient
   Stores patient personal information.

2. Doctor
   Stores doctor details and specialization.

3. Appointment
   Stores patient-doctor appointment information.

4. Prescription
   Stores medicines prescribed during appointments.

5. Prescription_Item
   Stores individual medicines in a prescription.

6. Billing
   Stores payment and billing information.


=========================================================
PART B: RELATIONSHIPS

1. One Patient can have multiple Appointments.
2. One Doctor can handle multiple Appointments.
3. One Appointment can have one Prescription.
4. One Prescription can contain multiple Medicines.
5. One Appointment can have a Billing record.


=========================================================
PART C: DATA DICTIONARY

PATIENT:
patient_id       INT           PRIMARY KEY
patient_name     VARCHAR(100)  NOT NULL
age              INT           CHECK
gender           VARCHAR(10)
phone            VARCHAR(15)   UNIQUE

DOCTOR:
doctor_id        INT           PRIMARY KEY
doctor_name      VARCHAR(100)  NOT NULL
specialization   VARCHAR(100)
phone            VARCHAR(15)   UNIQUE

APPOINTMENT:
appointment_id   INT           PRIMARY KEY
patient_id       INT           FOREIGN KEY
doctor_id        INT           FOREIGN KEY
appointment_date TIMESTAMP
status           VARCHAR(20)

PRESCRIPTION:
prescription_id  INT           PRIMARY KEY
appointment_id   INT           FOREIGN KEY
diagnosis        TEXT
prescription_date DATE

PRESCRIPTION_ITEM:
item_id          INT           PRIMARY KEY
prescription_id  INT           FOREIGN KEY
medicine_name    VARCHAR(100)
dosage           VARCHAR(100)
duration_days    INT

BILLING:
bill_id          INT           PRIMARY KEY
appointment_id   INT           FOREIGN KEY
total_amount     NUMERIC(10,2)
payment_status   VARCHAR(20)
payment_date     DATE


=========================================================
PART D: SCHEMA VS INSTANCE

Database Schema:
The overall structure and design of a database.
It includes tables, columns, data types and constraints.

Example:
Patient(patient_id, patient_name, age, gender, phone)

Database Instance:
The actual data stored in the database at a particular
moment.

Example:
(101, 'Aman Sharma', 25, 'Male', '9876543210')


=========================================================
PART E: WHY DBMS IS BETTER THAN FILE SYSTEM

1. Redundancy Control:
   DBMS reduces unnecessary duplicate records.

2. Consistency:
   Constraints maintain correct and valid data.

3. Concurrent Access:
   Multiple users can access the database safely.

4. Recovery:
   Backup and recovery features help restore data
   after system failure.


=========================================================
PART F: SQL IMPLEMENTATION
=========================================================
*/

-- Create Clinic Schema

CREATE SCHEMA IF NOT EXISTS clinic_db;

SET search_path TO clinic_db;

-- 1. Patient Table

CREATE TABLE Patient (
    patient_id INT PRIMARY KEY,
    patient_name VARCHAR(100) NOT NULL,
    age INT CHECK (age BETWEEN 0 AND 120),
    gender VARCHAR(10),
    phone VARCHAR(15) UNIQUE
);

-- 2. Doctor Table

CREATE TABLE Doctor (
    doctor_id INT PRIMARY KEY,
    doctor_name VARCHAR(100) NOT NULL,
    specialization VARCHAR(100),
    phone VARCHAR(15) UNIQUE
);

-- 3. Appointment Table

CREATE TABLE Appointment (
    appointment_id INT PRIMARY KEY,
    patient_id INT NOT NULL,
    doctor_id INT NOT NULL,
    appointment_date TIMESTAMP NOT NULL,
    status VARCHAR(20) DEFAULT 'Scheduled',

    FOREIGN KEY (patient_id)
    REFERENCES Patient(patient_id),

    FOREIGN KEY (doctor_id)
    REFERENCES Doctor(doctor_id),

    CHECK (status IN
    ('Scheduled', 'Completed', 'Cancelled'))
);

-- 4. Prescription Table

CREATE TABLE Prescription (
    prescription_id INT PRIMARY KEY,
    appointment_id INT UNIQUE NOT NULL,
    diagnosis TEXT,
    prescription_date DATE DEFAULT CURRENT_DATE,

    FOREIGN KEY (appointment_id)
    REFERENCES Appointment(appointment_id)
);

-- 5. Prescription Item Table

CREATE TABLE Prescription_Item (
    item_id INT PRIMARY KEY,
    prescription_id INT NOT NULL,
    medicine_name VARCHAR(100) NOT NULL,
    dosage VARCHAR(100),
    duration_days INT CHECK (duration_days > 0),

    FOREIGN KEY (prescription_id)
    REFERENCES Prescription(prescription_id)
);

-- 6. Billing Table

CREATE TABLE Billing (
    bill_id INT PRIMARY KEY,
    appointment_id INT UNIQUE NOT NULL,
    total_amount NUMERIC(10,2) CHECK (total_amount >= 0),
    payment_status VARCHAR(20) DEFAULT 'Pending',
    payment_date DATE,

    FOREIGN KEY (appointment_id)
    REFERENCES Appointment(appointment_id),

    CHECK (payment_status IN
    ('Paid', 'Pending', 'Cancelled'))
);


-- ==========================================
-- INSERT SAMPLE PATIENT RECORDS
-- ==========================================

INSERT INTO Patient VALUES
(101, 'Aman Sharma', 25, 'Male', '9876543210'),
(102, 'Priya Verma', 30, 'Female', '9876543211'),
(103, 'Rahul Singh', 40, 'Male', '9876543212');

-- INSERT DOCTOR RECORDS

INSERT INTO Doctor VALUES
(201, 'Dr. Mehta', 'Cardiology', '9876500001'),
(202, 'Dr. Sharma', 'Dermatology', '9876500002'),
(203, 'Dr. Gupta', 'General Physician', '9876500003');

-- INSERT APPOINTMENT RECORDS

INSERT INTO Appointment VALUES
(301, 101, 201, '2026-12-20 10:00:00', 'Completed'),
(302, 102, 202, '2026-12-20 11:00:00', 'Completed'),
(303, 103, 203, '2026-12-21 12:00:00', 'Scheduled');

-- INSERT PRESCRIPTION RECORDS

INSERT INTO Prescription VALUES
(401, 301, 'Blood pressure check', '2026-12-20'),
(402, 302, 'Skin allergy', '2026-12-20');

-- INSERT PRESCRIPTION ITEMS

INSERT INTO Prescription_Item VALUES
(501, 401, 'Medicine A', '1 tablet daily', 5),
(502, 401, 'Medicine B', '1 tablet twice daily', 7),
(503, 402, 'Medicine C', 'Apply twice daily', 10);

-- INSERT BILLING RECORDS

INSERT INTO Billing VALUES
(601, 301, 1500.00, 'Paid', '2026-12-20'),
(602, 302, 800.00, 'Pending', NULL),
(603, 303, 500.00, 'Pending', NULL);


-- ==========================================
-- PART G: VERIFICATION QUERIES
-- ==========================================

-- Display Patients

SELECT * FROM Patient;

-- Display Doctors

SELECT * FROM Doctor;

-- Display Appointments

SELECT * FROM Appointment;

-- Display Prescriptions

SELECT * FROM Prescription;

-- Display Prescription Items

SELECT * FROM Prescription_Item;

-- Display Billing Details

SELECT * FROM Billing;

-- Patient-wise Appointment Details

SELECT
    p.patient_name,
    d.doctor_name,
    a.appointment_date,
    a.status
FROM Appointment a
JOIN Patient p
ON a.patient_id = p.patient_id
JOIN Doctor d
ON a.doctor_id = d.doctor_id;

-- Patient-wise Billing Details

SELECT
    p.patient_name,
    b.total_amount,
    b.payment_status
FROM Billing b
JOIN Appointment a
ON b.appointment_id = a.appointment_id
JOIN Patient p
ON a.patient_id = p.patient_id;

-- Prescription Details

SELECT
    p.patient_name,
    pr.diagnosis,
    pi.medicine_name,
    pi.dosage,
    pi.duration_days
FROM Prescription pr
JOIN Appointment a
ON pr.appointment_id = a.appointment_id
JOIN Patient p
ON a.patient_id = p.patient_id
JOIN Prescription_Item pi
ON pr.prescription_id = pi.prescription_id;
