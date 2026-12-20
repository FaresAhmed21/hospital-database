# Hospital Appointment Scheduling Database

A MySQL database for a hospital appointment system, written for a CSE462a (Fundamentals of Database Systems) team project (2 members). One script builds the schema, fills it with sample data, and demonstrates the queries, constraints, stored procedure, triggers, index, users and transaction the project needed.

## The problem

Hospitals that schedule appointments on paper or in scattered spreadsheets end up with double-booked doctors, overlapping slots and clinical notes that do not match the visit they belong to. The project builds a single relational database that holds patients, doctors, departments, appointments and medical records, and lets the database itself refuse a booking that conflicts with another.

## Schema

Five tables, normalised to 3NF:

| Table | Columns |
| --- | --- |
| `Patient` | `patient_id` (PK), `patient_name`, `phone`, `age` |
| `Department` | `department_id` (PK), `departmentname` |
| `Doctor` | `doctor_id` (PK), `doctor_name`, `specialization`, `department_id` (FK) |
| `Appointment` | `appointment_id` (PK), `patient_id` (FK), `doctor_id` (FK), `appointment_date`, `appointment_time` |
| `Medical_Record` | `record_id` (PK), `patient_id` (FK), `appointment_id` (FK), `diagnosis`, `treatment`, `record_date` |

Design decisions worth naming:

- **No double bookings.** `UNIQUE (doctor_id, appointment_date, appointment_time)` on `Appointment` makes a conflicting slot impossible to insert, rather than relying on the front end to check.
- **Working hours only.** A `BEFORE INSERT` trigger rejects any appointment outside 08:00-18:00, backed by a `CHECK` constraint on the same range.
- **Referential integrity.** Foreign keys tie doctors to departments and appointments to both patients and doctors, so a department with doctors cannot simply be deleted.
- **Faster availability checks.** A composite index on `(doctor_id, appointment_date)` covers the lookup the booking flow repeats.
- **Records tied to visits.** `Medical_Record` points at both the patient and the appointment, so a diagnosis always belongs to a specific visit.
- **Access control.** An `admin` user with full privileges and a `user` (staff) user limited to `SELECT`, so staff can read the schedule without changing the schema.

The script also includes a `GetPatientHistory` stored procedure, a booking notification trigger, and a transaction block for booking an appointment together with its first record.

## Running it

```
mysql -u root -p < hospital_db.sql
```

The script starts with `DROP DATABASE IF EXISTS hospital_db` and recreates it, so run it on a server where that is safe. It ends with sample `SELECT`s, a `CALL GetPatientHistory(10)`, an aggregate query and the trigger definitions, so the output of the run is itself a demonstration.

Two local MySQL users are created with sample passwords for the coursework environment. Change or drop them before using this anywhere real.

## What is in the repository

```
hospital_db.sql                               The database script (schema, sample data, queries, constraints, triggers, users)
docs/CSE462a-hospital-scheduling-report.pdf   Project report: design, implementation, testing, limitations
```

## Result

The database refuses the two cases that break a manual system: a second booking for the same doctor at the same time, and an appointment outside working hours. Deleting a department that still has doctors assigned is blocked too. The report records that testing, and is honest about what is missing: no row-level locking for two receptionists booking at once, plain-text clinical notes rather than BLOB storage, and no encryption, multi-factor authentication or audit logging, which real patient data would require.

## Status

Coursework from CSE462a Fundamentals of Database Systems, a team project of 2 members.
