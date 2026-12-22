-- Name: <YOUR NAME>
-- Roll Number: <ROLL NO>
-- Unit Number: 2
-- Question Number: 2.1
-- Practical Title: ER Model for a Campus Placement System

DROP SCHEMA IF EXISTS q21 CASCADE;
CREATE SCHEMA q21;
SET search_path TO q21;

CREATE TABLE department (dept_id INT PRIMARY KEY, dept_name VARCHAR(50) NOT NULL UNIQUE);
CREATE TABLE student (student_id INT PRIMARY KEY, first_name VARCHAR(30) NOT NULL, last_name VARCHAR(30),
  dob DATE NOT NULL, dept_id INT NOT NULL REFERENCES department);
CREATE TABLE student_phone (student_id INT REFERENCES student, phone VARCHAR(15), PRIMARY KEY (student_id, phone));
CREATE TABLE company (company_id INT PRIMARY KEY, company_name VARCHAR(60) NOT NULL UNIQUE);
CREATE TABLE job (job_id INT PRIMARY KEY, company_id INT NOT NULL REFERENCES company,
  title VARCHAR(60) NOT NULL, package_lpa NUMERIC(6,2) CHECK (package_lpa > 0));
CREATE TABLE application (application_id INT PRIMARY KEY, student_id INT NOT NULL REFERENCES student,
  job_id INT NOT NULL REFERENCES job, applied_on DATE DEFAULT CURRENT_DATE, UNIQUE (student_id, job_id));
CREATE TABLE interview (application_id INT REFERENCES application, round_no INT,
  interview_date DATE, result VARCHAR(10) CHECK (result IN ('Pass','Fail','Pending')),
  PRIMARY KEY (application_id, round_no));

INSERT INTO department VALUES (1,'CSE'),(2,'ECE');
INSERT INTO student VALUES (1,'Asha','Verma','2005-02-10',1),(2,'Ravi','Das','2004-08-21',2);
INSERT INTO student_phone VALUES (1,'9000000011'),(1,'9000000012'),(2,'9000000013');
INSERT INTO company VALUES (1,'TechNova'),(2,'CircuitWorks');
INSERT INTO job VALUES (1,1,'Developer',6.5),(2,2,'Design Engineer',5.8);
INSERT INTO application VALUES (1,1,1,'2026-11-01'),(2,2,2,'2026-11-03');
INSERT INTO interview VALUES (1,1,'2026-11-10','Pass'),(2,1,'2026-11-12','Pending');

-- age is a derived attribute; name is composite
SELECT student_id, first_name||' '||last_name AS name, EXTRACT(YEAR FROM age(dob)) AS age FROM student ORDER BY 1;
SELECT s.first_name, c.company_name, j.title, i.round_no, i.result
FROM application a JOIN student s USING (student_id) JOIN job j USING (job_id)
JOIN company c USING (company_id) JOIN interview i USING (application_id) ORDER BY 1;
