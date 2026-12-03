# Day 22 - Second and Third Normal Form

## What You Will Learn
- Functional dependency
- 2NF: no partial dependency
- 3NF: no transitive dependency
- BCNF as an optional extra
- When denormalization is acceptable

## Key Definitions
- **Functional dependency:** Column B depends on column A (A -> B) if each value of A determines exactly one value of B. Example: DoctorID -> DoctorName.
- **Composite key:** A primary key made of two or more columns.
- **Partial dependency:** A non-key column that depends on only part of a composite key.
- **Transitive dependency:** A non-key column that depends on another non-key column (A -> B and B -> C, so A -> C through B).
- **2NF:** The table is in 1NF and has no partial dependencies.
- **3NF:** The table is in 2NF and has no transitive dependencies. Every non-key column depends on 'the key, the whole key and nothing but the key'.
- **BCNF:** Boyce-Codd Normal Form: a stricter 3NF where every determinant must be a candidate key. (Optional bonus topic.)
- **Denormalization:** Deliberately adding redundancy to speeds up reads, typically in reporting databases.

## Syntax / Commands Practiced

```sql
1NF -> atomic values
2NF -> remove partial dependencies (composite keys)
3NF -> remove transitive dependencies
Decompose: split the table and connect with a foreign key
```

## Practice Tasks
1. Normalize this flat table to 3NF: HospitalVisits(VisitID, PatientName, PatientCity, DoctorName, DepartmentName, Medicine, VisitDate). Write the CREATE TABLE statements.
2. Find the transitive dependency in Employees(EmpID, EmpName, DeptID, DeptName).
3. Find the partial dependency in Enrollments(StudentID, CourseID, StudentName, Grade) with key (StudentID, CourseID).
4. Explain one case where denormalization is acceptable.
5. In Enrollments(StudentID, CourseID, StudentName, CourseName, Grade), with key (StudentID, CourseID), list the partial and transitive dependencies.

Write your answers in `practice.sql`. Check them with `solutions.sql` only after you have tried.

## Files in This Folder
- `README.md` - summary and key definitions
- `second-and-third-normal-form.txt` - detailed notes with explanations and examples
- `practice.sql` - the tasks, ready for your answers
- `solutions.sql` - model answers

## Key Takeaway
2NF removes partial dependencies, 3NF removes transitive ones; denormalize only for reporting and only on purpose.
