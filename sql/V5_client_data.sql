CREATE DATABASE client_data
GO

--go statement "batches" commands and identifies when one batch of commands is complete, so next batch of commands should begin separately

USE client_data;
GO

-- table 1 script

--create table

--purpose: primary table for patient info

CREATE TABLE patient (
    patient_id_pk INT IDENTITY(1,1) PRIMARY KEY,
    patient_fname [VARCHAR](100) NOT NULL,
    patient_lname [VARCHAR](100) NOT NULL,
    patient_dob [DATE] NOT NULL,
    patient_sex [VARCHAR](20) NOT NULL,
    patient_marital_status [VARCHAR](20),
    patient_intake_date [DATE] NOT NULL
);
GO

--table 2 script

CREATE TABLE address
(
	address_id_pk INT IDENTITY(1,1) PRIMARY KEY,
	patient_id_fk INT NOT NULL,
	address_street VARCHAR(100) NOT NULL,
	address_city VARCHAR(50) NOT NULL,
	address_province VARCHAR(50) NOT NULL,
	address_postal VARCHAR(15) NOT NULL
);
GO

--table 3 script

-- create table

-- purpose: stores phone numbers associated with individual patients

CREATE TABLE phone (
    phone_id_pk INT IDENTITY(1,1) PRIMARY KEY,
    patient_id_fk INT NOT NULL,
    phone_type VARCHAR(30),
    phone_num VARCHAR(20) NOT NULL
);
GO

--table 4 script

-- create table
-- purpose: patient contact information

CREATE TABLE family (
    family_id_pk INT IDENTITY(1,1) PRIMARY KEY,
    patient_id_fk INT NOT NULL,
    family_name VARCHAR(100) NOT NULL,
    family_type VARCHAR(50),
    family_phone_num VARCHAR(15) NOT NULL
);
GO

--table 5 script

CREATE TABLE employment 
(
	employment_id_pk INT IDENTITY(1,1) PRIMARY KEY,
	patient_id_fk INT NOT NULL,
	employment_current VARCHAR(100),
    employment_occupation VARCHAR(100),
    employment_company VARCHAR(100),
    employment_last_5_years VARCHAR(100),
    employment_last_grade VARCHAR(100)
);
GO

--table 6 script

--create table

--purpose: if the patient has insurance, this holds their insurance info

CREATE TABLE insurance (
    insurance_id_pk INT IDENTITY(1,1) PRIMARY KEY,
    patient_id_fk INT NOT NULL,
    provider_id_fk INT NOT NULL,
    insurance_type VARCHAR(100) NOT NULL,
    insurance_group_num VARCHAR(50),
    insurance_member_id VARCHAR(50) NOT NULL
);
GO

--table 7 script

--create table

--purpose: table containing all info about specific associated insurance providers

CREATE TABLE provider (
    provider_id_pk INT IDENTITY(1,1) PRIMARY KEY,
    provider_name VARCHAR(100) NOT NULL,
    provider_phone VARCHAR(20) NOT NULL,
    provider_address VARCHAR(50) NOT NULL,
    provider_city VARCHAR(50) NOT NULL,
    provider_province VARCHAR(50) NOT NULL,
    provider_postal VARCHAR(15) NOT NULL
);
GO

--table 8 script

CREATE TABLE referral (
    referral_id_pk INT IDENTITY(1,1) PRIMARY KEY,
    patient_id_fk INT NOT NULL,
    referral_source VARCHAR(150) NOT NULL
);
GO

--table 9 script

-- create table

-- purpose: stores individual child records associated with each patient

CREATE TABLE child (
    child_id_pk INT IDENTITY(1,1) PRIMARY KEY,
    patient_id_fk INT NOT NULL,
    child_dob DATE NOT NULL
);
GO

--constraints

-- CHILD TABLE
-- Foreign key linking child records to patients
-- ON UPDATE CASCADE: Automatically updates the patient ID in child records if the patient ID changes.
-- ON DELETE CASCADE: Automatically deletes associated child records if the patient record is deleted.

