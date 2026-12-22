-- Name: <YOUR NAME>
-- Roll Number: <ROLL NO>
-- Unit Number: 1
-- Question Number: 1.1
-- Practical Title: University Database Blueprint

DROP SCHEMA IF EXISTS q11 CASCADE;
CREATE SCHEMA q11;
SET search_path TO q11;

-- Conceptual level (logical schema)
CREATE TABLE department (dept_id INT PRIMARY KEY, dept_name VARCHAR(50) NOT NULL UNIQUE);
CREATE TABLE student (student_id INT PRIMARY KEY, name VARCHAR(60) NOT NULL,
  email VARCHAR(80) UNIQUE, dept_id INT NOT NULL REFERENCES department);
CREATE TABLE course (course_id VARCHAR(8) PRIMARY KEY, title VARCHAR(60) NOT NULL,
  credits INT CHECK (credits BETWEEN 1 AND 6), dept_id INT NOT NULL REFERENCES department);
CREATE TABLE enrollment (student_id INT REFERENCES student, course_id VARCHAR(8) REFERENCES course,
  grade CHAR(2), PRIMARY KEY (student_id, course_id));

INSERT INTO department VALUES (1,'Computer Science'),(2,'Mathematics');
INSERT INTO student VALUES (101,'Asha','asha@uni.edu',1),(102,'Ravi','ravi@uni.edu',2);
INSERT INTO course VALUES ('CS101','DBMS',4,1),('MA101','Algebra',3,2);
INSERT INTO enrollment VALUES (101,'CS101','A'),(102,'MA101','B');

-- External level: a view for one user group
CREATE VIEW student_result AS
SELECT s.student_id, s.name, c.title, e.grade
FROM student s JOIN enrollment e USING (student_id) JOIN course c USING (course_id);

SELECT * FROM student_result ORDER BY student_id;

-- Logical data independence: add a column; the view still works
ALTER TABLE student ADD COLUMN phone VARCHAR(15);
SELECT * FROM student_result ORDER BY student_id;

-- Physical data independence: add an index; queries are unchanged
CREATE INDEX idx_student_name ON student(name);
SELECT * FROM student WHERE name = 'Asha';
