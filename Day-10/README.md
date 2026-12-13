# 🔗 Day 10 — LEFT JOIN

<sub>PHASE 02 · SQL SERVER JOINS · DAY 10 OF 34</sub>

## 🎯 What You Will Learn

- Keeping all rows from the left table.
- Finding rows that have no matching records.
- Counting with `LEFT JOIN` using `COUNT(column)` vs `COUNT(*)`.

## 📚 Key Definitions

| Term | Definition |
|---|---|
| **LEFT JOIN (LEFT OUTER JOIN)** | Returns all rows from the left table and matching rows from the right table. Where there is no match, right-side columns contain `NULL`. |
| **Left Table** | The table written before the `JOIN` keyword. |
| **Anti-Join Pattern** | Uses `LEFT JOIN` with `WHERE right.key IS NULL` to find rows without a matching record. |
| **Outer Join** | A join that can keep unmatched rows (`LEFT`, `RIGHT` and `FULL`). |

## ⚙️ SQL Commands and Clauses

| Command | Purpose | Example |
|---|---|---|
| `LEFT JOIN` | Keeps all rows from the left table. | `LEFT JOIN Appointments a` |
| `LEFT OUTER JOIN` | Another way to write `LEFT JOIN`. | `LEFT OUTER JOIN Doctors d` |
| `IS NULL` | Finds rows without a matching record. | `WHERE a.PatientID IS NULL` |
| `COUNT(column)` | Counts non-`NULL` values. | `COUNT(a.AppointmentID)` |
| `COUNT(*)` | Counts all rows, including unmatched left-side rows. | `COUNT(*)` |
| `NOT EXISTS` | Checks whether no matching record exists. | `WHERE NOT EXISTS (...)` |

## 💻 Syntax / Commands Practiced

```sql
-- Keep all rows from the left table
SELECT
    A.*,
    B.*
FROM TableA A
LEFT JOIN TableB B
    ON A.k = B.k;

-- Find rows without a matching record
SELECT
    A.*
FROM TableA A
LEFT JOIN TableB B
    ON A.k = B.k
WHERE B.k IS NULL;

-- Count matching records, including groups with zero matches
SELECT
    A.ID,
    COUNT(B.ID) AS Total
FROM TableA A
LEFT JOIN TableB B
    ON A.ID = B.ID
GROUP BY A.ID;
```

## 📝 Practice Tasks

Complete the following exercises in `practice.sql`.

| # | Task |
|:-:|---|
| 01 | Find patients who have never booked an appointment. |
| 02 | Display all departments with their doctors, including empty departments. |
| 03 | Find doctors with no Scheduled appointments (keep the status condition in the `ON` clause). |
| 04 | Count appointments per patient, including patients with zero appointments. |
| 05 | Find patients with no Completed appointments. |
| 06 | **Challenge:** Rewrite Task 01 using `NOT EXISTS` and compare the results. |

> **💡 Practice Rule:** Write your own answers first. Check them with `solutions.sql` only after you have tried.

## 📁 Files in This Folder

| File | Description |
|---|---|
| `README.md` | Summary and key definitions. |
| `left-join.txt` | Detailed notes with explanations and examples. |
| `practice.sql` | Practice tasks, ready for your answers. |
| `solutions.sql` | Model answers for checking your work. |

## 🔑 Key Takeaway

`LEFT JOIN` keeps every row from the left table, even when no matching record exists in the right table. Use `WHERE right.key IS NULL` to find missing matches. Remember that `COUNT(right.column)` returns 0 for unmatched groups, while `COUNT(*)` counts the preserved left-side row.

## ✅ Self-Check

- **Task 03:** Must return at least one doctor with the supplied sample data. Check `solutions.sql` for the expected doctor and why the filter belongs in `ON`.
- **Task 04:** Must include patients with zero appointments and show a count of `0`, not `1`.
- **All Tasks:** Compare both the output columns and row count with the labeled expected-result comments in `solutions.sql`.

---

[**📝 Practical Questions — DAY 10**](https://github.com/AbubakerAfzal01/sql-practice/blob/main/Day-10/practice.sql)　 [**💡 View Solutions — DAY 10**](https://github.com/AbubakerAfzal01/sql-practice/blob/main/Day-10/solutions.sql)

`◀` [Day 09](https://github.com/AbubakerAfzal01/sql-practice/tree/main/Day-09) ── **● Day 10** ── [Day 11](https://github.com/AbubakerAfzal01/sql-practice/tree/main/Day-11) `▶`

<p align="center">
  <a href="https://github.com/AbubakerAfzal01/sql-practice">🎓 Course Home</a>
</p>

<p align="center">
  <a href="https://github.com/AbubakerAfzal01/">🏠 GitHub Profile</a>
</p>
