# 🔗 Day 12 — FULL OUTER JOIN

<sub>PHASE 02 · SQL SERVER JOINS · DAY 12 OF 34</sub>

## 📚 What You Will Learn

- Keeping unmatched rows from both tables using `FULL OUTER JOIN`.
- Finding mismatches in either direction.
- Understanding how `FULL OUTER JOIN` differs from `LEFT JOIN`.
- Exploring real-world uses of `FULL OUTER JOIN` in data reconciliation.

## 📖 Key Definitions

| Term | Definition |
|---|---|
| **FULL OUTER JOIN** | Returns all rows from both tables. Matching rows are combined, while unmatched rows contain `NULL` values for columns from the other table. |
| **Data Reconciliation** | The process of comparing two data sets to identify missing, matching, or inconsistent records. |
| **Mismatch** | A record that exists in one table but has no matching record in the other table. |
| **Unmatched Row** | A row without a corresponding match in the opposite table. |

## ⚙️ SQL Joins and Commands

| Join / Clause | Purpose | Example |
|---|---|---|
| `FULL OUTER JOIN` | Keeps all rows from both tables. | `A FULL OUTER JOIN B ON A.ID = B.ID` |
| `FULL JOIN` | Short form of `FULL OUTER JOIN`. | `A FULL JOIN B ON A.ID = B.ID` |
| `IS NULL` | Identifies missing matches. | `WHERE A.ID IS NULL` |
| `OR` | Checks mismatches from either side. | `A.ID IS NULL OR B.ID IS NULL` |
| `AND` | Checks rows unmatched on both specified conditions. | `A.ID IS NULL AND B.ID IS NULL` |

## 💻 Syntax / Commands Practiced

```sql
-- Basic FULL OUTER JOIN
SELECT *
FROM A
FULL OUTER JOIN B
    ON A.ID = B.ID;

-- Find unmatched rows from either table
SELECT *
FROM A
FULL OUTER JOIN B
    ON A.ID = B.ID
WHERE A.ID IS NULL
   OR B.ID IS NULL;

-- Find rows existing only in the left table
SELECT *
FROM A
FULL OUTER JOIN B
    ON A.ID = B.ID
WHERE B.ID IS NULL;

-- Find rows existing only in the right table
SELECT *
FROM A
FULL OUTER JOIN B
    ON A.ID = B.ID
WHERE A.ID IS NULL;
```

## 📝 Practice Tasks

Complete the following exercises in `practice.sql`.

| # | Task |
|:-:|---|
| 01 | Perform a `FULL OUTER JOIN` between Patients and Appointments and view the complete result. |
| 02 | Join Departments and Doctors, showing only unmatched rows from either table. |
| 03 | Perform a `FULL OUTER JOIN` between Patients and Billing to identify patients without matching billing records. |
| 04 | Explain in your notes when `FULL OUTER JOIN` differs from `LEFT JOIN`. |
| 05 | List patients who have no billing record using `FULL OUTER JOIN`. |

**Practice Rule:** Write your own answers first. Check them with `solutions.sql` only after you have tried.

## 📁 Files in This Folder

| File | Description |
|---|---|
| `README.md` | Summary and key definitions. |
| `full-outer-join.txt` | Detailed notes with explanations and examples. |
| `practice.sql` | Practice tasks, ready for your answers. |
| `solutions.sql` | Model answers for checking your work. |

## 💡 Key Takeaway

`FULL OUTER JOIN` keeps all records from both tables, whether matching records exist or not. It is particularly useful for data reconciliation, identifying missing records, and finding mismatches between two data sets.

---

[**📝 Practical Questions DAY-12**](https://github.com/AbubakerAfzal01/sql-practice/blob/main/Day-12/practice.sql)　 [**💡 View Solutions DAY-12**](https://github.com/AbubakerAfzal01/sql-practice/blob/main/Day-12/solutions.sql)

`◀` [Day 11](https://github.com/AbubakerAfzal01/sql-practice/tree/main/Day-11) ── **● Day 12** ── [Day 13](https://github.com/AbubakerAfzal01/sql-practice/tree/main/Day-13) `▶`

<p align="center">
  <a href="https://github.com/AbubakerAfzal01/sql-practice">🎓 Course Home</a>
</p>

<p align="center">
  <a href="https://github.com/AbubakerAfzal01/">🏠 GitHub Profile</a>
</p>
