-- Day 19 - INSERT, UPDATE and DELETE - solutions (try first!)
USE HospitalDB;
GO

-- Task 1: Add 2 new patients.
BEGIN TRAN;
INSERT INTO Patients (FullName, Gender, DOB, City, Phone) VALUES ('Test One','M','2000-01-01','Lahore',NULL), ('Test Two','F','1999-05-05','Multan','0300-0000000');
SELECT * FROM Patients WHERE FullName LIKE 'Test%';
ROLLBACK;

-- Task 2: Give all Pediatrics doctors (DepartmentID 3) a 5% raise inside a transaction and check the result.
BEGIN TRAN;
UPDATE Doctors SET Salary = Salary * 1.05 WHERE DepartmentID = 3;
SELECT FullName, Salary FROM Doctors WHERE DepartmentID = 3;
ROLLBACK;

-- Task 3: Delete cancelled appointments older than 2026-09-15 (check with SELECT first).
SELECT * FROM Appointments WHERE Status = 'Cancelled' AND AppointmentDate < '2026-09-15';
BEGIN TRAN;
DELETE FROM Appointments WHERE Status = 'Cancelled' AND AppointmentDate < '2026-09-15';
ROLLBACK;

-- Task 4: Create a backup copy of Doctors.
DROP TABLE IF EXISTS Doctors_Backup;
SELECT * INTO Doctors_Backup FROM Doctors;
SELECT COUNT(*) FROM Doctors_Backup;

-- Task 5: Compare the number of source and backup doctor rows.
-- Expected: one row with matching counts, both 10 for the supplied sample.
SELECT (SELECT COUNT(*) FROM Doctors) AS SourceCount,
       (SELECT COUNT(*) FROM Doctors_Backup) AS BackupCount;
