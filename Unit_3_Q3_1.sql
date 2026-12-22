-- Name: <YOUR NAME>
-- Roll Number: <ROLL NO>
-- Unit Number: 3
-- Question Number: 3.1
-- Practical Title: Academic Records: DDL, DML and Constraints

DROP SCHEMA IF EXISTS q31 CASCADE;
CREATE SCHEMA q31;
SET search_path TO q31;

CREATE TABLE department (dept_id INT PRIMARY KEY, dept_name VARCHAR(50) NOT NULL UNIQUE);
CREATE TABLE student (student_id INT PRIMARY KEY, name VARCHAR(60) NOT NULL,
  email VARCHAR(80) UNIQUE NOT NULL, age INT CHECK (age >= 16), dept_id INT NOT NULL REFERENCES department);
CREATE TABLE faculty (faculty_id INT PRIMARY KEY, name VARCHAR(60) NOT NULL, dept_id INT REFERENCES department);
CREATE TABLE course (course_id INT PRIMARY KEY, title VARCHAR(60) NOT NULL,
  credits INT CHECK (credits BETWEEN 1 AND 6), faculty_id INT REFERENCES faculty, dept_id INT REFERENCES department);
CREATE TABLE enrollment (student_id INT REFERENCES student ON DELETE CASCADE,
  course_id INT REFERENCES course, marks INT CHECK (marks BETWEEN 0 AND 100), PRIMARY KEY (student_id, course_id));

INSERT INTO department VALUES (1,'CSE'),(2,'ECE'),(3,'ME');
INSERT INTO student VALUES (1,'Asha','asha@c.edu',19,1),(2,'Ravi','ravi@c.edu',20,1),(3,'Neha','neha@c.edu',19,2),
 (4,'Kabir','kabir@c.edu',21,2),(5,'Sara','sara@c.edu',20,3),(6,'Imran','imran@c.edu',22,3),
 (7,'Divya','divya@c.edu',18,1),(8,'John','john@c.edu',20,2);
INSERT INTO faculty VALUES (1,'Dr. Iyer',1),(2,'Dr. Khan',2),(3,'Dr. Paul',3),(4,'Dr. Nair',1);
INSERT INTO course VALUES (1,'DBMS',4,1,1),(2,'OS',4,4,1),(3,'Circuits',3,2,2),(4,'Signals',3,2,2),
 (5,'Thermodynamics',4,3,3),(6,'Mechanics',3,3,3);
INSERT INTO enrollment VALUES (1,1,85),(1,2,78),(2,1,66),(2,2,72),(3,3,90),(3,4,81),
 (4,3,55),(5,5,74),(6,6,63),(7,1,92),(8,4,69),(8,3,77);

ALTER TABLE student ADD COLUMN phone VARCHAR(15);
ALTER TABLE course ALTER COLUMN title TYPE VARCHAR(80);
UPDATE student SET phone='9000000001' WHERE student_id=1;
UPDATE enrollment SET marks=marks+5 WHERE student_id=4;

-- DROP demonstration
CREATE TABLE temp_notes (note TEXT);
DROP TABLE temp_notes;

-- Safe delete: check the row first, then delete inside a transaction
BEGIN;
SELECT * FROM student WHERE student_id=6;
DELETE FROM student WHERE student_id=6;
COMMIT;

SELECT * FROM student ORDER BY student_id;
SELECT * FROM enrollment ORDER BY student_id, course_id;

-- The statements below are SUPPOSED to fail
INSERT INTO student VALUES (9,'Tina','asha@c.edu',19,1);   -- UNIQUE
INSERT INTO student VALUES (10,NULL,'n@c.edu',19,1);       -- NOT NULL
UPDATE enrollment SET marks=120 WHERE student_id=1;        -- CHECK
DELETE FROM department WHERE dept_id=1;                    -- FOREIGN KEY
