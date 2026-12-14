# Hospital Management Database

DBMS project in MySQL covering patients, doctors, appointments, prescriptions, admissions, rooms and billing.

## Structure

| Folder | Contents |
|---|---|
| `phase1_case_study` | Entities and relationships |
| `phase2_schema` | Database and table creation |
| `sql_practice` | Data, queries, joins, views, transactions, permissions |
| `phase3_normalization` | BCNF schema, data and lossless-join check |
| `phase4_stored_programs` | Cursors, procedures, functions, triggers |

## How to run

Requires MySQL 8.0.31 or later. Tested on MariaDB.

Run files in number order: `phase2_schema`, `sql_practice`, then `phase4_stored_programs`. `phase3_normalization` is independent and uses its own database, `hospital_nf`.

Or run everything: `sh run_all.sh`

To start again, run from `phase2_schema/01_create_database.sql`. Running it **deletes** any existing `hospital_db`. All sample data is made up.
