# 🔗 Day 14 — Multi-Table Joins and Set Operators

<sub>PHASE 02 · SQL SERVER JOINS · DAY 14 OF 34</sub>

## 📚 What You Will Learn

- Joining four or more tables using multiple `JOIN` clauses.
- Combining query results using `UNION` and `UNION ALL`.
- Comparing result sets using `INTERSECT` and `EXCEPT`.
- Understanding the rules and requirements of set operators.
- Choosing the appropriate set operator for different queries.

## 📖 Key Definitions

| Term | Definition |
|---|---|
| **Multi-Table Join** | A query that joins three or more tables by chaining multiple `JOIN` clauses. |
| **UNION** | Combines the results of two queries and removes duplicate rows. |
| **UNION ALL** | Combines the results of two queries while keeping duplicate rows. It avoids duplicate elimination, but actual performance depends on the query and data. |
| **INTERSECT** | Returns only the distinct rows that appear in both result sets. |
| **EXCEPT** | Returns distinct rows from the first result set that do not appear in the second. |
| **Set Operator Rule** | Both queries must return the same number of columns in the same order, with compatible data types. |
| **Result Set** | The collection of rows returned by a SQL query. |

## ⚙️ SQL Joins and Set Operators

| Operator / Clause | Purpose | Example |
|---|---|---|
| `INNER JOIN` | Returns matching records from two tables. | `A INNER JOIN B ON A.ID = B.ID` |
| `LEFT JOIN` | Keeps all records from the left table. | `A LEFT JOIN B ON A.ID = B.ID` |
| `UNION` | Combines results and removes duplicates. | `SELECT A FROM T1 UNION SELECT A FROM T2` |
| `UNION ALL` | Combines results and keeps duplicates. | `SELECT A FROM T1 UNION ALL SELECT A FROM T2` |
| `INTERSECT` | Returns common rows from both results. | `SELECT A FROM T1 INTERSECT SELECT A FROM T2` |
| `EXCEPT` | Returns rows found only in the first result. | `SELECT A FROM T1 EXCEPT SELECT A FROM T2` |

## 💻 Syntax / Commands Practiced

```sql
-- Multi-table JOIN
SELECT
    p.PatientName,
    a.AppointmentDate,
    d.DoctorName,
    dept.DeptName
FROM Patients p
INNER JOIN Appointments a
    ON p.PatientID = a.PatientID
INNER JOIN Doctors d
    ON a.DoctorID = d.DoctorID
INNER JOIN Departments dept
    ON d.DeptID = dept.DeptID;

-- UNION: Combine and remove duplicates
SELECT Name FROM Doctors
UNION
SELECT Name FROM Patients;

-- UNION ALL: Combine and keep duplicates
SELECT Name FROM Doctors
UNION ALL
SELECT Name FROM Patients;

-- INTERSECT: Find common records
SELECT PatientID FROM Appointments
INTERSECT
SELECT PatientID FROM Billing;

-- EXCEPT: Find records in the first result only
SELECT PatientID FROM Appointments
EXCEPT
SELECT PatientID FROM Billing;
```

## 📝 Practice Tasks

Complete the following exercises in `practice.sql`.

| # | Task |
|:-:|---|
| 01 | Display medicines prescribed to each patient along with the doctor's name. |
| 02 | Calculate the total billing amount per patient and display the patient name. |
| 03 | Find the number of completed appointments per department. |
| 04 | Create one combined list of all people (doctors and patients) with a `Role` column using `UNION ALL`. |
| 05 | Find `PatientID` values that have appointments but no billing records using `EXCEPT`. |

**Practice Rule:** Write your own answers first. Check them with `solutions.sql` only after you have tried.

## 📁 Files in This Folder

| File | Description |
|---|---|
| `README.md` | Summary and key definitions. |
| `multi-table-joins-and-set-operators.txt` | Detailed notes with explanations and examples. |
| `practice.sql` | Practice tasks, ready for your answers. |
| `solutions.sql` | Model answers for checking your work. |

## 💡 Key Takeaway

Chain multiple joins one table at a time and verify each relationship to avoid incorrect results. Set operators work on complete result sets rather than matching columns individually. Remember that `UNION` removes duplicates, `UNION ALL` keeps them, `INTERSECT` finds common rows, and `EXCEPT` identifies rows missing from the second result.

---

[**📝 Practical Questions DAY-14**](https://github.com/AbubakerAfzal01/sql-practice/blob/main/Day-14/practice.sql)　 [**💡 View Solutions DAY-14**](https://github.com/AbubakerAfzal01/sql-practice/blob/main/Day-14/solutions.sql)

`◀` [Day 13](https://github.com/AbubakerAfzal01/sql-practice/tree/main/Day-13) ── **● Day 14** ── [Day 15](https://github.com/AbubakerAfzal01/sql-practice/tree/main/Day-15) `▶`

<p align="center">
  <a href="https://github.com/AbubakerAfzal01/sql-practice">🎓 Course Home</a>
</p>

<p align="center">
  <a href="https://github.com/AbubakerAfzal01/">🏠 GitHub Profile</a>
</p>
