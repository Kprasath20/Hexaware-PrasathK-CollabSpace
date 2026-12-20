## Reservation and MongoDB notes

The MySQL stored procedure uses InnoDB transactions and a conditional stock decrement. If stock is insufficient, the order header and lines are not inserted. If a later simulated payment failure occurs, the handler rolls back the stock decrement and all order rows. The correlated subquery compares each product's stock with the average stock of its category. `ROW_NUMBER() OVER(PARTITION BY Category...)` ranks products within categories; `LAG` and `LEAD` compare adjacent monthly sales periods.

A MongoDB single-document `$inc` is atomic and sufficient when only the stock document changes. A multi-document transaction is needed when stock, order and order-line documents must commit or roll back together.
