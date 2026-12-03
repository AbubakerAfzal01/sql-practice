-- Day 16 - CASE Expressions - solutions (try first!)
USE HospitalDB;
GO

-- Task 1: Label doctors 'Senior' (hired before 2015-01-01) or 'Junior'.
SELECT FullName, HireDate, CASE WHEN HireDate < '2015-01-01' THEN 'Senior' ELSE 'Junior' END AS Level FROM Doctors;

-- Task 2: Show gender as Male/Female text.
SELECT FullName, CASE Gender WHEN 'M' THEN 'Male' WHEN 'F' THEN 'Female' END AS GenderName FROM Patients;

-- Task 3: Count patients by exact age band on the course reference date.
DECLARE @ReferenceDate DATE = '2026-12-31';
SELECT CASE
           WHEN DATEDIFF(YEAR, DOB, @ReferenceDate)
                - CASE WHEN DATEADD(YEAR, DATEDIFF(YEAR, DOB, @ReferenceDate), DOB) > @ReferenceDate THEN 1 ELSE 0 END < 18
           THEN 'Child' ELSE 'Adult'
       END AS AgeGroup,
       COUNT(*) AS Total
FROM Patients
GROUP BY CASE
             WHEN DATEDIFF(YEAR, DOB, @ReferenceDate)
                  - CASE WHEN DATEADD(YEAR, DATEDIFF(YEAR, DOB, @ReferenceDate), DOB) > @ReferenceDate THEN 1 ELSE 0 END < 18
             THEN 'Child' ELSE 'Adult'
         END;

-- Task 4: Completed vs Cancelled appointments per doctor in one row.
SELECT DoctorID, SUM(CASE WHEN Status = 'Completed' THEN 1 ELSE 0 END) AS Completed, SUM(CASE WHEN Status = 'Cancelled' THEN 1 ELSE 0 END) AS Cancelled FROM Appointments GROUP BY DoctorID;

-- Task 5: Count appointments by fee band.
-- Expected: 3 rows, one per band.
SELECT CASE WHEN Fee < 2000 THEN 'Low'
            WHEN Fee < 3000 THEN 'Medium'
            ELSE 'High' END AS FeeBand,
       COUNT(*) AS AppointmentCount
FROM Appointments
GROUP BY CASE WHEN Fee < 2000 THEN 'Low'
              WHEN Fee < 3000 THEN 'Medium'
              ELSE 'High' END
ORDER BY FeeBand;
