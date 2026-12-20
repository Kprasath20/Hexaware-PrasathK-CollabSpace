-- MySQL 8.0 compatible script
USE AirlineBooking_Assessment;
WITH Ranked AS (
 SELECT s.FlightID,b.PassengerName,b.Fare,
 RANK() OVER(PARTITION BY s.FlightID ORDER BY b.Fare DESC) AS FareRank,
 DENSE_RANK() OVER(PARTITION BY s.FlightID ORDER BY b.Fare DESC) AS DenseFareRank,
 SUM(b.Fare) OVER(PARTITION BY s.FlightID ORDER BY b.BookedAt,b.BookingID ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW) AS RunningRevenue
 FROM Bookings b JOIN Seats s ON s.SeatID=b.SeatID
) SELECT * FROM Ranked ORDER BY FlightID,FareRank;
-- RANK leaves gaps after ties; DENSE_RANK does not.
