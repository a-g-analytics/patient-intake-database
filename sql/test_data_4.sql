/*
ABOUT FAKE PERSON

tests edge cases, multiple entries into many tables, null info

*/
USE client_data;
GO

-- NOTE: provider data MUST BE ENTERED prior to any insurance data. 

-- all inserts must be handled in logical order, according to relationships. this order will ensure that everything updates properly.

INSERT INTO patient (patient_fname, patient_lname, patient_dob, patient_sex, patient_marital_status, patient_intake_date)
VALUES ('Liam', 'Boudreau', '1988-02-29', 'male', 'single', '2026-11-23');

INSERT INTO address (patient_id_fk, address_street, address_city, address_province, address_postal)
VALUES (4, '9 Water Street', 'Yarmouth', 'Nova Scotia', 'B5A 1A1');
INSERT INTO address (patient_id_fk, address_street, address_city, address_province, address_postal)
VALUES (4, '210 Main Street', 'Truro', 'Nova Scotia', 'B2N 4B1');

INSERT INTO phone (patient_id_fk, phone_type, phone_num) VALUES (4, 'mobile', '902-555-0150');
INSERT INTO phone (patient_id_fk, phone_type, phone_num) VALUES (4, 'home', '902-555-0151');
INSERT INTO phone (patient_id_fk, phone_type, phone_num) VALUES (4, 'work', '902-555-0152');

INSERT INTO employment (patient_id_fk, employment_current, employment_last_grade)
VALUES (4, 'unemployed', 'high school diploma');

INSERT INTO child (patient_id_fk, child_dob) VALUES (4, '2010-02-28');
INSERT INTO child (patient_id_fk, child_dob) VALUES (4, '2012-12-25');
INSERT INTO child (patient_id_fk, child_dob) VALUES (4, '2016-02-29');
INSERT INTO child (patient_id_fk, child_dob) VALUES (4, '2023-07-01');

INSERT INTO referral (patient_id_fk, referral_source)
VALUES (4, 'Walk-in');