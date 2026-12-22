# 1.1 University Database Blueprint

## Users
| User | Responsibilities | Data required |
|---|---|---|
| Administrator | Manage accounts, backups, departments, courses | All data |
| Faculty | Teach courses, enter grades | Own courses, enrolled students, grades |
| Student | Register and view results | Own profile, enrollments, grades |
| Examination cell | Verify and publish results | Students, courses, enrollments, grades |

## Three-schema architecture
```mermaid
flowchart TD
  A[External: student view] --> C
  B[External: faculty view] --> C
  E[External: exam cell view] --> C
  C[Conceptual: Department, Student, Course, Enrollment] --> I[Internal: files, pages, indexes]
```

## Data independence
- **Logical:** the conceptual schema changes without breaking external views. Example: adding `student.phone` leaves `student_result` working.
- **Physical:** storage changes without changing the conceptual schema or queries. Example: adding an index on `student.name`.
