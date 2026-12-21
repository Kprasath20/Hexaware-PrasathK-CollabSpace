-- Day 8 Set 2: Airline Seat Booking (MySQL 8.0 / InnoDB)
CREATE DATABASE IF NOT EXISTS AirlineBooking_Assessment; USE AirlineBooking_Assessment;
DROP TABLE IF EXISTS Bookings; DROP TABLE IF EXISTS Seats;
CREATE TABLE Seats (SeatID INT PRIMARY KEY,FlightID INT NOT NULL,SeatNo VARCHAR(5) NOT NULL,Status VARCHAR(20) NOT NULL DEFAULT 'Available',UNIQUE KEY uq_flight_seat(FlightID,SeatNo)) ENGINE=InnoDB;
CREATE TABLE Bookings (BookingID INT AUTO_INCREMENT PRIMARY KEY,SeatID INT NOT NULL UNIQUE,PassengerName VARCHAR(80) NOT NULL,Fare DECIMAL(10,2) NOT NULL,BookedAt DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,FOREIGN KEY(SeatID) REFERENCES Seats(SeatID)) ENGINE=InnoDB;
INSERT INTO Seats(SeatID,FlightID,SeatNo) VALUES(1,100,'1A'),(2,100,'1B'),(3,100,'1C');
DROP PROCEDURE IF EXISTS BookSeat;
DELIMITER $$
CREATE PROCEDURE BookSeat(IN p_seat_id INT,IN p_passenger VARCHAR(80),IN p_fare DECIMAL(10,2),OUT p_result VARCHAR(255))
BEGIN
 DECLARE v_rows INT DEFAULT 0; DECLARE v_message TEXT DEFAULT '';
 DECLARE EXIT HANDLER FOR SQLEXCEPTION BEGIN GET DIAGNOSTICS CONDITION 1 v_message=MESSAGE_TEXT; ROLLBACK; SET p_result=CONCAT('BOOKING FAILED: ',v_message); END;
 SET p_result=''; SET TRANSACTION ISOLATION LEVEL SERIALIZABLE; START TRANSACTION;
 UPDATE Seats SET Status='Booked' WHERE SeatID=p_seat_id AND Status='Available';
 SET v_rows=ROW_COUNT();
 IF v_rows<>1 THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT='Seat is not available or does not exist'; END IF;
 INSERT INTO Bookings(SeatID,PassengerName,Fare) VALUES(p_seat_id,p_passenger,p_fare);
 COMMIT; SET p_result='BOOKED';
END$$
DELIMITER ;
CALL BookSeat(1,'Passenger A',4500,@booking_result); SELECT @booking_result AS BookingResult;
-- Run this second call in another session while the first session is booking to observe lock/wait behaviour.
-- After the first commits, this call returns BOOKING FAILED because the seat is no longer available.
CALL BookSeat(1,'Passenger B',4500,@second_result); SELECT @second_result AS SecondBookingResult;
-- Another seat with the same fare demonstrates tied RANK and DENSE_RANK values.
CALL BookSeat(2,'Passenger C',4500,@third_result); SELECT @third_result AS ThirdBookingResult;
SELECT b.PassengerName,b.Fare,s.FlightID,s.SeatNo FROM Bookings b JOIN Seats s ON s.SeatID=b.SeatID;
-- For the concurrency demonstration, open two Workbench connections and run the same CALL at nearly the same time.
