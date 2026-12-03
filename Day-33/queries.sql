-- Day 33 capstone query set. Run after schema.sql and data.sql.
USE HospitalDB;
GO

-- 1. Monthly completed revenue. Expected: multiple month rows, ordered by month.
SELECT YEAR(AppointmentDate) AS Yr, MONTH(AppointmentDate) AS Mn, SUM(Fee) AS Revenue
FROM Appointments
WHERE Status = 'Completed'
GROUP BY YEAR(AppointmentDate), MONTH(AppointmentDate)
ORDER BY Yr, Mn;

-- 2. Revenue by department. Expected: one row per department with completed visits.
SELECT dep.DepartmentName, SUM(a.Fee) AS Revenue
FROM Departments dep
JOIN Doctors d ON d.DepartmentID = dep.DepartmentID
JOIN Appointments a ON a.DoctorID = d.DoctorID
WHERE a.Status = 'Completed'
GROUP BY dep.DepartmentName
ORDER BY Revenue DESC;

-- 3. Top 3 busiest doctors in each department (ties are broken by name).
WITH RankedDoctors AS
(
    SELECT dep.DepartmentName, d.FullName,
           COUNT(a.AppointmentID) AS VisitCount,
           ROW_NUMBER() OVER
             (PARTITION BY d.DepartmentID ORDER BY COUNT(a.AppointmentID) DESC, d.FullName) AS rn
    FROM Doctors d
    JOIN Departments dep ON dep.DepartmentID = d.DepartmentID
    LEFT JOIN Appointments a ON a.DoctorID = d.DoctorID
    GROUP BY d.DepartmentID, dep.DepartmentName, d.FullName
)
SELECT DepartmentName, FullName, VisitCount
FROM RankedDoctors
WHERE rn <= 3
ORDER BY DepartmentName, rn;

-- 4. Patients with no appointments. Expected: 5 patients (IDs 31-35).
SELECT p.PatientID, p.FullName
FROM Patients p
WHERE NOT EXISTS (SELECT 1 FROM Appointments a WHERE a.PatientID = p.PatientID)
ORDER BY p.PatientID;

-- 5. Patients with unpaid bill totals above 3000.
SELECT p.PatientID, p.FullName, SUM(b.Amount) AS UnpaidTotal
FROM Patients p
JOIN Appointments a ON a.PatientID = p.PatientID
JOIN Billing b ON b.AppointmentID = a.AppointmentID
WHERE b.IsPaid = 0
GROUP BY p.PatientID, p.FullName
HAVING SUM(b.Amount) > 3000
ORDER BY UnpaidTotal DESC;

-- 6. Average days between consecutive appointments for each patient.
WITH VisitGaps AS
(
    SELECT PatientID, AppointmentDate,
           DATEDIFF(DAY, LAG(AppointmentDate) OVER
             (PARTITION BY PatientID ORDER BY AppointmentDate, AppointmentID), AppointmentDate) AS DaysSincePrevious
    FROM Appointments
)
SELECT PatientID, AVG(CAST(DaysSincePrevious AS DECIMAL(10,2))) AS AvgDaysBetweenVisits
FROM VisitGaps
WHERE DaysSincePrevious IS NOT NULL
GROUP BY PatientID
ORDER BY PatientID;

-- 7. Most prescribed medicines per specialization.
WITH MedicineRanks AS
(
    SELECT d.Specialization, m.MedicineName, COUNT(*) AS Prescriptions,
           DENSE_RANK() OVER
             (PARTITION BY d.Specialization ORDER BY COUNT(*) DESC) AS rnk
    FROM Prescriptions pr
    JOIN Appointments a ON a.AppointmentID = pr.AppointmentID
    JOIN Doctors d ON d.DoctorID = a.DoctorID
    JOIN Medicines m ON m.MedicineID = pr.MedicineID
    GROUP BY d.Specialization, m.MedicineName
)
SELECT Specialization, MedicineName, Prescriptions
FROM MedicineRanks
WHERE rnk = 1
ORDER BY Specialization, MedicineName;

-- 8. Room occupancy: current admissions per room.
SELECT r.RoomNo, r.Capacity,
       COUNT(CASE WHEN ad.DischargeDate IS NULL THEN ad.AdmissionID END) AS CurrentAdmissions
FROM Rooms r
LEFT JOIN Admissions ad ON ad.RoomID = r.RoomID
GROUP BY r.RoomID, r.RoomNo, r.Capacity
ORDER BY r.RoomNo;

-- 9. Doctors earning above their department average.
SELECT d.FullName, dep.DepartmentName, d.Salary
FROM Doctors d
JOIN Departments dep ON dep.DepartmentID = d.DepartmentID
WHERE d.Salary >
    (SELECT AVG(d2.Salary) FROM Doctors d2 WHERE d2.DepartmentID = d.DepartmentID)
ORDER BY dep.DepartmentName, d.Salary DESC;

-- 10. Completed appointments and prescription detail.
SELECT a.AppointmentID, p.FullName AS Patient, m.MedicineName, pr.Dosage, pr.DurationDays
FROM Appointments a
JOIN Patients p ON p.PatientID = a.PatientID
JOIN Prescriptions pr ON pr.AppointmentID = a.AppointmentID
JOIN Medicines m ON m.MedicineID = pr.MedicineID
WHERE a.Status = 'Completed'
ORDER BY a.AppointmentID;

-- 11. Keep every department, including Radiology with no doctors.
SELECT dep.DepartmentName, d.FullName
FROM Departments dep
LEFT JOIN Doctors d ON d.DepartmentID = dep.DepartmentID
ORDER BY dep.DepartmentID, d.DoctorID;

