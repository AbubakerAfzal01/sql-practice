-- Day 11 - RIGHT JOIN - solutions (try first!)
USE HospitalDB;
GO

-- Task 1: Show every department even if it has no doctor.
SELECT dep.DepartmentName, d.FullName FROM Doctors d RIGHT JOIN Departments dep ON d.DepartmentID = dep.DepartmentID;

-- Task 2: Rewrite the previous query as a LEFT JOIN.
SELECT dep.DepartmentName, d.FullName FROM Departments dep LEFT JOIN Doctors d ON d.DepartmentID = dep.DepartmentID;

-- Task 3: Count doctors per department including zero counts.
SELECT dep.DepartmentName, COUNT(d.DoctorID) AS Doctors FROM Doctors d RIGHT JOIN Departments dep ON d.DepartmentID = dep.DepartmentID GROUP BY dep.DepartmentName;

-- Task 4: Which departments have no doctor?
SELECT dep.DepartmentName FROM Doctors d RIGHT JOIN Departments dep ON d.DepartmentID = dep.DepartmentID WHERE d.DoctorID IS NULL;

-- Task 5: Rewrite Task 4 with NOT EXISTS.
-- Expected: one row, Radiology.
SELECT dep.DepartmentName
FROM Departments dep
WHERE NOT EXISTS
(
    SELECT 1
    FROM Doctors d
    WHERE d.DepartmentID = dep.DepartmentID
);
