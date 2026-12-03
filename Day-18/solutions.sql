-- Day 18 - Data Types and Constraints - solutions (try first!)
USE HospitalDB;
GO

-- Task 1: Create a Medicines table: MedicineID (identity PK), MedicineName (unique, required), UnitPrice (decimal, must be >= 0), InStock (bit, default 1).
DROP TABLE IF EXISTS Medicines;
CREATE TABLE Medicines (
    MedicineID   INT IDENTITY(1,1) PRIMARY KEY,
    MedicineName NVARCHAR(80) NOT NULL UNIQUE,
    UnitPrice    DECIMAL(8,2) NOT NULL CHECK (UnitPrice >= 0),
    InStock      BIT NOT NULL DEFAULT 1
);

-- Task 2: Create a Rooms table with a unique room number and a capacity check.
DROP TABLE IF EXISTS Rooms;
CREATE TABLE Rooms (
    RoomID      INT IDENTITY(1,1) PRIMARY KEY,
    RoomNo      VARCHAR(10) NOT NULL UNIQUE,
    Capacity    INT NOT NULL CHECK (Capacity > 0),
    IsAvailable BIT NOT NULL DEFAULT 1
);

-- Task 3: Add a Floor column (nullable) to Rooms and then drop it.
ALTER TABLE Rooms ADD Floor INT NULL;
ALTER TABLE Rooms DROP COLUMN Floor;

-- Task 4: In your notes explain why Phone is VARCHAR and not INT.
-- Phone numbers can start with 0, contain + or -, and are never used in calculations.

-- Task 5: Add a nullable Manufacturer column to Medicines, then drop it.
ALTER TABLE Medicines ADD Manufacturer NVARCHAR(80) NULL;
ALTER TABLE Medicines DROP COLUMN Manufacturer;