ALTER TABLE child
ADD CONSTRAINT fk_child_patient
FOREIGN KEY (patient_id_fk)
REFERENCES patient (patient_id_pk)
ON UPDATE CASCADE
ON DELETE CASCADE;
GO

-- INSURANCE TABLE (PATIENT)
-- Foreign key linking insurance records to patients
-- ON UPDATE CASCADE: Automatically updates the patient ID in insurance records if the patient ID changes.
-- ON DELETE CASCADE: Automatically deletes associated insurance records if the patient record is deleted.

ALTER TABLE insurance
ADD CONSTRAINT fk_patient_id_patient
FOREIGN KEY (patient_id_fk)
REFERENCES patient(patient_id_pk)
ON UPDATE CASCADE
ON DELETE CASCADE;
GO

-- INSURANCE TABLE (PROVIDER)
-- Foreign key linking insurance records to insurance providers

ALTER TABLE insurance
ADD CONSTRAINT fk_provider_id_provider
FOREIGN KEY (provider_id_fk)
REFERENCES provider (provider_id_pk);
GO

-- PHONE TABLE
-- Foreign key linking phone records to patients
-- ON UPDATE CASCADE: Automatically updates the patient ID in phone records if the patient ID changes.
-- ON DELETE CASCADE: Automatically deletes associated phone records if the patient record is deleted.

ALTER TABLE phone
ADD CONSTRAINT fk_phone_patient
FOREIGN KEY (patient_id_fk)
REFERENCES patient (patient_id_pk)
ON UPDATE CASCADE
ON DELETE CASCADE;
GO

-- ADDRESS TABLE
-- Foreign key linking address records to patients
-- ON UPDATE CASCADE: Automatically updates the patient ID in address records if the patient ID changes.
-- ON DELETE CASCADE: Automatically deletes associated address records if the patient record is deleted.

ALTER TABLE address
ADD CONSTRAINT fk_address_patient
FOREIGN KEY (patient_id_fk)
REFERENCES patient (patient_id_pk)
ON UPDATE CASCADE
ON DELETE CASCADE;
GO

-- FAMILY TABLE
-- Foreign key linking family records to patients
-- ON UPDATE CASCADE: Automatically updates the patient ID in family records if the patient ID changes.
-- ON DELETE CASCADE: Automatically deletes associated family records if the patient record is deleted.

ALTER TABLE family
ADD CONSTRAINT fk_family_patient
FOREIGN KEY (patient_id_fk)
REFERENCES patient (patient_id_pk)
ON UPDATE CASCADE
ON DELETE CASCADE;
GO

-- EMPLOYMENT TABLE
-- Foreign key linking employment records to patients
-- ON UPDATE CASCADE: Automatically updates the patient ID in employment records if the patient ID changes.
-- ON DELETE CASCADE: Automatically deletes associated employment records if the patient record is deleted.

ALTER TABLE employment
ADD CONSTRAINT fk_employment_patient
FOREIGN KEY (patient_id_fk)
REFERENCES patient (patient_id_pk)
ON UPDATE CASCADE
ON DELETE CASCADE;
GO

-- REFERRAL TABLE
-- Foreign key linking referral records to patients
-- ON UPDATE CASCADE: Automatically updates the patient ID in referral records if the patient ID changes.
-- ON DELETE CASCADE: Automatically deletes associated referral records if the patient record is deleted.

ALTER TABLE referral
ADD CONSTRAINT fk_referral_patient
FOREIGN KEY (patient_id_fk)
REFERENCES patient (patient_id_pk)
ON UPDATE CASCADE
ON DELETE CASCADE;
GO

--if no date is entered for intake_date, defaults to today
ALTER TABLE patient
ADD CONSTRAINT DF_patient_date
DEFAULT GETDATE() FOR patient_intake_date;
GO

-- enforces unique provider names, so if a client form has an insurance provider that already exists, it does not re-enter the provider in the table
--only NEW providers get successfully inserted
ALTER TABLE provider
ADD CONSTRAINT uniq_provider_name UNIQUE (provider_name);
GO