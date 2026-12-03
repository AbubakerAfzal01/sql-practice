-- Day 28 - Transactions and ACID - solutions (try first!)
USE HospitalDB;
GO

-- Task 1: Write a transaction that books an appointment and creates its bill; roll back on any error.
DECLARE @ReferenceDate DATE = '2026-12-31';
BEGIN TRY
    BEGIN TRAN;
    INSERT INTO Appointments (PatientID, DoctorID, AppointmentDate, Status, Fee) VALUES (1, 1, '2026-12-22', 'Scheduled', 3000);
    INSERT INTO Billing (PatientID, Amount, BillDate, IsPaid) VALUES (1, 3000, '2026-12-22', 0);
    COMMIT;
END TRY
BEGIN CATCH
    IF @@TRANCOUNT > 0 ROLLBACK;
    SELECT ERROR_MESSAGE() AS ErrorMessage;
END CATCH;

-- Task 2: Demonstrate a failing transaction that rolls back (use an invalid PatientID).
BEGIN TRY
    BEGIN TRAN;
    UPDATE Billing SET IsPaid = 1 WHERE BillID = 1;
    INSERT INTO Billing (PatientID, Amount, BillDate) VALUES (999, 500, @ReferenceDate);
    COMMIT;
END TRY
BEGIN CATCH
    IF @@TRANCOUNT > 0 ROLLBACK;
    SELECT ERROR_MESSAGE() AS ErrorMessage;
END CATCH;
SELECT IsPaid FROM Billing WHERE BillID = 1;   -- unchanged

-- Task 3: Use a savepoint to undo only part of a transaction.
BEGIN TRAN;
UPDATE Doctors SET Salary = Salary + 1 WHERE DoctorID = 1;
SAVE TRANSACTION sp1;
UPDATE Doctors SET Salary = Salary + 1000000 WHERE DoctorID = 2;
ROLLBACK TRANSACTION sp1;
COMMIT;

-- Task 4: Open two SSMS windows and observe blocking; then explain dirty read vs non-repeatable read in your own words.
-- See the blocking demo in notes. Write your explanation as comments here.

-- Task 5: Demonstrate rollback without leaving a change behind.
BEGIN TRAN;
UPDATE Doctors SET Salary = Salary + 1000 WHERE DoctorID = 1;
SELECT Salary AS TemporarySalary FROM Doctors WHERE DoctorID = 1;
ROLLBACK;
SELECT Salary AS RestoredSalary FROM Doctors WHERE DoctorID = 1;
-- Expected: RestoredSalary is 320000, same as the starting data.
