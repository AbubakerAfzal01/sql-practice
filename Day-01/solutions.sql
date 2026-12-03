-- Day 01 - Setup and SELECT Basics - solutions (try first!)
USE HospitalDB;
GO

-- Task 1: List all doctors.
SELECT * FROM Doctors;

-- Task 2: Show only doctor name and specialization.
SELECT FullName, Specialization FROM Doctors;

-- Task 3: Show patient name and date of birth using friendly aliases (Patient Name, Date of Birth).
SELECT FullName AS [Patient Name], DOB AS [Date of Birth] FROM Patients;

-- Task 4: Run SELECT * on every table and write down the primary key and foreign keys of each table in your notes.
SELECT * FROM Departments;
SELECT * FROM Doctors;
SELECT * FROM Patients;
SELECT * FROM Appointments;
SELECT * FROM Prescriptions;
SELECT * FROM Billing;
-- PKs: DepartmentID, DoctorID, PatientID, AppointmentID, PrescriptionID, BillID
-- FKs: Doctors.DepartmentID, Doctors.SupervisorID, Appointments.PatientID, Appointments.DoctorID, Prescriptions.AppointmentID, Billing.PatientID

-- Task 5: Count the patients.
-- Expected: one row, one column (TotalPatients), value 20.
SELECT COUNT(*) AS TotalPatients FROM Patients;
