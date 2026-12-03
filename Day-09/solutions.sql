-- Day 09 - INNER JOIN - solutions (try first!)
USE HospitalDB;
GO

-- Task 1: Doctor name with department name.
SELECT d.FullName, dep.DepartmentName FROM Doctors d INNER JOIN Departments dep ON d.DepartmentID = dep.DepartmentID;

-- Task 2: Appointment id, patient name, doctor name and date.
SELECT a.AppointmentID, p.FullName AS Patient, d.FullName AS Doctor, a.AppointmentDate FROM Appointments a JOIN Patients p ON a.PatientID = p.PatientID JOIN Doctors d ON a.DoctorID = d.DoctorID;

-- Task 3: Completed appointments with the patient's city.
SELECT a.AppointmentID, p.FullName, p.City FROM Appointments a JOIN Patients p ON a.PatientID = p.PatientID WHERE a.Status = 'Completed';

-- Task 4: Appointments with fee above 2500 and the doctor's name.
SELECT a.AppointmentID, d.FullName AS Doctor, a.Fee FROM Appointments a JOIN Doctors d ON a.DoctorID = d.DoctorID WHERE a.Fee > 2500;

-- Task 5: Number of Completed appointments per department.
-- Expected: 5 rows (departments with doctors); Radiology is absent because this is an INNER JOIN.
SELECT dep.DepartmentName, COUNT(*) AS CompletedCount
FROM Appointments a
JOIN Doctors d ON d.DoctorID = a.DoctorID
JOIN Departments dep ON dep.DepartmentID = d.DepartmentID
WHERE a.Status = 'Completed'
GROUP BY dep.DepartmentName
ORDER BY dep.DepartmentName;
