-- Day 25 - Common Table Expressions (CTEs) - solutions (try first!)
USE HospitalDB;
GO

-- Task 1: Rewrite the Day 24 'derived table' query as a CTE.
WITH DocCount AS (SELECT DoctorID, COUNT(*) AS Cnt FROM Appointments GROUP BY DoctorID) SELECT d.FullName, c.Cnt FROM DocCount c JOIN Doctors d ON d.DoctorID = c.DoctorID WHERE c.Cnt > 2;

-- Task 2: Two chained CTEs: monthly completed revenue, then only months above the average.
WITH Monthly AS (SELECT YEAR(AppointmentDate) AS Yr, MONTH(AppointmentDate) AS Mn, SUM(Fee) AS Revenue FROM Appointments WHERE Status = 'Completed' GROUP BY YEAR(AppointmentDate), MONTH(AppointmentDate)), Above AS (SELECT * FROM Monthly WHERE Revenue > (SELECT AVG(Revenue) FROM Monthly)) SELECT * FROM Above;

-- Task 3: Print the supervisor hierarchy with levels.
WITH Chain AS (SELECT DoctorID, FullName, SupervisorID, 0 AS Lvl FROM Doctors WHERE SupervisorID IS NULL UNION ALL SELECT d.DoctorID, d.FullName, d.SupervisorID, c.Lvl + 1 FROM Doctors d JOIN Chain c ON d.SupervisorID = c.DoctorID) SELECT REPLICATE('--', Lvl) + FullName AS Doctor, Lvl FROM Chain ORDER BY Lvl;

-- Task 4: Generate numbers 1 to 10 with a recursive CTE.
WITH n AS (SELECT 1 AS x UNION ALL SELECT x + 1 FROM n WHERE x < 10) SELECT x FROM n;

-- Task 5: List Scheduled appointments with patient names.
-- Expected: 13 rows from the supplied HospitalDB sample.
WITH ScheduledVisits AS
(
    SELECT AppointmentID, PatientID, AppointmentDate
    FROM Appointments
    WHERE Status = 'Scheduled'
)
SELECT v.AppointmentID, p.FullName, v.AppointmentDate
FROM ScheduledVisits v
JOIN Patients p ON p.PatientID = v.PatientID
ORDER BY v.AppointmentDate, v.AppointmentID;
