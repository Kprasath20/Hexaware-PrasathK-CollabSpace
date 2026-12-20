# Hospital Patient Records and Clinical Notes

**Source:** Day5 assignment, Set 3.

This solution folder addresses the business scenario and its requested deliverables. Files currently included: collections.js, erd.md, schema.sql, seed_data.sql.

## Run
Run `schema.sql` first and then `seed_data.sql` in MySQL Workbench. Run `collections.js` with `mongosh`. The SQL setup creates assessment-specific tables and sample rows.

**Validation note:** MySQL and MongoDB commands have not been executed against live database services here; inspect the scripts and run them in your training environment.


The seed script demonstrates `ALTER TABLE ... ADD COLUMN insurance_id`, `RENAME TABLE Billing TO PatientBilling`, and `ALTER TABLE ... DROP CHECK CK_Billing_Amount`. The visit-date rule is enforced with insert/update triggers because MySQL CHECK constraints cannot use non-deterministic date functions such as CURRENT_DATE.
