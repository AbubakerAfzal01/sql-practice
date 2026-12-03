-- Day 27 - Views and Stored Procedures - solutions (try first!)
USE HospitalDB;
GO

-- Task 1: Create a view of unpaid bills with patient names.
CREATE OR ALTER VIEW vw_UnpaidBills AS
SELECT b.BillID, p.FullName AS Patient, b.Amount, b.BillDate FROM Billing b JOIN Patients p ON b.PatientID = p.PatientID WHERE b.IsPaid = 0;
GO
SELECT * FROM vw_UnpaidBills;

-- Task 2: Create a procedure to book an appointment with parameters.
CREATE OR ALTER PROCEDURE usp_BookAppointment @PatientID INT, @DoctorID INT, @Date DATE, @Fee DECIMAL(8,2) AS
BEGIN
    SET NOCOUNT ON;
    INSERT INTO Appointments (PatientID, DoctorID, AppointmentDate, Fee) VALUES (@PatientID, @DoctorID, @Date, @Fee);
    SELECT SCOPE_IDENTITY() AS NewAppointmentID;
END;
GO
EXEC usp_BookAppointment @PatientID = 1, @DoctorID = 1, @Date = '2026-12-20', @Fee = 3000;

-- Task 3: Create a procedure returning revenue between two dates.
CREATE OR ALTER PROCEDURE usp_RevenueBetween @From DATE, @To DATE AS
BEGIN
    SET NOCOUNT ON;
    SELECT SUM(Fee) AS Revenue FROM Appointments WHERE Status = 'Completed' AND AppointmentDate BETWEEN @From AND @To;
END;
GO
EXEC usp_RevenueBetween '2026-10-01', '2026-11-30';

-- Task 4: Create a view of doctors with department name and appointment count.
CREATE OR ALTER VIEW vw_DoctorSummary AS
SELECT d.DoctorID, d.FullName, dep.DepartmentName, COUNT(a.AppointmentID) AS Appointments FROM Doctors d JOIN Departments dep ON d.DepartmentID = dep.DepartmentID LEFT JOIN Appointments a ON a.DoctorID = d.DoctorID GROUP BY d.DoctorID, d.FullName, dep.DepartmentName;
GO
SELECT * FROM vw_DoctorSummary;
GO

-- Task 5: Appointments for one patient in a date range.
CREATE OR ALTER PROCEDURE usp_PatientAppointmentsInRange
    @PatientID INT,
    @From DATE,
    @To DATE
AS
BEGIN
    SET NOCOUNT ON;
    SELECT AppointmentID, AppointmentDate, Status, Fee
    FROM Appointments
    WHERE PatientID = @PatientID
      AND AppointmentDate >= @From
      AND AppointmentDate < DATEADD(DAY, 1, @To)
    ORDER BY AppointmentDate, AppointmentID;
END;
GO
-- Expected: 4 rows for PatientID 1 in the 2026-09-01 through 2026-12-31 range.
EXEC usp_PatientAppointmentsInRange
    @PatientID = 1, @From = '2026-09-01', @To = '2026-12-31';
