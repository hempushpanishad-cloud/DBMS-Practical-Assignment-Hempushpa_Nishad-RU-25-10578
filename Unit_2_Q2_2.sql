-- Name: <YOUR NAME>
-- Roll Number: <ROLL NO>
-- Unit Number: 2
-- Question Number: 2.2
-- Practical Title: Relational Model, Keys and Integrity Constraints

DROP SCHEMA IF EXISTS q22 CASCADE;
CREATE SCHEMA q22;
SET search_path TO q22;

-- Candidate keys: student(student_id), (email); subject(subject_id), (subject_name)
CREATE TABLE student (student_id INT PRIMARY KEY, email VARCHAR(80) NOT NULL UNIQUE, name VARCHAR(60) NOT NULL);
CREATE TABLE subject (subject_id INT PRIMARY KEY, subject_name VARCHAR(50) NOT NULL UNIQUE);
CREATE TABLE exam (exam_id INT PRIMARY KEY, subject_id INT NOT NULL REFERENCES subject, exam_date DATE NOT NULL);
CREATE TABLE question (exam_id INT REFERENCES exam, question_no INT, question_text TEXT NOT NULL,
  correct_option CHAR(1) NOT NULL CHECK (correct_option IN ('A','B','C','D')),
  marks INT NOT NULL CHECK (marks > 0), PRIMARY KEY (exam_id, question_no));
CREATE TABLE student_response (student_id INT REFERENCES student, exam_id INT, question_no INT,
  chosen_option CHAR(1) CHECK (chosen_option IN ('A','B','C','D')),
  PRIMARY KEY (student_id, exam_id, question_no),
  FOREIGN KEY (exam_id, question_no) REFERENCES question);

INSERT INTO student VALUES (1,'asha@ex.com','Asha');
INSERT INTO subject VALUES (1,'DBMS');
INSERT INTO exam VALUES (1,1,'2026-12-10');
INSERT INTO question VALUES (1,1,'Which command removes a table?','B',1);
INSERT INTO student_response VALUES (1,1,1,'B');
SELECT * FROM student_response;

-- The statements below are SUPPOSED to fail
-- 1. Entity integrity: duplicate primary key
INSERT INTO student VALUES (1,'x@ex.com','X');
-- 2. Referential integrity: student 99 does not exist
INSERT INTO student_response VALUES (99,1,1,'A');
-- 3. Domain constraint: invalid option
UPDATE student_response SET chosen_option='Z' WHERE student_id=1;
