# 2.1 ER Diagram

```mermaid
erDiagram
  DEPARTMENT ||--o{ STUDENT : has
  STUDENT ||--o{ STUDENT_PHONE : has
  COMPANY ||--o{ JOB : offers
  STUDENT ||--o{ APPLICATION : submits
  JOB ||--o{ APPLICATION : receives
  APPLICATION ||--o{ INTERVIEW : schedules
  STUDENT { int student_id PK
    string first_name
    string last_name
    date dob
    int dept_id FK }
  DEPARTMENT { int dept_id PK
    string dept_name }
  STUDENT_PHONE { int student_id PK, FK
    string phone PK }
  COMPANY { int company_id PK
    string company_name }
  JOB { int job_id PK
    int company_id FK
    string title
    decimal package_lpa }
  APPLICATION { int application_id PK
    int student_id FK
    int job_id FK
    date applied_on }
  INTERVIEW { int application_id PK, FK
    int round_no PK
    date interview_date
    string result }
```

- Key attributes are marked PK. Composite: name (first, last). Multivalued: phone. Derived: age (from dob).
- Total participation: every student has a department, every job a company, every application a student and a job, every interview an application. The other side is partial.
- Student and Job are many-to-many, resolved by the associative entity Application.
- Interview is a weak entity identified by application and round number.
