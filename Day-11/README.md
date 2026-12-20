# 🔄 Day 11 — RIGHT JOIN

<sub>PHASE 02 · SQL SERVER JOINS · DAY 11 OF 34</sub>

## 📚 What You Will Learn

- Keeping all rows from the right table using `RIGHT JOIN`.
- Understanding what happens when no matching records exist.
- Why `RIGHT JOIN` is rarely used in practice.
- Rewriting a `RIGHT JOIN` query as an equivalent `LEFT JOIN`.

## 📖 Key Definitions

| Term | Definition |
|---|---|
| **RIGHT JOIN (RIGHT OUTER JOIN)** | Returns all rows from the right table and matching rows from the left table. Unmatched left-side columns contain `NULL`. |
| **Right Table** | The table written after the `RIGHT JOIN` keyword. |
| **Unmatched Row** | A row without a corresponding match in the other table. |
| **Equivalent Rewrite** | A `RIGHT JOIN` can be rewritten as a `LEFT JOIN` by swapping the table order. |

## ⚙️ SQL Joins and Commands

| Join / Clause | Purpose | Example |
|---|---|---|
| `RIGHT JOIN` | Keeps all rows from the right table. | `A RIGHT JOIN B ON A.ID = B.ID` |
| `RIGHT OUTER JOIN` | Same as `RIGHT JOIN`. | `A RIGHT OUTER JOIN B ON A.ID = B.ID` |
| `LEFT JOIN` | Keeps all rows from the left table. | `B LEFT JOIN A ON A.ID = B.ID` |
| `IS NULL` | Identifies unmatched rows. | `WHERE A.ID IS NULL` |
| `NOT EXISTS` | Finds rows without matching records. | `WHERE NOT EXISTS (...)` |

## 💻 Syntax / Commands Practiced

```sql
-- Basic RIGHT JOIN
SELECT *
FROM A
RIGHT JOIN B
    ON A.ID = B.ID;

-- Equivalent LEFT JOIN
SELECT *
FROM B
LEFT JOIN A
    ON A.ID = B.ID;

-- Find unmatched rows from the left table
SELECT *
FROM A
RIGHT JOIN B
    ON A.ID = B.ID
WHERE A.ID IS NULL;
```

## 📝 Practice Tasks

Complete the following exercises in `practice.sql`.

| # | Task |
|:-:|---|
| 01 | Show every department, even if it has no doctor, using `RIGHT JOIN`. |
| 02 | Rewrite the previous query using `LEFT JOIN`. |
| 03 | Count doctors per department, including departments with zero doctors. |
| 04 | Find departments that do not have any doctors. |
| 05 | Rewrite Task 4 using `NOT EXISTS` instead of an outer join. |

**Practice Rule:** Write your own answers first. Check them with `solutions.sql` only after you have tried.

## 📁 Files in This Folder

| File | Description |
|---|---|
| `README.md` | Summary and key definitions. |
| `right-join.txt` | Detailed notes with explanations and examples. |
| `practice.sql` | Practice tasks, ready for your answers. |
| `solutions.sql` | Model answers for checking your work. |

## 💡 Key Takeaway

`RIGHT JOIN` keeps all records from the right table, even when no matching record exists in the left table. Remember that `RIGHT JOIN` is equivalent to `LEFT JOIN` with the table order reversed. In practice, prefer `LEFT JOIN` because it is generally easier to read and maintain.

---

[**📝 Practical Questions DAY-11**](https://github.com/AbubakerAfzal01/sql-practice/blob/main/Day-11/practice.sql)　 [**💡 View Solutions DAY-11**](https://github.com/AbubakerAfzal01/sql-practice/blob/main/Day-11/solutions.sql)

`◀` [Day 10](https://github.com/AbubakerAfzal01/sql-practice/tree/main/Day-10) ── **● Day 11** ── [Day 12](https://github.com/AbubakerAfzal01/sql-practice/tree/main/Day-12) `▶`

<p align="center">
  <a href="https://github.com/AbubakerAfzal01/sql-practice">🎓 Course Home</a>
</p>

<p align="center">
  <a href="https://github.com/AbubakerAfzal01/">🏠 GitHub Profile</a>
</p>
