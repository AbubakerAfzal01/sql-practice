-- Day 10 - LEFT JOIN - solutions (try first!)
USE HospitalDB;
GO

-- Task 1: Patients who never booked an appointment.
SELECT p.PatientID, p.FullName FROM Patients p LEFT JOIN Appointments a ON p.PatientID = a.PatientID WHERE a.AppointmentID IS NULL;

-- Task 2: All departments with their doctors (include empty departments).
SELECT dep.DepartmentName, d.FullName FROM Departments dep LEFT JOIN Doctors d ON dep.DepartmentID = d.DepartmentID;

-- Task 3: Doctors with no Scheduled appointments.
-- Expected: columns FullName; 1 row: Dr. Usman Ali.
SELECT d.FullName
FROM Doctors d
LEFT JOIN Appointments a
    ON d.DoctorID = a.DoctorID
   AND a.Status = 'Scheduled'
WHERE a.AppointmentID IS NULL;

-- Task 4: Number of appointments per patient, including patients with 0.
-- Expected: columns FullName, Appointments; 20 rows; patients 17-20 have 0.
SELECT p.FullName, COUNT(a.AppointmentID) AS Appointments FROM Patients p LEFT JOIN Appointments a ON p.PatientID = a.PatientID GROUP BY p.PatientID, p.FullName ORDER BY Appointments DESC;

-- Task 5: Patients with no Completed appointments.
-- Expected: columns PatientID, FullName; includes patients with no appointment and
-- patients whose only appointments are Scheduled or Cancelled.
SELECT p.PatientID, p.FullName
FROM Patients p
LEFT JOIN Appointments a
    ON a.PatientID = p.PatientID
   AND a.Status = 'Completed'
WHERE a.AppointmentID IS NULL
ORDER BY p.PatientID;

-- Task 6 (Challenge): Rewrite Task 1 with NOT EXISTS.
-- Expected: same PatientID and FullName set as Task 1.
SELECT p.PatientID, p.FullName
FROM Patients p
WHERE NOT EXISTS
(
    SELECT 1
    FROM Appointments a
    WHERE a.PatientID = p.PatientID
);
