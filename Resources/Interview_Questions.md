# Common SQL Interview Questions with Answers

**1. What is the difference between DBMS and RDBMS?**
A DBMS stores and manages data (possibly as files, without relationships). An RDBMS stores data in related tables using keys and supports SQL, constraints and transactions.

**2. Primary key vs unique key vs foreign key?**
A primary key uniquely identifies each row (no NULL, one per table). A unique key also enforces uniqueness but allows one NULL and many per table. A foreign key refers to a primary/unique key of another table to enforce a relationship.

**3. DELETE vs TRUNCATE vs DROP?**
DELETE removes selected rows and can be rolled back. TRUNCATE removes all rows quickly and resets identity. DROP removes the whole table.

**4. WHERE vs HAVING?**
WHERE filters rows before grouping; HAVING filters groups after grouping and can use aggregates.

**5. INNER vs LEFT vs FULL join?**
INNER returns matching rows only. LEFT returns all left rows plus matches. FULL returns all rows from both sides.

**6. What is normalization? Explain 1NF, 2NF, 3NF.**
Normalization removes redundancy. 1NF: atomic values and no repeating groups. 2NF: 1NF and no partial dependency on part of a composite key. 3NF: 2NF and no transitive dependency.

**7. What are ACID properties?**
Atomicity (all or nothing), Consistency (valid state to valid state), Isolation (concurrent transactions do not interfere), Durability (committed data survives failures).

**8. Clustered vs non-clustered index?**
A clustered index stores the table rows at its leaf level in clustered-key order; query output still needs ORDER BY. A table can have one clustered index. A non-clustered index is a separate structure with row locators; there can be many.

**9. View vs stored procedure?**
A view is a saved SELECT used like a table. A stored procedure is a saved batch of T-SQL with parameters and logic, executed with EXEC.

**10. CTE vs subquery vs temp table?**
A subquery is nested inside a query; a CTE names a query for the next statement for readability; a temp table physically stores data in tempdb and can be reused and indexed.

**11. ROW_NUMBER vs RANK vs DENSE_RANK?**
ROW_NUMBER gives unique numbers. RANK gives the same rank to ties and skips numbers after them. DENSE_RANK gives the same rank to ties without gaps.

**12. What is a deadlock and how is it resolved?**
Two sessions wait for locks held by each other. SQL Server picks a victim and rolls it back (error 1205). Avoid by accessing objects in the same order and keeping transactions short.

**13. UNION vs UNION ALL?**
UNION removes duplicates; UNION ALL keeps them and avoids duplicate elimination. Actual performance depends on the query and data.

**14. How do you find duplicate rows?**
SELECT col, COUNT(*) FROM t GROUP BY col HAVING COUNT(*) > 1;

**15. How do you get the second highest salary?**
SELECT MAX(Salary) FROM Doctors WHERE Salary < (SELECT MAX(Salary) FROM Doctors); or use DENSE_RANK() = 2.

**16. What is a correlated subquery?**
A subquery that refers to a column of the outer query and is evaluated for each outer row.

**17. What is NULL and how does it behave?**
NULL means unknown. Comparisons with NULL are UNKNOWN, so use IS NULL. Aggregates ignore NULL except COUNT(*).

**18. How do you optimize a slow query?**
Check the execution plan, add suitable indexes, avoid SELECT *, make conditions sargable, avoid unnecessary joins and functions on columns, and update statistics.

**19. What are isolation levels?**
They control how transactions see each other's changes: READ UNCOMMITTED, READ COMMITTED, REPEATABLE READ, SERIALIZABLE and SNAPSHOT.

**20. What is denormalization and when is it used?**
Deliberately adding redundancy to speed up reads, mainly in reporting or data warehouse systems.
