-- Day 21 - ER Diagrams and First Normal Form - solutions (try first!)
USE HospitalDB;
GO

-- Task 1: Draw an ER diagram for Patients, Doctors, Departments and Appointments (on paper or draw.io).
-- Deliverable: an image saved in this folder as erd-day21.png

-- Task 2: Convert a table with comma-separated phone numbers into 1NF (write the CREATE TABLE statements).
CREATE TABLE PatientPhones (
    PatientPhoneID INT IDENTITY(1,1) PRIMARY KEY,
    PatientID      INT NOT NULL REFERENCES Patients(PatientID),
    Phone          VARCHAR(20) NOT NULL
);

-- Task 3: Identify the many-to-many relationships in the hospital domain.
-- Doctor <-> Patient (resolved by Appointments)
-- Appointment <-> Medicine (resolved by Prescriptions)

-- Task 4: Write the relationship (1:1, 1:N, M:N) for: Department-Doctor, Patient-Bill, Appointment-Prescription.
-- Department-Doctor: 1:N
-- Patient-Bill: 1:N
-- Appointment-Prescription: 1:N

-- Task 5:
-- AppointmentID is the PK; PatientID and DoctorID are FKs.
-- In a 1:N relationship, the FK belongs on the N (child) side.
