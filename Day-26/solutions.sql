-- Day 26 - Window Functions - solutions (try first!)
USE HospitalDB;
GO

-- Task 1: Top-paid doctor in each department.
WITH r AS (SELECT FullName, DepartmentID, Salary, ROW_NUMBER() OVER (PARTITION BY DepartmentID ORDER BY Salary DESC) AS rn FROM Doctors) SELECT FullName, DepartmentID, Salary FROM r WHERE rn = 1;

-- Task 2: Running total of fees by date.
SELECT AppointmentDate, Fee, SUM(Fee) OVER (ORDER BY AppointmentDate, AppointmentID ROWS UNBOUNDED PRECEDING) AS RunningTotal FROM Appointments;

-- Task 3: Previous visit date for each patient using LAG.
SELECT PatientID, AppointmentDate, LAG(AppointmentDate) OVER (PARTITION BY PatientID ORDER BY AppointmentDate) AS PreviousVisit FROM Appointments;

-- Task 4: Each doctor's salary next to their department average.
SELECT FullName, DepartmentID, Salary, AVG(Salary) OVER (PARTITION BY DepartmentID) AS DeptAvg FROM Doctors;

-- Task 5: Second highest salary overall.
SELECT Salary FROM (SELECT Salary, DENSE_RANK() OVER (ORDER BY Salary DESC) AS rnk FROM Doctors) x WHERE rnk = 2 GROUP BY Salary;

-- Tie check: compare ROW_NUMBER, RANK, and DENSE_RANK.
-- Expected: three rows; tied scores have RANK 1,1,3 and DENSE_RANK 1,1,2.
SELECT Name, Score,
       ROW_NUMBER() OVER (ORDER BY Score DESC, Name) AS RowNo,
       RANK() OVER (ORDER BY Score DESC) AS RankWithGaps,
       DENSE_RANK() OVER (ORDER BY Score DESC) AS DenseRank
FROM (VALUES ('A',100),('B',100),('C',90)) AS Scores(Name, Score)
ORDER BY Score DESC, Name;
