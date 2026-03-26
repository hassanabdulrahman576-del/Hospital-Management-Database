CREATE DATABASE HospitalDB;
GO
USE HospitalDB;
GO
CREATE TABLE Consultant (
    Consultant_id INT PRIMARY KEY,
    Name NVARCHAR(100) NOT NULL
);
CREATE TABLE Drug (
    CodeNumber INT PRIMARY KEY,
    Recommended_Dosage NVARCHAR(50)
);
CREATE TABLE Nurse (
    Number INT PRIMARY KEY,
    Name NVARCHAR(100) NOT NULL,
    Address NVARCHAR(200)
);
CREATE TABLE Ward (
    Ward_ID INT PRIMARY KEY,
    Name NVARCHAR(50) NOT NULL,
    Supervisor_No INT, -- Foreign Key
    CONSTRAINT FK_Ward_Nurse FOREIGN KEY (Supervisor_No) REFERENCES Nurse(Number)
);
CREATE TABLE Patient (
    Patient_id INT PRIMARY KEY,
    Name NVARCHAR(100) NOT NULL,
    DOB DATE,
    Ward_ID INT, -- Foreign Key
    Assigned_Consultant_ID INT, -- Foreign Key
    CONSTRAINT FK_Patient_Ward FOREIGN KEY (Ward_ID) REFERENCES Ward(Ward_ID),
    CONSTRAINT FK_Patient_Consultant FOREIGN KEY (Assigned_Consultant_ID) REFERENCES Consultant(Consultant_id)
);
CREATE TABLE Examine (
    Patient_id INT,
    Consultant_id INT,
    PRIMARY KEY (Patient_id, Consultant_id), -- Composite PK
    CONSTRAINT FK_Examine_Patient FOREIGN KEY (Patient_id) REFERENCES Patient(Patient_id),
    CONSTRAINT FK_Examine_Consultant FOREIGN KEY (Consultant_id) REFERENCES Consultant(Consultant_id)
);
CREATE TABLE Gives_Medication (
    Log_ID INT IDENTITY(1,1) PRIMARY KEY, -- ID تلقائي للسجل
    Patient_id INT,
    Nurse_Number INT,
    Drug_Code INT,
    Dosage NVARCHAR(50),
    Date DATE,
    Time TIME,
    CONSTRAINT FK_Gives_Patient FOREIGN KEY (Patient_id) REFERENCES Patient(Patient_id),
    CONSTRAINT FK_Gives_Nurse FOREIGN KEY (Nurse_Number) REFERENCES Nurse(Number),
    CONSTRAINT FK_Gives_Drug FOREIGN KEY (Drug_Code) REFERENCES Drug(CodeNumber)
);
CREATE TABLE Drug_Brands (
    Drug_Code INT,
    BrandName NVARCHAR(100),
    PRIMARY KEY (Drug_Code, BrandName),
    CONSTRAINT FK_Brands_Drug FOREIGN KEY (Drug_Code) REFERENCES Drug(CodeNumber)
);