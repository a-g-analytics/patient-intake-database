# Patient Intake Database

A nine-table relational database built in SQL Server from a clinic's paper patient intake form. It was created as the final group project for [Course Code] Data Fundamentals / DBAS at NSCC (2026).

![Entity relationship diagram](docs/erd.png)

---

## About this repository

This repository holds the **SQL portion** of a larger group assignment. The full project also included:

- an entity relationship diagram and table designs (built in draw.io)
- a data dictionary
- a Microsoft Access front end connected to the database through ODBC, with add/edit forms, a query, a report and a dashboard
- an in-person presentation

The Access file, draw.io source files and presentation aren't included here. The ERD is included as an image for reference. The SQL scripts run on their own and are enough to build, populate and test the database.

**All patient data in this repository is fictional.** It was written to test constraints and edge cases and doesn't describe real people.

---

## Team

| Member | Contributions |
|---|---|
| **Anna** ([@a-g-analytics](https://github.com/a-g-analytics)) | Project lead and script lead. Built the team task tracker and ran weekly check-ins. Designed and scripted the `patient`, `insurance` and `child` tables. Wrote the database creation script and the reusable table script template. Combined all table scripts into the master script, fixed errors, and finalized it. Wrote the cascading update/delete constraints. Checked all tables for 3NF. Drafted the testing scripts. Drafted the Access dashboard and form. Planned the presentation and presented the DDL/DML execution. |
| **Jess** | Designed and scripted the `address` and `employment` tables. Defined primary and foreign keys and wrote the PK/FK and relationship scripts. Tested that the ERD matched the database. Set up the ODBC connection and built the Access add/edit forms and report. Presented the Access data entry, query and report. |
| **Sadie** | Created the variable list. Designed and scripted the `phone` and `referral` tables. Helped plan the presentation. |
| **Sylvia** | Drafted the initial master script structure. Designed and scripted the `family` and `provider` tables. Wrote the data dictionary. Tested PK/FK behaviour and script consistency, and signed off on final testing. Built the Access query and finalized the dashboard. Presented the ERD and data dictionary. |

Every team member also suggested intake forms for the project and took part in selecting the final form and in presentation rehearsals.

---

## Database structure

The intake form was normalized to third normal form (3NF). `patient` is the central table. Every other table except `provider` links back to it through a foreign key.

| Table | Purpose | Relationship |
|---|---|---|
| `patient` | Core patient details and intake date | Parent table |
| `address` | Patient addresses | Many per patient |
| `phone` | Patient phone numbers by type | Many per patient |
| `family` | Family or emergency contacts | Many per patient |
| `employment` | Employment and education history | Many per patient |
| `child` | Children's birth dates | Many per patient |
| `referral` | Referral source | Many per patient |
| `insurance` | Insurance coverage | Many per patient; each links to one provider |
| `provider` | Insurance provider details (one row per provider) | One provider to many insurance records |

**Key design decisions**

- **Cascading updates and deletes** on every patient foreign key, so deleting a patient removes all of their linked records.
- **No cascade on `provider`.** A provider that still has insurance records can't be deleted, which protects other patients' coverage.
- **Unique provider names** prevent the same insurer from being entered twice when several patients share one.
- **Default intake date.** If no intake date is supplied, the database fills in today's date.

---

## Files

| File | Description |
|---|---|
| `sql/01_master_script.sql` | Creates the database, all nine tables and all constraints |
| `sql/02_test_data.sql` | Inserts four fictional patients designed to test different scenarios |
| `sql/03_failure_tests.sql` | Inserts and deletes that **should fail**, plus the cascade-delete test |
| `sql/table_script_template.sql` | The template given to the team to standardize table scripts |
| `docs/erd.png` | Entity relationship diagram |

---

## How to run

We used SQL Server Management Studio.

1. Run `01_master_script.sql` to create the `client_data` database and its structure.
2. Run `02_test_data.sql` to load the test patients. Inserts must run in this order, because providers must exist before any insurance records reference them.
3. Run `03_failure_tests.sql`. Each insert in the first section is **expected to return an error**. The cascade test at the end should return empty results for the deleted patient and full results for everyone else.

To start over, drop the database (`DROP DATABASE client_data;`) and run the scripts again.

---

## Testing approach

Testing was designed to break the database as well as to confirm that it works.

**Test patients**
1. **Full record.** Every table is populated, with multiple phones, family contacts, children and insurance plans.
2. **Required fields only.** No intake date is given, which tests the default date constraint.
3. **Special characters.** Apostrophes, hyphens, accented characters, long values, twins with the same birth date, and an international phone format.
4. **Edge cases.** A leap-day birthday, multiple addresses, missing optional fields and partial employment data.

**Expected failures**
- Child or insurance records that point to a patient or provider that doesn't exist (foreign key)
- Missing required fields (NOT NULL)
- Values longer than the column allows (truncation)
- An impossible date (conversion)
- Deleting a provider that still has insurance records (foreign key)

**Finding worth noting:** the default intake date only applies when the column is left out of the insert. If a blank value (`NULL`) is submitted explicitly, the insert fails. Any data entry form needs to handle this.

---

## The template

`table_script_template.sql` gave each team member the same starting structure for creating tables, adding foreign keys and constraints, inserting test data and checking results. It also set a shared naming convention (`_pk`, `_fk`, `fk_table_parent`, `UQ_`, `DF_`). That consistency let nine separately written scripts combine into one master script with minimal rework.
