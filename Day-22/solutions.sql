-- Day 22 - Second and Third Normal Form - solutions (try first!)
USE HospitalDB;
GO

-- Task 1: Normalize this flat table to 3NF: HospitalVisits(VisitID, PatientName, PatientCity, DoctorName, DepartmentName, Medicine, VisitDate). Write the CREATE TABLE statements.
DROP TABLE IF EXISTS N_VisitMedicines;
DROP TABLE IF EXISTS N_Visits;
DROP TABLE IF EXISTS N_Medicines;
DROP TABLE IF EXISTS N_Doctors;
DROP TABLE IF EXISTS N_Departments;
DROP TABLE IF EXISTS N_Patients;

CREATE TABLE N_Patients (PatientID INT IDENTITY PRIMARY KEY, PatientName NVARCHAR(100) NOT NULL, PatientCity NVARCHAR(50) NULL);
CREATE TABLE N_Departments (DepartmentID INT IDENTITY PRIMARY KEY, DepartmentName NVARCHAR(50) NOT NULL UNIQUE);
CREATE TABLE N_Doctors (
    DoctorID INT IDENTITY PRIMARY KEY,
    DoctorName NVARCHAR(100) NOT NULL,
    DepartmentID INT NOT NULL REFERENCES N_Departments(DepartmentID)
);
CREATE TABLE N_Medicines (
    MedicineID INT IDENTITY PRIMARY KEY,
    MedicineName NVARCHAR(80) NOT NULL UNIQUE
);
CREATE TABLE N_Visits (
    VisitID INT IDENTITY PRIMARY KEY,
    PatientID INT NOT NULL REFERENCES N_Patients(PatientID),
    DoctorID INT NOT NULL REFERENCES N_Doctors(DoctorID),
    VisitDate DATE NOT NULL
);
CREATE TABLE N_VisitMedicines (
    VisitID INT NOT NULL REFERENCES N_Visits(VisitID) ON DELETE CASCADE,
    MedicineID INT NOT NULL REFERENCES N_Medicines(MedicineID),
    Dosage NVARCHAR(40) NULL,
    DurationDays INT NULL CHECK (DurationDays IS NULL OR DurationDays > 0),
    PRIMARY KEY (VisitID, MedicineID)
);

-- Task 2: Find the transitive dependency in Employees(EmpID, EmpName, DeptID, DeptName).
-- EmpID -> DeptID -> DeptName. Move DeptName to a Departments(DeptID, DeptName) table.

-- Task 3: Find the partial dependency in Enrollments(StudentID, CourseID, StudentName, Grade) with key (StudentID, CourseID).
-- StudentName depends only on StudentID. Move it to Students(StudentID, StudentName).

-- Task 4: Explain one case where denormalization is acceptable.
-- A reporting/analytics table that is refreshed nightly and is read far more often than it is written.

-- Task 5:
-- StudentName depends only on StudentID (partial dependency).
-- CourseName depends only on CourseID (partial dependency).
-- No transitive dependency is specified by the listed columns and assumptions.
