-- SQL Server. Run the whole script once in SSMS.
-- Before running: put the five CSV files in C:\hospital_project
CREATE DATABASE hospital;
GO
USE hospital;
GO

CREATE TABLE patients (
  id VARCHAR(36) PRIMARY KEY, birthdate DATE, deathdate DATE, prefix NVARCHAR(20),
  first NVARCHAR(100), last NVARCHAR(100), suffix NVARCHAR(20), maiden NVARCHAR(100),
  marital NVARCHAR(10), race NVARCHAR(50), ethnicity NVARCHAR(50), gender NVARCHAR(10),
  birthplace NVARCHAR(200), address NVARCHAR(200), city NVARCHAR(100),
  state NVARCHAR(50), county NVARCHAR(100), zip VARCHAR(10),
  lat DECIMAL(18,12), lon DECIMAL(18,12)
);

CREATE TABLE organizations (
  id VARCHAR(36) PRIMARY KEY, name NVARCHAR(200), address NVARCHAR(200),
  city NVARCHAR(100), state NVARCHAR(50), zip VARCHAR(10),
  lat DECIMAL(18,12), lon DECIMAL(18,12)
);

CREATE TABLE payers (
  id VARCHAR(36) PRIMARY KEY, name NVARCHAR(100), address NVARCHAR(200),
  city NVARCHAR(100), state_headquartered NVARCHAR(10), zip VARCHAR(10),
  phone VARCHAR(30)
);

CREATE TABLE encounters (
  id VARCHAR(36) PRIMARY KEY, start DATETIMEOFFSET(0), stop DATETIMEOFFSET(0),
  patient VARCHAR(36) REFERENCES patients(id),
  organization VARCHAR(36) REFERENCES organizations(id),
  payer VARCHAR(36) REFERENCES payers(id),
  encounterclass VARCHAR(20), code VARCHAR(20), description NVARCHAR(200),
  base_encounter_cost DECIMAL(12,2), total_claim_cost DECIMAL(12,2),
  payer_coverage DECIMAL(12,2), reasoncode VARCHAR(20), reasondescription NVARCHAR(200)
);

CREATE TABLE procedures (
  start DATETIMEOFFSET(0), stop DATETIMEOFFSET(0),
  patient VARCHAR(36) REFERENCES patients(id),
  encounter VARCHAR(36) REFERENCES encounters(id),
  code VARCHAR(20), description NVARCHAR(200), base_cost DECIMAL(12,2),
  reasoncode VARCHAR(20), reasondescription NVARCHAR(200)
);
GO

BULK INSERT patients FROM 'C:\hospital_project\patients.csv'
WITH (FORMAT = 'CSV', FIRSTROW = 2, ROWTERMINATOR = '0x0a', CODEPAGE = '65001', CHECK_CONSTRAINTS);

BULK INSERT organizations FROM 'C:\hospital_project\organizations.csv'
WITH (FORMAT = 'CSV', FIRSTROW = 2, ROWTERMINATOR = '0x0a', CODEPAGE = '65001', CHECK_CONSTRAINTS);

BULK INSERT payers FROM 'C:\hospital_project\payers.csv'
WITH (FORMAT = 'CSV', FIRSTROW = 2, ROWTERMINATOR = '0x0a', CODEPAGE = '65001', CHECK_CONSTRAINTS);

-- The last line of this file has no line break and is skipped, so add it here
INSERT INTO payers (id, name)
VALUES ('b1c428d6-4f07-31e0-90f0-68ffa6ff8c76', 'NO_INSURANCE');

BULK INSERT encounters FROM 'C:\hospital_project\encounters.csv'
WITH (FORMAT = 'CSV', FIRSTROW = 2, ROWTERMINATOR = '0x0a', CODEPAGE = '65001', CHECK_CONSTRAINTS);

BULK INSERT procedures FROM 'C:\hospital_project\procedures.csv'
WITH (FORMAT = 'CSV', FIRSTROW = 2, ROWTERMINATOR = '0x0a', CODEPAGE = '65001', CHECK_CONSTRAINTS);

-- Same for the last procedure
INSERT INTO procedures (start, stop, patient, encounter, code, description, base_cost)
VALUES ('2022-01-29T20:35:37Z', '2022-01-29T21:08:12Z', 'ff1b3c26-53a6-4590-ce79-a3f7269274ea',
        '01b57f06-cebe-a3e4-4423-a796ffb0c35d', '710824005',
        'Assessment of health and social care needs (procedure)', 431);
