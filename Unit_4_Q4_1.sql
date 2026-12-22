-- Name: <YOUR NAME>
-- Roll Number: <ROLL NO>
-- Unit Number: 4
-- Question Number: 4.1
-- Practical Title: Functional Dependency and Candidate-Key Analyzer

DROP SCHEMA IF EXISTS q41 CASCADE;
CREATE SCHEMA q41;
SET search_path TO q41;

CREATE TABLE fd (lhs TEXT[], rhs TEXT[]);
INSERT INTO fd VALUES
 ('{Student_ID}','{Student_Name,Dept_ID}'),
 ('{Dept_ID}','{Dept_Name}'),
 ('{Course_ID}','{Course_Name,Faculty_ID}'),
 ('{Faculty_ID}','{Faculty_Name}'),
 ('{Student_ID,Course_ID}','{Grade}');

CREATE FUNCTION closure(attrs TEXT[]) RETURNS TEXT[] LANGUAGE plpgsql AS $$
DECLARE result TEXT[] := attrs; f RECORD; changed BOOLEAN := TRUE;
BEGIN
  WHILE changed LOOP
    changed := FALSE;
    FOR f IN SELECT * FROM fd LOOP
      IF f.lhs <@ result AND NOT f.rhs <@ result THEN
        result := ARRAY(SELECT DISTINCT unnest(result || f.rhs) ORDER BY 1);
        changed := TRUE;
      END IF;
    END LOOP;
  END LOOP;
  RETURN result;
END $$;

SELECT closure('{Student_ID}') AS student_closure;
SELECT closure('{Course_ID}') AS course_closure;
SELECT closure('{Student_ID,Course_ID}') AS key_closure,
       cardinality(closure('{Student_ID,Course_ID}')) AS attribute_count;
