# Retail Inventory and Product Reviews

**Source:** Day5 assignment, Set 1.

This solution folder addresses the business scenario and its requested deliverables. Files currently included: collections.js, erd.md, schema.sql, seed_data.sql.

## Run
Run `schema.sql` first and then `seed_data.sql` in MySQL Workbench. Run `collections.js` with `mongosh`. The SQL setup creates assessment-specific tables and sample rows.

**Validation note:** MySQL and MongoDB commands have not been executed against live database services here; inspect the scripts and run them in your training environment.


## MySQL and MongoDB operation comparison

| Task | MySQL | MongoDB |
|---|---|---|
| Structured product and stock records | Tables, primary/foreign keys, UNIQUE, CHECK, DEFAULT | Not used for the relational inventory core |
| Flexible customer reviews | Not stored in the relational schema | `reviews` collection with `$jsonSchema` validation |
| Add/read/change/remove review | `INSERT` / `SELECT` / `UPDATE` / `DELETE` are relational equivalents | `insertMany` / `find` / `updateOne` / `deleteOne` |

The SQL scripts in this folder target MySQL 8.0 and are intended to be run in `schema.sql` then `seed_data.sql` order.
