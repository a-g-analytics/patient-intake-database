/*
ABOUT FAKE PERSON

required fields only, no intake date (tests autofill constraint)

*/
USE client_data;
GO

-- NOTE: provider data MUST BE ENTERED prior to any insurance data. 

-- all inserts must be handled in logical order, according to relationships. this order will ensure that everything updates properly.

INSERT INTO patient (patient_fname, patient_lname, patient_dob, patient_sex)
VALUES ('Jordan', 'Pelletier', '2000-07-21', 'non-binary');

INSERT INTO address (patient_id_fk, address_street, address_city, address_province, address_postal)
VALUES (2, '88 Primrose Street', 'Antigonish', 'Nova Scotia', 'B2G 1R4');

INSERT INTO phone (patient_id_fk, phone_num)
VALUES (2, '902-555-0166');

INSERT INTO family (patient_id_fk, family_name, family_phone_num)
VALUES (2, 'Remy Pelletier', '902-555-0167');