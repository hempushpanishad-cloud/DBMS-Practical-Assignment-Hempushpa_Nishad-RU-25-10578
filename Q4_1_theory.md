# 4.1 Functional Dependencies and Keys

FDs: Student_ID → Student_Name, Dept_ID; Dept_ID → Dept_Name; Course_ID → Course_Name, Faculty_ID; Faculty_ID → Faculty_Name; (Student_ID, Course_ID) → Grade.
Assumption: each course is taught by one faculty member.

## Closures
- {Student_ID}+ = {Student_ID, Student_Name, Dept_ID, Dept_Name}
- {Course_ID}+ = {Course_ID, Course_Name, Faculty_ID, Faculty_Name}
- {Student_ID, Course_ID}+ = both sets above plus Grade = all 9 attributes

## Keys
- Neither Student_ID nor Course_ID appears on any right side, so both must be in every key. Together they determine everything, so **(Student_ID, Course_ID)** is the only candidate key and is chosen as primary key.
- A super key is any superset of it, such as (Student_ID, Course_ID, Grade).
- **Partial:** Student_ID → Student_Name, Dept_ID; Course_ID → Course_Name, Faculty_ID.
- **Transitive:** Student_ID → Dept_ID → Dept_Name; Course_ID → Faculty_ID → Faculty_Name.
