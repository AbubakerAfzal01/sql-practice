-- ===== Day 30 assessment answers (try first!) =====
USE HospitalDB;
GO
-- Task 1: Assessment answers for questions 1-15.
DECLARE @ReferenceDate DATE = '2026-12-31';
SELECT FullName, DOB
FROM Patients
WHERE DOB < DATEADD(YEAR, -40, @ReferenceDate)
ORDER BY DOB;
-- 2
SELECT DoctorID, COUNT(*) AS Appointments FROM Appointments GROUP BY DoctorID HAVING COUNT(*) > 3;
-- 3
SELECT d.FullName, dep.DepartmentName FROM Departments dep LEFT JOIN Doctors d ON d.DepartmentID = dep.DepartmentID;
-- 4
SELECT p.FullName FROM Patients p WHERE NOT EXISTS (SELECT 1 FROM Appointments a WHERE a.PatientID = p.PatientID);
-- 5
SELECT YEAR(AppointmentDate) AS Yr, MONTH(AppointmentDate) AS Mn, SUM(Fee) AS Revenue FROM Appointments WHERE Status = 'Completed' GROUP BY YEAR(AppointmentDate), MONTH(AppointmentDate) ORDER BY Yr, Mn;
-- 6
SELECT d.FullName, d.Salary FROM Doctors d WHERE d.Salary > (SELECT AVG(d2.Salary) FROM Doctors d2 WHERE d2.DepartmentID = d.DepartmentID);
-- 7
WITH r AS (SELECT FullName, DepartmentID, Salary, ROW_NUMBER() OVER (PARTITION BY DepartmentID ORDER BY Salary DESC) AS rn FROM Doctors) SELECT * FROM r WHERE rn <= 2;
-- 8
SELECT d.FullName AS Doctor, s.FullName AS Supervisor FROM Doctors d LEFT JOIN Doctors s ON d.SupervisorID = s.DoctorID;
-- 9
SELECT p.FullName, SUM(b.Amount) AS Unpaid FROM Patients p JOIN Billing b ON b.PatientID = p.PatientID WHERE b.IsPaid = 0 GROUP BY p.PatientID, p.FullName HAVING SUM(b.Amount) > 0;
-- 10
SELECT AppointmentID, Fee, CASE WHEN Fee >= 3000 THEN 'High' WHEN Fee >= 2000 THEN 'Medium' ELSE 'Low' END AS FeeBand FROM Appointments;
-- 11: Include all medicine ties for the highest count.
SELECT m.MedicineName, COUNT(*) AS TimesPrescribed
FROM Prescriptions pr
JOIN Medicines m ON m.MedicineID = pr.MedicineID
GROUP BY m.MedicineName
HAVING COUNT(*) = (SELECT MAX(MedicineCount)
                   FROM (SELECT COUNT(*) AS MedicineCount
                         FROM Prescriptions
                         GROUP BY MedicineID) AS CountsByMedicine)
ORDER BY m.MedicineName;
GO
-- 12
CREATE OR ALTER VIEW vw_CompletedAppointments AS
SELECT a.AppointmentID, p.FullName AS Patient, d.FullName AS Doctor, a.AppointmentDate, a.Fee
FROM Appointments a JOIN Patients p ON a.PatientID = p.PatientID JOIN Doctors d ON a.DoctorID = d.DoctorID
WHERE a.Status = 'Completed';
GO
-- 13
CREATE OR ALTER PROCEDURE usp_PatientHistory @PatientID INT AS
BEGIN
    SET NOCOUNT ON;
    SELECT a.AppointmentID, a.AppointmentDate, a.Status, a.Fee, d.FullName AS Doctor
    FROM Appointments a JOIN Doctors d ON a.DoctorID = d.DoctorID
    WHERE a.PatientID = @PatientID ORDER BY a.AppointmentDate;
END;
GO
EXEC usp_PatientHistory @PatientID = 1;
GO
DECLARE @AppointmentID INT = 1;
DECLARE @ReferenceDate DATE = '2026-12-31';
BEGIN TRY
    BEGIN TRAN;
    UPDATE Appointments SET Status = 'Cancelled' WHERE AppointmentID = @AppointmentID;
    INSERT INTO Billing (PatientID, Amount, BillDate, IsPaid)
    SELECT PatientID, -Fee, @ReferenceDate, 1 FROM Appointments WHERE AppointmentID = @AppointmentID;
    COMMIT;
END TRY
BEGIN CATCH
    IF @@TRANCOUNT > 0 ROLLBACK;
    SELECT ERROR_MESSAGE() AS ErrorMessage;
END CATCH;
GO
-- 15 (needs BigAppointments from Day 29)
SET STATISTICS IO ON;
SELECT COUNT(*) FROM BigAppointments WHERE AppointmentDate = '2026-06-15';
IF NOT EXISTS (SELECT 1 FROM sys.indexes WHERE object_id = OBJECT_ID('dbo.BigAppointments') AND name = 'IX_Big_Date2')
    CREATE NONCLUSTERED INDEX IX_Big_Date2 ON BigAppointments(AppointmentDate);
SELECT COUNT(*) FROM BigAppointments WHERE AppointmentDate = '2026-06-15';
-- Compare actual logical reads and the plan; a seek is not guaranteed for every data size.
SET STATISTICS IO OFF;
GO

-- Task 2: Learner self-check.
-- Record your three lowest-scoring topics, then redo those practice files.

-- Task 3: Learner self-check.
-- Set a 30-minute timer and write ten queries without opening solutions first.

-- Task 4: List departments and doctor counts, including empty departments.
-- Expected: 6 rows; Radiology has a count of 0.
SELECT dep.DepartmentName, COUNT(d.DoctorID) AS DoctorCount
FROM Departments dep
LEFT JOIN Doctors d ON d.DepartmentID = dep.DepartmentID
GROUP BY dep.DepartmentID, dep.DepartmentName
ORDER BY dep.DepartmentID;

-- Task 5: Patients with at least 2 appointments.
-- Expected: 10 patient rows in the supplied HospitalDB sample.
SELECT p.PatientID, p.FullName, COUNT(*) AS AppointmentCount
FROM Patients p
JOIN Appointments a ON a.PatientID = p.PatientID
GROUP BY p.PatientID, p.FullName
HAVING COUNT(*) >= 2
ORDER BY p.PatientID;
