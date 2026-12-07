#  Day 04 — LIKE, IN, BETWEEN and Paging

<sub>PHASE 01 · SQL SERVER FOUNDATIONS · DAY 04 OF 34</sub>

##  What You Will Learn

- Searching text patterns using `LIKE` and wildcards.
- Matching multiple values using `IN`.
- Filtering values within a range using `BETWEEN`.
- Checking missing values using `IS NULL` and `IS NOT NULL`.
- Displaying results page by page using `OFFSET ... FETCH`.

##  Key Definitions

| Term | Definition |
|---|---|
| **LIKE** | Compares text values against a specified pattern to find matching records. |
| **Wildcard** | A special character used with `LIKE` to represent characters in a search pattern. `%` represents zero or more characters, `_` represents exactly one character, and `[abc]` matches any one listed character. |
| **IN** | Checks whether a value matches any value in a specified list. |
| **BETWEEN** | Checks whether a value falls within a specified range. Both the starting and ending values are included. |
| **IS NULL** | Checks whether a column contains a missing or unknown value (`NULL`). |
| **Pagination** | Divides query results into smaller pages, for example, displaying 10 rows per page. |
| **OFFSET ... FETCH** | Skips a specified number of rows and retrieves the next specified number of rows. It requires an `ORDER BY` clause. |

##  SQL Operators and Clauses

| Operator / Clause | Purpose | Example |
|---|---|---|
| `LIKE` | Searches for matching text patterns. | `WHERE Name LIKE 'A%'` |
| `%` | Matches zero or more characters. | `LIKE 'A%'` |
| `_` | Matches exactly one character. | `LIKE '_a%'` |
| `[abc]` | Matches any one character from the list. | `LIKE '[ABC]%'` |
| `IN` | Matches values from a specified list. | `WHERE DeptID IN (1, 3, 5)` |
| `BETWEEN` | Matches values within an inclusive range. | `WHERE Age BETWEEN 10 AND 20` |
| `IS NULL` | Finds missing values. | `WHERE Phone IS NULL` |
| `IS NOT NULL` | Finds values that are not missing. | `WHERE Phone IS NOT NULL` |
| `OFFSET` | Skips a specified number of rows. | `OFFSET 5 ROWS` |
| `FETCH NEXT` | Retrieves the next specified number of rows. | `FETCH NEXT 5 ROWS ONLY` |

##  Syntax / Commands Practiced

```sql
-- Search using LIKE
SELECT cols
FROM table_name
WHERE column_name LIKE 'A%';

-- Match values from a list
SELECT cols
FROM table_name
WHERE column_name IN ('a', 'b', 'c');

-- Filter values within a range
SELECT cols
FROM table_name
WHERE column_name BETWEEN 10 AND 20;

-- Find missing values
SELECT cols
FROM table_name
WHERE column_name IS NULL;

-- Find values that are not missing
SELECT cols
FROM table_name
WHERE column_name IS NOT NULL;

-- Pagination using OFFSET and FETCH
SELECT cols
FROM table_name
ORDER BY column_name
OFFSET 5 ROWS
FETCH NEXT 5 ROWS ONLY;
```

##  Practice Tasks

Complete the following exercises in `practice.sql`.

| # | Task |
|:-:|---|
| 01 | Find patients whose name ends with `'a'`. |
| 02 | Find doctors working in departments 1, 3 or 5 using `IN`. |
| 03 | Find appointments scheduled in October 2026 using `BETWEEN`. |
| 04 | Find patients who do not have a phone number. |
| 05 | Display page 2 of the patients list with 5 rows per page. |

**Practice Rule:** Write your own answers first. Check them with `solutions.sql` only after you have tried.

## 📁 Files in This Folder

| File | Description |
|---|---|
| `README.md` | Summary and key definitions. |
| `like-in-between-and-paging.txt` | Detailed notes with explanations and examples. |
| `practice.sql` | Practice tasks, ready for your answers. |
| `solutions.sql` | Model answers for checking your work. |

##  Key Takeaway

`LIKE` searches text patterns, `IN` matches values from a list, and `BETWEEN` checks inclusive ranges. `IS NULL` identifies missing data, while `OFFSET ... FETCH` helps display query results page by page. Remember that pagination requires `ORDER BY` for predictable results.

---

[**📝 Practical Questions DAY-04**](https://github.com/AbubakerAfzal01/sql-practice/blob/main/Day-04/practice.sql)　 [**💡 View Solutions DAY-04**](https://github.com/AbubakerAfzal01/sql-practice/blob/main/Day-04/solutions.sql)

`◀` [Day 03](https://github.com/AbubakerAfzal01/sql-practice/tree/main/Day-03) ── **● Day 04** ── [Day 05](https://github.com/AbubakerAfzal01/sql-practice/tree/main/Day-05) `▶`

<p align="center">
  <a href="https://github.com/AbubakerAfzal01/sql-practice">🗃️ Course Home</a>
</p>

<p align="center">
  <a href="https://github.com/AbubakerAfzal01/">🏠 GitHub Profile</a>
</p>
