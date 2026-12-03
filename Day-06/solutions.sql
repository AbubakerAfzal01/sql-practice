-- Day 06 - GROUP BY - solutions (try first!)
USE HospitalDB;
GO

-- Task 1: Number of doctors per department (by DepartmentID).
SELECT DepartmentID, COUNT(*) AS DoctorCount FROM Doctors GROUP BY DepartmentID;

-- Task 2: Total fee per appointment status.
SELECT Status, SUM(Fee) AS TotalFee FROM Appointments GROUP BY Status;

-- Task 3: Average doctor salary per specialization.
SELECT Specialization, AVG(Salary) AS AvgSalary FROM Doctors GROUP BY Specialization;

-- Task 4: Number of patients per city and gender.
SELECT City, Gender, COUNT(*) AS Patients FROM Patients GROUP BY City, Gender ORDER BY City;

-- Task 5: Appointments per doctor, highest first.
SELECT DoctorID, COUNT(*) AS Appointments FROM Appointments GROUP BY DoctorID ORDER BY Appointments DESC;
