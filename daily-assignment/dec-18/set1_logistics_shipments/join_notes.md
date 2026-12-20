Join choices: INNER JOIN for matched shipment/customer/carrier records; LEFT JOIN for hubs/employees that may lack related rows; FULL JOIN to retain unmatched hubs and shipment origins; self join for employee-supervisor hierarchy. NOT EXISTS implements relational division for customers shipping to every hub. The IN filter for customers shipping to hub 4 is also rewritten as a JOIN with DISTINCT at the end of the SQL file. ANY means greater than at least one returned cost; ALL means greater than every returned cost. Embedding is preferable for small, bounded event arrays read with a shipment; `$lookup` is suitable for independently managed or large related collections.


## MySQL note: FULL OUTER JOIN
MySQL 8.0 does not implement `FULL OUTER JOIN`. The equivalent in `advanced_reports.sql` is written as a `LEFT JOIN` plus a second `LEFT JOIN` for unmatched rows, combined with `UNION ALL`. This preserves rows from both sides without duplicating matched rows.
