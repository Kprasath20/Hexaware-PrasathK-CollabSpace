## Isolation levels and savepoints (MySQL 8.0 / InnoDB)

- **READ COMMITTED:** each consistent read sees the latest committed version at the start of that statement. A later statement in the same transaction can see newer commits.
- **REPEATABLE READ:** InnoDB's default; ordinary consistent reads in a transaction use a consistent snapshot. This provides snapshot-style consistent reads, although MySQL does not name the isolation level SNAPSHOT.
- **Two-session demonstration:** Session A: `SET SESSION TRANSACTION ISOLATION LEVEL REPEATABLE READ; START TRANSACTION; SELECT Balance FROM Accounts WHERE AccountID=1;` Session B: `UPDATE Accounts SET Balance=Balance-100 WHERE AccountID=1; COMMIT;` Session A repeats the SELECT (same snapshot), then COMMIT. Repeat with READ COMMITTED to observe the later committed value on the second SELECT.
- **Savepoint:** the stored procedure creates `SAVEPOINT fee_posting`. Its nested error handler uses `ROLLBACK TO SAVEPOINT fee_posting`, so a failed fee insert is undone while the core transfer can still commit. The separate deliberate post-debit failure triggers the outer handler and rolls back the entire transfer.
- MongoDB multi-document transactions provide the same all-or-nothing update across account documents, but require a replica set or sharded cluster and add coordination/transaction overhead.
