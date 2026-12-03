-- Day 20 - Integrity Exercises - solutions (try first!)
USE HospitalDB;
GO

-- Task 1: Add a CHECK so Fee must be >= 0 using ALTER TABLE.
ALTER TABLE Appointments ADD CONSTRAINT CK_Appointments_Fee CHECK (Fee >= 0);

-- Task 2: Demonstrate ON DELETE CASCADE using Prescriptions (inside a transaction).
BEGIN TRAN;
SELECT COUNT(*) AS Before FROM Prescriptions WHERE AppointmentID = 1;
DELETE FROM Appointments WHERE AppointmentID = 1;
SELECT COUNT(*) AS After FROM Prescriptions WHERE AppointmentID = 1;
ROLLBACK;

-- Task 3: Try deleting a doctor that has appointments and explain the error.
DELETE FROM Doctors WHERE DoctorID = 1;
-- Error 547: the DELETE statement conflicted with a REFERENCE constraint.
-- A DoctorID 1 appointment in Appointments references this doctor, and
-- a doctor record supervised by DoctorID 1 is also linked through Doctors.SupervisorID.

-- Task 4: Try to insert an invalid gender and an appointment for a missing patient; note the error numbers.
INSERT INTO Patients (FullName, Gender, DOB, City) VALUES ('Test', 'X', '2000-01-01', 'Lahore');
INSERT INTO Appointments (PatientID, DoctorID, AppointmentDate, Fee) VALUES (999, 1, '2026-12-20', 2000);
-- both fail with error 547

-- Task 5: Attempt a negative appointment fee safely.
BEGIN TRY
    INSERT INTO Appointments (PatientID, DoctorID, AppointmentDate, Fee)
    VALUES (1, 1, '2026-12-20', -1);
END TRY
BEGIN CATCH
    SELECT ERROR_NUMBER() AS ErrorNumber, ERROR_MESSAGE() AS ErrorMessage;
END CATCH;
-- Expected: the CHECK constraint rejects the row; no appointment is inserted.
