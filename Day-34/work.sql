-- Day 34 - Capstone - Report and Polish
USE HospitalDB;
GO

-- Final verification checklist
-- 1. Reset/rebuild the database from schema.sql and data.sql.
-- 2. Run every business query in Day-33/queries.sql.
-- 3. Check row counts and referential integrity.
-- 4. Open actual execution plans for at least two indexed queries.

SELECT COUNT(*) AS DepartmentCount FROM Departments;
SELECT COUNT(*) AS DoctorCount FROM Doctors;
SELECT COUNT(*) AS PatientCount FROM Patients;
SELECT COUNT(*) AS AppointmentCount FROM Appointments;
SELECT COUNT(*) AS BillCount FROM Billing;

SELECT 'orphan appointments' AS CheckName, COUNT(*) AS FailureCount
FROM Appointments a
LEFT JOIN Patients p ON p.PatientID = a.PatientID
LEFT JOIN Doctors d ON d.DoctorID = a.DoctorID
WHERE p.PatientID IS NULL OR d.DoctorID IS NULL;

SELECT 'billing outside patient table' AS CheckName, COUNT(*) AS FailureCount
FROM Billing b
LEFT JOIN Patients p ON p.PatientID = b.PatientID
WHERE p.PatientID IS NULL;
