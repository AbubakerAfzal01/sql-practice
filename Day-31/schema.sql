-- Day 31 capstone schema. Run in a disposable SQL Server instance/database.
IF DB_ID('HospitalDB') IS NULL CREATE DATABASE HospitalDB;
GO
USE HospitalDB;
GO

DROP TABLE IF EXISTS AdmissionNurses;
DROP TABLE IF EXISTS Admissions;
DROP TABLE IF EXISTS Prescriptions;
DROP TABLE IF EXISTS Billing;
DROP TABLE IF EXISTS Appointments;
DROP TABLE IF EXISTS Nurses;
DROP TABLE IF EXISTS Rooms;
DROP TABLE IF EXISTS Medicines;
DROP TABLE IF EXISTS Patients;
DROP TABLE IF EXISTS Doctors;
DROP TABLE IF EXISTS Departments;
GO

CREATE TABLE Departments (
    DepartmentID INT IDENTITY(1,1) PRIMARY KEY,
    DepartmentName NVARCHAR(50) NOT NULL UNIQUE
);

CREATE TABLE Doctors (
    DoctorID INT IDENTITY(1,1) PRIMARY KEY,
    FullName NVARCHAR(100) NOT NULL,
    Specialization NVARCHAR(60) NOT NULL,
    DepartmentID INT NOT NULL REFERENCES Departments(DepartmentID),
    Salary DECIMAL(10,2) NOT NULL CHECK (Salary > 0),
    HireDate DATE NOT NULL,
    SupervisorID INT NULL REFERENCES Doctors(DoctorID)
);

CREATE TABLE Patients (
    PatientID INT IDENTITY(1,1) PRIMARY KEY,
    FullName NVARCHAR(100) NOT NULL,
    Gender CHAR(1) NOT NULL CHECK (Gender IN ('M','F')),
    DOB DATE NOT NULL,
    City NVARCHAR(50) NOT NULL,
    Phone VARCHAR(20) NULL
);

CREATE TABLE Medicines (
    MedicineID INT IDENTITY(1,1) PRIMARY KEY,
    MedicineName NVARCHAR(80) NOT NULL UNIQUE,
    UnitPrice DECIMAL(8,2) NOT NULL CHECK (UnitPrice >= 0)
);

CREATE TABLE Rooms (
    RoomID INT IDENTITY(1,1) PRIMARY KEY,
    RoomNo VARCHAR(10) NOT NULL UNIQUE,
    Capacity INT NOT NULL CHECK (Capacity > 0),
    IsAvailable BIT NOT NULL DEFAULT 1
);

CREATE TABLE Nurses (
    NurseID INT IDENTITY(1,1) PRIMARY KEY,
    FullName NVARCHAR(100) NOT NULL,
    DepartmentID INT NOT NULL REFERENCES Departments(DepartmentID)
);

CREATE TABLE Appointments (
    AppointmentID INT IDENTITY(1,1) PRIMARY KEY,
    PatientID INT NOT NULL REFERENCES Patients(PatientID),
    DoctorID INT NOT NULL REFERENCES Doctors(DoctorID),
    AppointmentDate DATE NOT NULL,
    Status VARCHAR(15) NOT NULL DEFAULT 'Scheduled'
        CHECK (Status IN ('Scheduled','Completed','Cancelled')),
    Fee DECIMAL(8,2) NOT NULL CHECK (Fee >= 0)
);

CREATE TABLE Prescriptions (
    PrescriptionID INT IDENTITY(1,1) PRIMARY KEY,
    AppointmentID INT NOT NULL REFERENCES Appointments(AppointmentID) ON DELETE CASCADE,
    MedicineID INT NOT NULL REFERENCES Medicines(MedicineID),
    Dosage NVARCHAR(40) NOT NULL,
    DurationDays INT NOT NULL CHECK (DurationDays > 0)
);

CREATE TABLE Billing (
    BillID INT IDENTITY(1,1) PRIMARY KEY,
    AppointmentID INT NOT NULL UNIQUE REFERENCES Appointments(AppointmentID),
    Amount DECIMAL(10,2) NOT NULL CHECK (Amount >= 0),
    BillDate DATE NOT NULL,
    IsPaid BIT NOT NULL DEFAULT 0
);

CREATE TABLE Admissions (
    AdmissionID INT IDENTITY(1,1) PRIMARY KEY,
    PatientID INT NOT NULL REFERENCES Patients(PatientID),
    RoomID INT NOT NULL REFERENCES Rooms(RoomID),
    AdmitDate DATE NOT NULL,
    DischargeDate DATE NULL,
    CHECK (DischargeDate IS NULL OR DischargeDate >= AdmitDate)
);

CREATE TABLE AdmissionNurses (
    AdmissionID INT NOT NULL REFERENCES Admissions(AdmissionID) ON DELETE CASCADE,
    NurseID INT NOT NULL REFERENCES Nurses(NurseID),
    PRIMARY KEY (AdmissionID, NurseID)
);
GO
