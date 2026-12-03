# Day 29 - Indexing and Execution Plans

## What You Will Learn
- What an index is and how it speeds up reads
- Clustered vs non-clustered indexes
- Composite and covering indexes
- Reading the Actual Execution Plan and STATISTICS IO
- Writing queries that can use indexes (sargable)

## Key Definitions
- **Index:** A sorted structure (usually a B-tree) that lets SQL Server find rows without reading the whole table.
- **Clustered index:** Its leaf level contains the table rows in clustered-key order; SQL does not guarantee query output order without `ORDER BY`. A table can have only one, and a primary key is clustered by default unless another choice is made.
- **Non-clustered index:** A separate structure with pointers to the rows; a table can have many.
- **Composite index:** An index on two or more columns.
- **Covering index:** An index that contains every column a query needs (using INCLUDE), so no table lookup is needed.
- **Index Seek / Index Scan / Table Scan:** A seek navigates to qualifying keys; a scan reads many or all entries. Neither is automatically better; the right choice depends on selectivity and table size.
- **Execution plan:** A map showing how SQL Server runs a query: which indexes, which joins, and how costly each step is.
- **Sargable:** A condition written so an index can be used, e.g. col = 5 or col >= '2026-01-01'. Wrapping the column in a function usually makes it non-sargable.
- **Logical reads:** The number of data pages read; shown by SET STATISTICS IO ON and useful alongside CPU, elapsed time, and the execution plan.

## Syntax / Commands Practiced

```sql
CREATE NONCLUSTERED INDEX IX_name ON t(col1, col2) INCLUDE (col3);
CREATE UNIQUE INDEX UX_name ON t(col);
DROP INDEX IX_name ON t;
SET STATISTICS IO ON;  SET STATISTICS TIME ON;
SSMS: Ctrl+M = Include Actual Execution Plan
```

## Practice Tasks
1. Create the big table and compare logical reads before and after creating an index on AppointmentDate.
2. Create a composite index on (PatientID, AppointmentDate).
3. Rewrite YEAR(AppointmentDate) = 2026 as a sargable condition.
4. List the indexes of the Appointments table and explain why indexing every column is a bad idea.
5. Compare a date equality predicate with a YEAR(date) predicate in the actual execution plan.

Write your answers in `practice.sql`. Check them with `solutions.sql` only after you have tried.

## Files in This Folder
- `README.md` - summary and key definitions
- `indexing-and-execution-plans.txt` - detailed notes with explanations and examples
- `practice.sql` - the tasks, ready for your answers
- `solutions.sql` - model answers

## Key Takeaway
Indexes speed up reads and slow down writes; verify every optimization with the execution plan and logical reads.
