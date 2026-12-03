-- HospitalDB schema (SQL Server / T-SQL)
IF DB_ID('HospitalDB') IS NULL CREATE DATABASE HospitalDB;
GO
USE HospitalDB;
GO

DROP TABLE IF EXISTS Billing;
DROP TABLE IF EXISTS Prescriptions;
DROP TABLE IF EXISTS Appointments;
DROP TABLE IF EXISTS Patients;
DROP TABLE IF EXISTS Doctors;
DROP TABLE IF EXISTS Departments;
GO

CREATE TABLE Departments (
    DepartmentID   INT IDENTITY(1,1) PRIMARY KEY,
    DepartmentName NVARCHAR(50) NOT NULL UNIQUE
);

CREATE TABLE Doctors (
    DoctorID       INT IDENTITY(1,1) PRIMARY KEY,
    FullName       NVARCHAR(100) NOT NULL,
    Specialization NVARCHAR(60)  NOT NULL,
    DepartmentID   INT NOT NULL REFERENCES Departments(DepartmentID),
    Salary         DECIMAL(10,2) NOT NULL CHECK (Salary > 0),
    HireDate       DATE NOT NULL,
    SupervisorID   INT NULL REFERENCES Doctors(DoctorID)
);

CREATE TABLE Patients (
    PatientID INT IDENTITY(1,1) PRIMARY KEY,
    FullName  NVARCHAR(100) NOT NULL,
    Gender    CHAR(1) NOT NULL CHECK (Gender IN ('M','F')),
    DOB       DATE NOT NULL,
    City      NVARCHAR(50) NOT NULL,
    Phone     VARCHAR(20) NULL
);

CREATE TABLE Appointments (
    AppointmentID   INT IDENTITY(1,1) PRIMARY KEY,
    PatientID       INT NOT NULL REFERENCES Patients(PatientID),
    DoctorID        INT NOT NULL REFERENCES Doctors(DoctorID),
    AppointmentDate DATE NOT NULL,
    Status          VARCHAR(15) NOT NULL DEFAULT 'Scheduled'
                    CHECK (Status IN ('Scheduled','Completed','Cancelled')),
    Fee             DECIMAL(8,2) NOT NULL
);

CREATE TABLE Prescriptions (
    PrescriptionID INT IDENTITY(1,1) PRIMARY KEY,
    AppointmentID  INT NOT NULL REFERENCES Appointments(AppointmentID) ON DELETE CASCADE,
    MedicineName   NVARCHAR(80) NOT NULL,
    Dosage         NVARCHAR(40) NOT NULL,
    DurationDays   INT NOT NULL
);

CREATE TABLE Billing (
    BillID    INT IDENTITY(1,1) PRIMARY KEY,
    PatientID INT NOT NULL REFERENCES Patients(PatientID),
    Amount    DECIMAL(10,2) NOT NULL,
    BillDate  DATE NOT NULL,
    IsPaid    BIT NOT NULL DEFAULT 0
);
GO
