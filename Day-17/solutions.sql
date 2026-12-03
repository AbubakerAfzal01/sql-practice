-- Day 17 - Essential Functions - solutions (try first!)
USE HospitalDB;
GO

DECLARE @ReferenceDate DATE = '2026-12-31';
-- Task 1: Show each patient's exact age on the course reference date.
SELECT FullName,
       DATEDIFF(YEAR, DOB, @ReferenceDate)
       - CASE WHEN DATEADD(YEAR, DATEDIFF(YEAR, DOB, @ReferenceDate), DOB) > @ReferenceDate THEN 1 ELSE 0 END AS Age
FROM Patients;

-- Task 2: Appointments per month.
SELECT YEAR(AppointmentDate) AS Yr, MONTH(AppointmentDate) AS Mn, COUNT(*) AS Total FROM Appointments GROUP BY YEAR(AppointmentDate), MONTH(AppointmentDate) ORDER BY Yr, Mn;

-- Task 3: Average doctor salary rounded to the nearest 1000.
SELECT ROUND(AVG(Salary), -3) AS AvgSalary FROM Doctors;

-- Task 4: Patient labels like 'ALI RAZA - Bahawalpur'.
SELECT CONCAT(UPPER(FullName), ' - ', City) AS Label FROM Patients;

-- Task 5: Show each doctor's exact years of service on the course reference date.
SELECT FullName,
       DATEDIFF(YEAR, HireDate, @ReferenceDate)
       - CASE WHEN DATEADD(YEAR, DATEDIFF(YEAR, HireDate, @ReferenceDate), HireDate) > @ReferenceDate THEN 1 ELSE 0 END AS YearsOfService
FROM Doctors
ORDER BY YearsOfService DESC;
