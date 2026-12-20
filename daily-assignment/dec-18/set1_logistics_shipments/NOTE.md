# Logistics Shipment Analysis

**Source:** Day7 assignment, Set 1.

This solution folder addresses the business scenario and its requested deliverables. Files currently included: advanced_reports.sql, join_notes.md, reports.js.

## Run
Run `advanced_reports.sql` in MySQL Workbench and `reports.js` with `mongosh`. The SQL file includes join, subquery and nested-subquery examples; the JavaScript file contains `$lookup` pipelines.

**Validation note:** MySQL and MongoDB commands have not been executed against live database services here; inspect the scripts and run them in your training environment.


MySQL has no `FULL OUTER JOIN`; the equivalent result is implemented using `LEFT JOIN` plus unmatched right-side rows with `UNION ALL`. See `join_notes.md`.
