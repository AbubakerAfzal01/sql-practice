# Day 28 - Transactions and ACID

## What You Will Learn
- What a transaction is and why it matters
- The ACID properties
- BEGIN TRAN, COMMIT, ROLLBACK, SAVE TRANSACTION
- TRY...CATCH error handling
- Isolation levels, blocking and deadlocks

## Key Definitions
- **Transaction:** A group of SQL statements that succeed or fail as one unit.
- **Atomicity:** All statements in the transaction happen, or none of them do.
- **Consistency:** A transaction moves the database from one valid state to another valid state.
- **Isolation:** Concurrent transactions do not interfere with each other in unexpected ways.
- **Durability:** Once committed, the changes survive crashes and restarts.
- **COMMIT / ROLLBACK:** COMMIT saves the changes permanently; ROLLBACK undoes them.
- **Isolation level:** The setting that controls how much one transaction can see of another's uncommitted work.
- **Dirty read:** Reading data that another transaction has changed but not yet committed.
- **Non-repeatable read:** Reading the same row twice in a transaction and getting different values.
- **Phantom read:** A repeated query returns new rows that were inserted by another transaction.
- **Blocking:** One session waits because another holds a lock on the same data.
- **Deadlock:** Two sessions each wait for a lock held by the other; SQL Server kills one (the victim).

## Syntax / Commands Practiced

```sql
BEGIN TRAN; ... COMMIT;  /  ROLLBACK;
SAVE TRANSACTION sp1;  ROLLBACK TRANSACTION sp1;
BEGIN TRY ... END TRY BEGIN CATCH ... END CATCH
SET TRANSACTION ISOLATION LEVEL READ COMMITTED;
SET XACT_ABORT ON;
```

## Practice Tasks
1. Write a transaction that books an appointment and creates its bill; roll back on any error.
2. Demonstrate a failing transaction that rolls back (use an invalid PatientID).
3. Use a savepoint to undo only part of a transaction.
4. Open two SSMS windows and observe blocking; then explain dirty read vs non-repeatable read in your own words.
5. Update a doctor's salary inside a transaction, verify it, then roll it back and verify the original value.

Write your answers in `practice.sql`. Check them with `solutions.sql` only after you have tried.

## Files in This Folder
- `README.md` - summary and key definitions
- `transactions-and-acid.txt` - detailed notes with explanations and examples
- `practice.sql` - the tasks, ready for your answers
- `solutions.sql` - model answers

## Key Takeaway
A transaction makes several changes behave as one; always handle errors with TRY...CATCH and keep transactions short.

Note: SNAPSHOT isolation requires `ALLOW_SNAPSHOT_ISOLATION` to be enabled for the database; it is not automatically enabled everywhere.
