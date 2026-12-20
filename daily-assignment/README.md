# Completed Daily Assignments

Solutions are arranged in the supplied date-and-scenario folder layout. The Dec 16–19 database work has been adapted to **MySQL 8.0 + MongoDB 8.0 only**; no SQL Server/SSMS scripts are intended in these folders.

| Folder | Original assignment | Database tools |
|---|---|---|
| dec-14 | Day 1 – Problem Solving Techniques and Data Structures I | Python |
| dec-15 | Day 2 – Problem Solving Techniques and Data Structures II | Python |
| dec-16 | Day 5 – Databases, Normalisation and Data Definition | MySQL + MongoDB |
| dec-17 | Day 6 – Functions, Aggregation, Grouping and Joins | MySQL + MongoDB |
| dec-18 | Day 7 – Joins, Subqueries and Lookups | MySQL + MongoDB |
| dec-19 | Day 8 – CTEs, Window Functions and Transactions | MySQL + MongoDB |

## Running Dec 16–19
1. Use **MySQL 8.0** with the InnoDB storage engine. Open each set's `.sql` file in MySQL Workbench and run files in the order shown in that day's README. Each set creates/uses its own database.
2. Run MongoDB `.js` files with `mongosh --file <filename>.js` against MongoDB 8.0. MongoDB transaction examples require a replica set or sharded cluster; they do not run on a standalone server.
3. Read each set's `NOTE.md`, `join_notes.md` or `notes.md` before execution. Some scripts intentionally demonstrate a failed operation; those are caught inside stored procedures or commented so they can be tested individually.

**Compatibility note:** The original training PDFs specify SQL Server. This version is intentionally translated to MySQL at the user's request. MySQL does not implement `FULL OUTER JOIN` or SQL Server's named `SNAPSHOT` isolation level; the Day 18 full join is expressed as `LEFT JOIN` + `UNION ALL`, and the Day 19 isolation note explains InnoDB `REPEATABLE READ` as the closest snapshot-style comparison.

The MySQL scripts were statically reviewed for SQL Server-only syntax. This environment does not have a live MySQL or MongoDB server, so they have not been executed against database instances. Run them in MySQL Workbench/mongosh and capture the resulting output for submission.
