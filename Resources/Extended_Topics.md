# Optional SQL Server Topics

These are short follow-up topics, not additional required days. Use a disposable database and ask an administrator before changing shared server settings.

## 1. Temporary tables

Local temporary tables start with `#` and are visible only to the current session.

```sql
SELECT PatientID, FullName
INTO #SelectedPatients
FROM Patients
WHERE City = 'Lahore';

SELECT * FROM #SelectedPatients;
DROP TABLE #SelectedPatients;
```

They are useful when an intermediate result must be reused or indexed. A CTE is usually simpler for a single statement.

## 2. User-defined functions

A scalar function returns one value and can be called in a query. Avoid assuming it is always faster than an equivalent expression.

```sql
CREATE OR ALTER FUNCTION dbo.fn_FeeWithTax (@Fee DECIMAL(8,2))
RETURNS DECIMAL(10,2)
AS
BEGIN
    RETURN @Fee * 1.10;
END;
GO

SELECT dbo.fn_FeeWithTax(Fee) AS FeeWithTax
FROM Appointments;
GO
DROP FUNCTION dbo.fn_FeeWithTax;
```

## 3. Triggers

A DML trigger runs automatically after or instead of a table change. The `inserted` and `deleted` pseudo-tables may contain multiple rows, so write set-based logic.

```sql
CREATE TABLE AppointmentAudit (
    AuditID INT IDENTITY PRIMARY KEY,
    AppointmentID INT NOT NULL,
    OldStatus VARCHAR(15) NULL,
    NewStatus VARCHAR(15) NULL,
    ChangedAt DATETIME2 NOT NULL DEFAULT SYSUTCDATETIME()
);
GO

CREATE OR ALTER TRIGGER dbo.trg_Appointments_StatusAudit
ON dbo.Appointments
AFTER UPDATE
AS
BEGIN
    SET NOCOUNT ON;

    INSERT INTO dbo.AppointmentAudit (AppointmentID, OldStatus, NewStatus)
    SELECT i.AppointmentID, d.Status, i.Status
    FROM inserted i
    JOIN deleted d ON d.AppointmentID = i.AppointmentID
    WHERE i.Status <> d.Status;
END;
GO
```

Triggers add hidden behavior and can complicate transactions; prefer constraints or explicit procedures when they fit.

## 4. PIVOT

`PIVOT` turns values from rows into columns. The output columns must be listed explicitly.

```sql
SELECT DepartmentName, [Scheduled], [Completed], [Cancelled]
FROM
(
    SELECT dep.DepartmentName, a.Status, a.AppointmentID
    FROM Appointments a
    JOIN Doctors d ON d.DoctorID = a.DoctorID
    JOIN Departments dep ON dep.DepartmentID = d.DepartmentID
) AS SourceRows
PIVOT
(
    COUNT(AppointmentID)
    FOR Status IN ([Scheduled], [Completed], [Cancelled])
) AS StatusPivot;
```

Conditional aggregation with `SUM(CASE...)` is often easier to read and extend.

## 5. Backup and restore

Backups need an accessible server-side path and appropriate SQL Server permissions. Replace the sample path with a path configured for your SQL Server service; this is not necessarily a path on your workstation.

```sql
BACKUP DATABASE HospitalDB
TO DISK = 'C:\SqlBackups\HospitalDB.bak'
WITH INIT, CHECKSUM;

RESTORE VERIFYONLY
FROM DISK = 'C:\SqlBackups\HospitalDB.bak'
WITH CHECKSUM;
```

Do not restore over a database containing data you need. A successful `VERIFYONLY` is not a substitute for periodically testing a real restore.

## 6. Permissions

Grant only the minimum permission needed. Create the database user/role through your administrator-approved setup before granting access.

```sql
CREATE ROLE HospitalReadOnly;
GRANT SELECT ON dbo.Patients TO HospitalReadOnly;
GRANT SELECT ON dbo.Appointments TO HospitalReadOnly;
-- Add an already-created database user to the role:
-- ALTER ROLE HospitalReadOnly ADD MEMBER [ExistingDatabaseUser];
```

Avoid granting `db_owner` or server-wide permissions for routine application access.
