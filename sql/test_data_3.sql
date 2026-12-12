/*
ABOUT FAKE PERSON

tests extra characters, long values, twin children

*/
USE client_data;
GO

-- NOTE: provider data MUST BE ENTERED prior to any insurance data. 

-- new provider for this patient; becomes provider_id_pk 3 because the two earlier providers already exist
-- accented characters also test that provider fields store French text correctly
INSERT INTO provider (provider_name, provider_phone, provider_address, provider_city, provider_province, provider_postal)
VALUES ('Desjardins Assurances', '514-555-0190', '1 Complexe Desjardins', 'Montréal', 'Québec', 'H5B 1B2');

-- all inserts must be handled in logical order, according to relationships. this order will ensure that everything updates properly.

INSERT INTO patient (patient_fname, patient_lname, patient_dob, patient_sex, patient_marital_status, patient_intake_date)
VALUES ('Siobhan', 'O''Brien-Tremblay', '1995-10-31', 'female', 'separated', '2026-11-17');

INSERT INTO address (patient_id_fk, address_street, address_city, address_province, address_postal)
VALUES (3, '12-B Rue de l''Église', 'Saint-Jean-sur-Richelieu', 'Québec', 'J3B 1A1');

INSERT INTO phone (patient_id_fk, phone_type, phone_num)
VALUES (3, 'cell', '+1 (450) 555-0123');

INSERT INTO family (patient_id_fk, family_name, family_type, family_phone_num)
VALUES (3, 'Jean-François Tremblay', 'ex-spouse', '450-555-0124');

-- twins: two child rows with the same birth date
INSERT INTO child (patient_id_fk, child_dob) VALUES (3, '2021-04-09');
INSERT INTO child (patient_id_fk, child_dob) VALUES (3, '2021-04-09');

INSERT INTO referral (patient_id_fk, referral_source)
VALUES (3, 'Centre de santé et de services sociaux du Haut-Richelieu');

INSERT INTO insurance (patient_id_fk, provider_id_fk, insurance_type, insurance_group_num, insurance_member_id)
VALUES (3, 3, 'Private', NULL, 'OBRS 9510 3112');