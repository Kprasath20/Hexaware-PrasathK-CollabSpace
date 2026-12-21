-- Day 8 Set 3: Retail Inventory Reservation (MySQL 8.0 / InnoDB)
CREATE DATABASE IF NOT EXISTS RetailReservation_Assessment; USE RetailReservation_Assessment;
DROP TABLE IF EXISTS OrderLines; DROP TABLE IF EXISTS Orders; DROP TABLE IF EXISTS Products;
CREATE TABLE Products (ProductID INT PRIMARY KEY,ProductName VARCHAR(80),Category VARCHAR(50),Stock INT NOT NULL CHECK(Stock>=0),UnitPrice DECIMAL(10,2) NOT NULL) ENGINE=InnoDB;
CREATE TABLE Orders (OrderID INT AUTO_INCREMENT PRIMARY KEY,CustomerID INT NOT NULL,OrderDate DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,Status VARCHAR(20) NOT NULL DEFAULT 'Reserved') ENGINE=InnoDB;
CREATE TABLE OrderLines (OrderLineID INT AUTO_INCREMENT PRIMARY KEY,OrderID INT NOT NULL,ProductID INT NOT NULL,Quantity INT NOT NULL CHECK(Quantity>0),UnitPrice DECIMAL(10,2) NOT NULL,FOREIGN KEY(OrderID) REFERENCES Orders(OrderID),FOREIGN KEY(ProductID) REFERENCES Products(ProductID)) ENGINE=InnoDB;
INSERT INTO Products VALUES(1,'Laptop','Electronics',5,50000),(2,'Mouse','Electronics',50,700),(3,'Chair','Home',20,3500),(4,'Desk','Home',2,8000);
DROP PROCEDURE IF EXISTS ReserveOrder;
DELIMITER $$
CREATE PROCEDURE ReserveOrder(IN p_customer_id INT,IN p_product_id INT,IN p_qty INT,IN p_force_failure BOOLEAN,OUT p_result VARCHAR(255))
BEGIN
 DECLARE v_price DECIMAL(10,2); DECLARE v_rows INT DEFAULT 0; DECLARE v_order_id INT; DECLARE v_message TEXT DEFAULT '';
 DECLARE EXIT HANDLER FOR SQLEXCEPTION BEGIN GET DIAGNOSTICS CONDITION 1 v_message=MESSAGE_TEXT; ROLLBACK; SET p_result=CONCAT('ROLLED BACK: ',v_message); END;
 SET p_result=''; START TRANSACTION;
 IF p_qty<=0 THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT='Quantity must be positive'; END IF;
 SELECT UnitPrice INTO v_price FROM Products WHERE ProductID=p_product_id FOR UPDATE;
 IF v_price IS NULL THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT='Product does not exist'; END IF;
 UPDATE Products SET Stock=Stock-p_qty WHERE ProductID=p_product_id AND Stock>=p_qty;
 SET v_rows=ROW_COUNT();
 IF v_rows<>1 THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT='Insufficient stock'; END IF;
 INSERT INTO Orders(CustomerID) VALUES(p_customer_id); SET v_order_id=LAST_INSERT_ID();
 INSERT INTO OrderLines(OrderID,ProductID,Quantity,UnitPrice) VALUES(v_order_id,p_product_id,p_qty,v_price);
 IF p_force_failure THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT='Simulated payment failure'; END IF;
 COMMIT; SET p_result='ORDER RESERVED';
END$$
DELIMITER ;
CALL ReserveOrder(1,2,3,FALSE,@reserve_ok); SELECT @reserve_ok AS ReservationResult;
-- Deliberate insufficient-stock case; stock and order tables remain unchanged.
CALL ReserveOrder(1,4,10,FALSE,@reserve_fail); SELECT @reserve_fail AS InsufficientStockResult;
-- Deliberate post-insert failure; all changes roll back.
CALL ReserveOrder(1,2,1,TRUE,@payment_fail); SELECT @payment_fail AS PaymentFailureResult;
-- Historical completed sales make the monthly LEAD/LAG report show adjacent periods.
INSERT INTO Orders(CustomerID,OrderDate,Status) VALUES(1,'2026-11-15 10:00:00','Completed'),(1,'2026-12-05 10:00:00','Completed');
SET @nov_order=LAST_INSERT_ID(); SET @dec_order=@nov_order+1;
INSERT INTO OrderLines(OrderID,ProductID,Quantity,UnitPrice) VALUES(@nov_order,1,1,50000),(@nov_order,2,4,700),(@dec_order,1,2,50000),(@dec_order,3,1,3500);
SELECT * FROM Products; SELECT * FROM Orders; SELECT * FROM OrderLines;
-- Correlated subquery: products below the average stock in their category.
SELECT p.* FROM Products p WHERE p.Stock<(SELECT AVG(p2.Stock) FROM Products p2 WHERE p2.Category=p.Category);
