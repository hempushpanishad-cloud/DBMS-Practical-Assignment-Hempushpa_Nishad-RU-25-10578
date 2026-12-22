-- Name: <YOUR NAME>
-- Roll Number: <ROLL NO>
-- Unit Number: 1
-- Question Number: 1.2
-- Practical Title: Relational Database Design for a Clinic

DROP SCHEMA IF EXISTS q12 CASCADE;
CREATE SCHEMA q12;
SET search_path TO q12;

CREATE TABLE patient (patient_id INT PRIMARY KEY, name VARCHAR(60) NOT NULL, dob DATE, phone VARCHAR(15) UNIQUE);
CREATE TABLE doctor (doctor_id INT PRIMARY KEY, name VARCHAR(60) NOT NULL, specialization VARCHAR(40));
CREATE TABLE appointment (appt_id INT PRIMARY KEY, patient_id INT NOT NULL REFERENCES patient,
  doctor_id INT NOT NULL REFERENCES doctor, appt_time TIMESTAMP NOT NULL, UNIQUE (doctor_id, appt_time));
CREATE TABLE prescription (presc_id INT PRIMARY KEY, appt_id INT NOT NULL REFERENCES appointment,
  medicine VARCHAR(60) NOT NULL, dosage VARCHAR(40));
CREATE TABLE bill (bill_id INT PRIMARY KEY, appt_id INT NOT NULL UNIQUE REFERENCES appointment,
  amount NUMERIC(10,2) CHECK (amount >= 0), paid BOOLEAN DEFAULT FALSE);

INSERT INTO patient VALUES (1,'Meena','1990-04-12','9000000001'),(2,'Arjun','1985-11-02','9000000002');
INSERT INTO doctor VALUES (1,'Dr. Sen','General'),(2,'Dr. Rao','ENT');
INSERT INTO appointment VALUES (1,1,1,'2026-12-01 10:00'),(2,2,2,'2026-12-01 11:00');
INSERT INTO prescription VALUES (1,1,'Medicine A','As advised'),(2,2,'Medicine B','As advised');
INSERT INTO bill VALUES (1,1,500,TRUE),(2,2,700,FALSE);

-- Schema: structure (data dictionary taken from the catalog)
SELECT table_name, column_name, data_type, is_nullable FROM information_schema.columns
WHERE table_schema='q12' ORDER BY table_name, ordinal_position;

-- Instance: data stored at this moment
SELECT a.appt_id, p.name AS patient, d.name AS doctor, a.appt_time, b.amount, b.paid
FROM appointment a JOIN patient p USING (patient_id) JOIN doctor d USING (doctor_id) JOIN bill b USING (appt_id)
ORDER BY a.appt_id;