-- 12. Monthly appointment counts by status.
SELECT YEAR(AppointmentDate) AS Yr, MONTH(AppointmentDate) AS Mn, Status, COUNT(*) AS AppointmentCount
FROM Appointments
GROUP BY YEAR(AppointmentDate), MONTH(AppointmentDate), Status
ORDER BY Yr, Mn, Status;

-- 13. Patient bill totals split into paid and unpaid amounts.
SELECT a.PatientID,
       SUM(CASE WHEN b.IsPaid = 1 THEN b.Amount ELSE 0 END) AS PaidAmount,
       SUM(CASE WHEN b.IsPaid = 0 THEN b.Amount ELSE 0 END) AS UnpaidAmount
FROM Billing b
JOIN Appointments a ON a.AppointmentID = b.AppointmentID
GROUP BY a.PatientID
ORDER BY a.PatientID;

-- 14. Appointments above the overall average fee (scalar subquery).
SELECT AppointmentID, PatientID, AppointmentDate, Fee
FROM Appointments
WHERE Fee > (SELECT AVG(Fee) FROM Appointments)
ORDER BY Fee DESC, AppointmentID;

-- 15. Monthly completed revenue above the average completed-month revenue.
WITH MonthlyRevenue AS
(
    SELECT YEAR(AppointmentDate) AS Yr, MONTH(AppointmentDate) AS Mn, SUM(Fee) AS Revenue
    FROM Appointments
    WHERE Status = 'Completed'
    GROUP BY YEAR(AppointmentDate), MONTH(AppointmentDate)
)
SELECT Yr, Mn, Revenue
FROM MonthlyRevenue
WHERE Revenue > (SELECT AVG(Revenue) FROM MonthlyRevenue)
ORDER BY Yr, Mn;

-- 16. Supervisor hierarchy using a recursive CTE.
WITH DoctorHierarchy AS
(
    SELECT DoctorID, FullName, SupervisorID, 0 AS LevelNo
    FROM Doctors
    WHERE SupervisorID IS NULL
    UNION ALL
    SELECT d.DoctorID, d.FullName, d.SupervisorID, h.LevelNo + 1
    FROM Doctors d
    JOIN DoctorHierarchy h ON d.SupervisorID = h.DoctorID
)
SELECT REPLICATE('  ', LevelNo) + FullName AS Doctor, LevelNo
FROM DoctorHierarchy
ORDER BY LevelNo, DoctorID
OPTION (MAXRECURSION 100);
GO

-- Reusable view 1.
CREATE OR ALTER VIEW dbo.vw_CompletedAppointments AS
SELECT a.AppointmentID, a.PatientID, p.FullName AS Patient,
       a.DoctorID, d.FullName AS Doctor, a.AppointmentDate, a.Fee
FROM Appointments a
JOIN Patients p ON p.PatientID = a.PatientID
JOIN Doctors d ON d.DoctorID = a.DoctorID
WHERE a.Status = 'Completed';
GO

-- Reusable view 2.
CREATE OR ALTER VIEW dbo.vw_UnpaidPatientBalances AS
SELECT p.PatientID, p.FullName, SUM(b.Amount) AS UnpaidBalance
FROM Patients p
JOIN Appointments a ON a.PatientID = p.PatientID
JOIN Billing b ON b.AppointmentID = a.AppointmentID
WHERE b.IsPaid = 0
GROUP BY p.PatientID, p.FullName;
GO

-- Procedure 1.
CREATE OR ALTER PROCEDURE dbo.usp_PatientHistory @PatientID INT AS
BEGIN
    SET NOCOUNT ON;
    SELECT AppointmentID, AppointmentDate, Doctor, Fee
    FROM dbo.vw_CompletedAppointments
    WHERE PatientID = @PatientID
    ORDER BY AppointmentDate, AppointmentID;
END;
GO

-- Procedure 2.
CREATE OR ALTER PROCEDURE dbo.usp_RevenueBetween @From DATE, @To DATE AS
BEGIN
    SET NOCOUNT ON;
    SELECT SUM(Fee) AS CompletedRevenue
    FROM Appointments
    WHERE Status = 'Completed'
      AND AppointmentDate >= @From
      AND AppointmentDate < DATEADD(DAY, 1, @To);
END;
GO

-- Index experiment. Run in SSMS with Actual Execution Plan enabled.
-- Compare actual plan and STATISTICS IO; a seek is not guaranteed for every
-- table size/selectivity, so report what the engine actually chose.
SET STATISTICS IO ON;
SELECT AppointmentDate, Fee
FROM Appointments
WHERE AppointmentDate = '2026-03-15';
IF NOT EXISTS (SELECT 1 FROM sys.indexes WHERE object_id = OBJECT_ID('dbo.Appointments') AND name = 'IX_Appointments_Date')
    CREATE INDEX IX_Appointments_Date ON Appointments(AppointmentDate) INCLUDE (Fee);
SELECT AppointmentDate, Fee
FROM Appointments
WHERE AppointmentDate = '2026-03-15';
SET STATISTICS IO OFF;

IF NOT EXISTS (SELECT 1 FROM sys.indexes WHERE object_id = OBJECT_ID('dbo.Billing') AND name = 'IX_Billing_Paid_Appointment')
    CREATE INDEX IX_Billing_Paid_Appointment ON Billing(IsPaid, AppointmentID) INCLUDE (Amount);
GO
