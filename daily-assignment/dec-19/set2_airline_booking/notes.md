## Concurrency and ranking notes (MySQL 8.0 / InnoDB)

The procedure uses a conditional `UPDATE ... WHERE Status='Available'` inside a SERIALIZABLE transaction. InnoDB locks the affected row; a unique key on `Bookings.SeatID` is an additional integrity guard. Two sessions attempting the same seat cannot both commit: one succeeds and the other waits or receives a not-available result after the first commits. Open two MySQL Workbench connections and call `BookSeat` for SeatID 3 from both sessions to observe the lock/wait outcome.

`RANK()` leaves gaps after ties (for example 1, 1, 3); `DENSE_RANK()` does not (1, 1, 2). The seed calls book two different seats at the same fare so the tie is visible. The running revenue is `SUM(Fare) OVER` partitioned by flight.
