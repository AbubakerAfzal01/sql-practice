-- Day 13 - SELF JOIN and CROSS JOIN - solutions (try first!)
USE HospitalDB;
GO

-- Task 1: Each doctor with their supervisor's name.
SELECT d.FullName AS Doctor, s.FullName AS Supervisor FROM Doctors d LEFT JOIN Doctors s ON d.SupervisorID = s.DoctorID;

-- Task 2: Pairs of doctors working in the same department (no duplicate pairs).
SELECT a.FullName AS DoctorA, b.FullName AS DoctorB FROM Doctors a JOIN Doctors b ON a.DepartmentID = b.DepartmentID AND a.DoctorID < b.DoctorID;

-- Task 3: Department x Status grid using CROSS JOIN.
SELECT dep.DepartmentName, st.Status FROM Departments dep CROSS JOIN (VALUES ('Scheduled'),('Completed'),('Cancelled')) AS st(Status);

-- Task 4: Doctors who are supervisors of at least one other doctor.
SELECT DISTINCT s.FullName FROM Doctors d JOIN Doctors s ON d.SupervisorID = s.DoctorID;

-- Task 5: Count the rows in the Department x Status grid.
-- Expected: one row with CombinationCount = 18 (6 departments x 3 statuses).
SELECT COUNT(*) AS CombinationCount
FROM Departments dep
CROSS JOIN (VALUES ('Scheduled'),('Completed'),('Cancelled')) AS st(Status);
