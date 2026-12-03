-- Day 07 - HAVING and Order of Execution - solutions (try first!)
USE HospitalDB;
GO

-- Task 1: Doctors with more than 3 appointments.
SELECT DoctorID, COUNT(*) AS Cnt FROM Appointments GROUP BY DoctorID HAVING COUNT(*) > 3;

-- Task 2: Departments whose average salary is above 200000.
SELECT DepartmentID, AVG(Salary) AS AvgSalary FROM Doctors GROUP BY DepartmentID HAVING AVG(Salary) > 200000;

-- Task 3: Cities that have at least 3 patients.
SELECT City, COUNT(*) AS Cnt FROM Patients GROUP BY City HAVING COUNT(*) >= 3;

-- Task 4: Doctors with at least 2 COMPLETED appointments.
SELECT DoctorID, COUNT(*) AS Completed FROM Appointments WHERE Status = 'Completed' GROUP BY DoctorID HAVING COUNT(*) >= 2;

-- Task 5: Appointment statuses with at least 5 appointments.
-- Expected: 2 rows (Completed and Scheduled); Cancelled is below the threshold.
SELECT Status, COUNT(*) AS AppointmentCount
FROM Appointments
GROUP BY Status
HAVING COUNT(*) >= 5
ORDER BY Status;
