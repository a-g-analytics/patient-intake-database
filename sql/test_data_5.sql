/*

this tests inserts that SHOULD fail

*/
USE client_data;
GO

-- child for a patient that does not exist (foreign key error)
INSERT INTO child (patient_id_fk, child_dob)
VALUES (99, '2015-01-01');

-- insurance for a provider that does not exist (foreign key error)
INSERT INTO insurance (patient_id_fk, provider_id_fk, insurance_type, insurance_group_num, insurance_member_id)
VALUES (1, 99, 'Private', 'X1', 'Y1');

-- patient with no first name (NOT NULL error)
INSERT INTO patient (patient_fname, patient_lname, patient_dob, patient_sex)
VALUES (NULL, 'Nameless', '1990-01-01', 'male');

-- phone with no number (NOT NULL error)
INSERT INTO phone (patient_id_fk, phone_type, phone_num)
VALUES (1, 'mobile', NULL);

-- address with no city (NOT NULL error)
INSERT INTO address (patient_id_fk, address_street, address_province, address_postal)
VALUES (1, '1 Test Street', 'Nova Scotia', 'B3B 3B3');

-- patient_sex is longer than 20 characters (truncation error)
INSERT INTO patient (patient_fname, patient_lname, patient_dob, patient_sex)
VALUES ('Too', 'Long', '1990-01-01', 'this is much longer than twenty characters');

-- family phone is 17 characters but the column only holds 15 (truncation error)
INSERT INTO family (patient_id_fk, family_name, family_type, family_phone_num)
VALUES (1, 'Test Contact', 'friend', '+1 (902) 555-0142');

-- intake date typed as NULL (NOT NULL error - the default only works if the column is left out)
INSERT INTO patient (patient_fname, patient_lname, patient_dob, patient_sex, patient_intake_date)
VALUES ('Null', 'Date', '1990-01-01', 'male', NULL);

-- impossible date (conversion error)
INSERT INTO child (patient_id_fk, child_dob)
VALUES (1, '2026-02-30');

-- delete a provider that still has insurance rows (foreign key error)
DELETE FROM provider WHERE provider_id_pk = 2;

-- CASCADE DELETE test

--deleting this person should remove everything linked to her, but anything related to all other patients should remain untouched

DELETE FROM patient WHERE patient_id_pk = 1;

-- all of these should return zero rows
SELECT * FROM address    WHERE patient_id_fk = 1;
SELECT * FROM phone      WHERE patient_id_fk = 1;
SELECT * FROM family     WHERE patient_id_fk = 1;
SELECT * FROM employment WHERE patient_id_fk = 1;
SELECT * FROM child      WHERE patient_id_fk = 1;
SELECT * FROM referral   WHERE patient_id_fk = 1;
SELECT * FROM insurance  WHERE patient_id_fk = 1;

-- these should still return rows
SELECT * FROM patient;
SELECT * FROM provider;   
-- all 3 providers should still be here