# Bank Branch Accounts and Customer Activity

**Source:** Day5 assignment, Set 2.

This solution folder addresses the business scenario and its requested deliverables. Files currently included: collections.js, normalisation.md, schema.sql, seed_data.sql.

## Run
Run `schema.sql` first and then `seed_data.sql` in MySQL Workbench. Run `collections.js` with `mongosh`. The SQL setup creates assessment-specific tables and sample rows.

**Validation note:** MySQL and MongoDB commands have not been executed against live database services here; inspect the scripts and run them in your training environment.


The `seed_data.sql` script also demonstrates `DELETE` rollback and the implicit-commit behaviour of MySQL `TRUNCATE` and `DROP TABLE`. In MySQL, `TRUNCATE` and `DROP` are DDL statements and cannot be rolled back like an InnoDB `DELETE`.
