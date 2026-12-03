# SQL Server (T-SQL) Cheatsheet

## Common syntax differences
| Task | SQL Server (T-SQL) | MySQL | PostgreSQL |
|---|---|---|---|
| First N rows | `TOP (10)` or `OFFSET ... FETCH` | `LIMIT 10` | `LIMIT 10` |
| Current date/time | `GETDATE()` | `NOW()` | `CURRENT_TIMESTAMP` |
| Replace NULL | `ISNULL(a,b)` or `COALESCE(a,b)` | `IFNULL(a,b)` or `COALESCE(a,b)` | `COALESCE(a,b)` |
| Auto number | `IDENTITY(1,1)` | `AUTO_INCREMENT` | `GENERATED ... AS IDENTITY` |
| Date difference | `DATEDIFF(day, start, end)` | `DATEDIFF(end, start)` (days) | subtract dates, or subtract timestamps for an interval |
| String concat | `CONCAT(a,b)` or `a + b` | `CONCAT(a,b)` | `CONCAT(a,b)` or `a || b` |

These are common forms, not drop-in equivalents in every context. Check the target engine's documentation before porting code.

## Logical order of a query
FROM -> JOIN -> WHERE -> GROUP BY -> HAVING -> SELECT -> DISTINCT -> ORDER BY -> TOP/OFFSET

## Joins
INNER: matches only | LEFT: all left + matches | RIGHT: all right + matches | FULL: everything | CROSS: every combination | SELF: table with itself

## Constraints
PRIMARY KEY, FOREIGN KEY, UNIQUE, NOT NULL, CHECK, DEFAULT

## Transactions
BEGIN TRAN; COMMIT; ROLLBACK; SAVE TRANSACTION name; @@TRANCOUNT

## Useful system queries
SELECT name FROM sys.tables;
EXEC sp_help 'Patients';
EXEC sp_helpindex 'Appointments';
SELECT * FROM sys.foreign_keys;
