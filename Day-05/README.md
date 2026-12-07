#  Day 05 — Aggregate Functions

<sub>PHASE 01 · SQL SERVER FOUNDATIONS · DAY 05 OF 34</sub>

##  What You Will Learn

- Understand `COUNT`, `SUM`, `AVG`, `MIN` and `MAX`.
- Difference between `COUNT(*)`, `COUNT(column)` and `COUNT(DISTINCT column)`.
- How aggregate functions handle `NULL` values.
- Understand the integer division trap when using `AVG`.

##  Key Definitions

| Term | Definition |
|---|---|
| **Aggregate Function** | A function that processes multiple rows and returns a single summarized value. |
| **COUNT** | Counts rows (`COUNT(*)`) or non-`NULL` values (`COUNT(column)`). |
| **SUM** | Calculates the total of numeric values. |
| **AVG** | Calculates the average of numeric values, ignoring `NULL` values. |
| **MIN** | Returns the smallest value in a column. |
| **MAX** | Returns the largest value in a column. |
| **COUNT(DISTINCT)** | Counts unique, non-`NULL` values in a column. |
| **Scalar Result** | A single value returned by an aggregate query without a `GROUP BY` clause. |

##  SQL Functions and Commands

| Function | Purpose | Example |
|---|---|---|
| `COUNT(*)` | Counts all rows. | `SELECT COUNT(*) FROM Patients;` |
| `COUNT(column)` | Counts non-`NULL` values. | `SELECT COUNT(Phone) FROM Patients;` |
| `COUNT(DISTINCT)` | Counts unique non-`NULL` values. | `SELECT COUNT(DISTINCT DeptID) FROM Doctors;` |
| `SUM()` | Calculates the total. | `SELECT SUM(Fee) FROM Appointments;` |
| `AVG()` | Calculates the average. | `SELECT AVG(Fee) FROM Appointments;` |
| `MIN()` | Finds the smallest value. | `SELECT MIN(Fee) FROM Appointments;` |
| `MAX()` | Finds the largest value. | `SELECT MAX(Fee) FROM Appointments;` |

##  Syntax / Commands Practiced

```sql
-- Count all rows
SELECT COUNT(*)
FROM table_name;

-- Count non-NULL and distinct values
SELECT
    COUNT(column_name),
    COUNT(DISTINCT column_name)
FROM table_name;

-- Calculate total, average, minimum and maximum
SELECT
    SUM(column_name),
    AVG(column_name),
    MIN(column_name),
    MAX(column_name)
FROM table_name
WHERE condition;

-- Avoid integer division in AVG
SELECT AVG(CAST(column_name AS DECIMAL(10, 2)))
FROM table_name;
```

##  Practice Tasks

Complete the following exercises in `practice.sql`.

| # | Task |
|:-:|---|
| 01 | Find the total number of appointments. |
| 02 | Calculate the total fee of Completed appointments. |
| 03 | Find the oldest and youngest patient's date of birth. |
| 04 | Count how many patients have a phone number and find the total number of patients. |
| 05 | Calculate the average prescription duration in days, including decimal values. |

**Practice Rule:** Write your own answers first. Check them with `solutions.sql` only after you have tried.

## 📁 Files in This Folder

| File | Description |
|---|---|
| `README.md` | Summary and key definitions. |
| `aggregate-functions.txt` | Detailed notes with explanations and examples. |
| `practice.sql` | Practice tasks, ready for your answers. |
| `solutions.sql` | Model answers for checking your work. |

##  Key Takeaway

Aggregate functions summarize multiple rows into a single value. Remember that most aggregate functions ignore `NULL` values, while `COUNT(*)` counts all rows. Use `COUNT(DISTINCT column)` for unique values and decimal conversion when calculating averages that require fractional precision.

---

[**📝 Practical Questions DAY-05**](https://github.com/AbubakerAfzal01/sql-practice/blob/main/Day-05/practice.sql)　 [**💡 View Solutions DAY-05**](https://github.com/AbubakerAfzal01/sql-practice/blob/main/Day-05/solutions.sql)

`◀` [Day 04](https://github.com/AbubakerAfzal01/sql-practice/tree/main/Day-04) ── **● Day 05** ── [Day 06](https://github.com/AbubakerAfzal01/sql-practice/tree/main/Day-06) `▶`

<p align="center">
  <a href="https://github.com/AbubakerAfzal01/sql-practice">🎓 Course Home</a>
</p>

<p align="center">
  <a href="https://github.com/AbubakerAfzal01/">🏠 GitHub Profile</a>
</p>
