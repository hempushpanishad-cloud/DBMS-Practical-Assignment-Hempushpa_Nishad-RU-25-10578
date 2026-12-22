# 1.2 Clinic Database

Entities: Patient, Doctor, Appointment, Prescription, Bill. Attributes and data types are in the SQL script, and its first query prints the data dictionary.

**Schema** is the table structure. **Instance** is the rows present at a given time.

## Why a DBMS instead of files
- **Redundancy:** patient details are stored once and referenced by key.
- **Consistency:** constraints reject invalid or orphan records.
- **Concurrent access:** transactions and locks protect simultaneous updates.
- **Recovery:** write-ahead logging and backups restore data after failure.
