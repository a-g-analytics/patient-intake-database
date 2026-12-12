/*
ABOUT FAKE PERSON

tests all tables, has multiple entries into our "many" tables

*/

USE client_data;
GO

-- NOTE: provider data MUST BE ENTERED prior to any insurance data. 

-- all inserts must be handled in logical order, according to relationships. this order will ensure that everything updates properly.

INSERT INTO patient (patient_fname, patient_lname, patient_dob, patient_sex, patient_marital_status, patient_intake_date)
VALUES ('Catherine', 'MacIsaac', '1984-03-12', 'female', 'married', '2026-11-02');

INSERT INTO address (patient_id_fk, address_street, address_city, address_province, address_postal)
VALUES (1, '318 Portland Street', 'Dartmouth', 'Nova Scotia', 'B2Y 1J1');

INSERT INTO phone (patient_id_fk, phone_type, phone_num)
VALUES (1, 'mobile', '902-555-0142');
INSERT INTO phone (patient_id_fk, phone_type, phone_num)
VALUES (1, 'work', '902-555-0177');

INSERT INTO family (patient_id_fk, family_name, family_type, family_phone_num)
VALUES (1, 'Alasdair MacIsaac', 'spouse', '902-555-0143');
INSERT INTO family (patient_id_fk, family_name, family_type, family_phone_num)
VALUES (1, 'Morag Campbell', 'mother', '902-555-0188');

INSERT INTO employment (patient_id_fk, employment_current, employment_occupation, employment_company, employment_last_5_years, employment_last_grade)
VALUES (1, 'employed', 'registered nurse', 'Nova Scotia Health', 'registered nurse', 'bachelor''s degree');

INSERT INTO child (patient_id_fk, child_dob) VALUES (1, '2011-06-18');
INSERT INTO child (patient_id_fk, child_dob) VALUES (1, '2014-09-02');
INSERT INTO child (patient_id_fk, child_dob) VALUES (1, '2019-01-27');

INSERT INTO referral (patient_id_fk, referral_source)
VALUES (1, 'Dr. Helen Wu');

-- these provider entries only append the table IF they are new, if they are duplicate (based on unique constraint for provider_name) it will throw an error and not insert

INSERT INTO provider (provider_name, provider_phone, provider_address, provider_city, provider_province, provider_postal)
VALUES ('Nova Scotia MSI', '902-555-0100', '1894 Barrington Street', 'Halifax', 'Nova Scotia', 'B3J 2A8');

INSERT INTO provider (provider_name, provider_phone, provider_address, provider_city, provider_province, provider_postal)
VALUES ('Medavie Blue Cross', '902-555-0110', '644 Main Street', 'Moncton', 'New Brunswick', 'E1C 1E2');

--once provider info is in database, can add insurance info

INSERT INTO insurance (patient_id_fk, provider_id_fk, insurance_type, insurance_group_num, insurance_member_id)
VALUES (1, 1, 'Provincial', NULL, '5503128841');
INSERT INTO insurance (patient_id_fk, provider_id_fk, insurance_type, insurance_group_num, insurance_member_id)
VALUES (1, 2, 'Private - employer', 'NSH-4471', 'MB-20938475');
INSERT INTO insurance (patient_id_fk, provider_id_fk, insurance_type, insurance_group_num, insurance_member_id)
VALUES (1, 2, 'Private - spouse', 'HRM-2208', 'MB-77412960');