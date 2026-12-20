-- MySQL 8.0 compatible script
-- Day 7 Set 1 Logistics Shipment Analysis
CREATE DATABASE IF NOT EXISTS LogisticsShipments_Assessment;
USE LogisticsShipments_Assessment;
DROP TABLE IF EXISTS DeliveryEvents;DROP TABLE IF EXISTS Shipments;DROP TABLE IF EXISTS Employees;DROP TABLE IF EXISTS Hubs;DROP TABLE IF EXISTS Carriers;DROP TABLE IF EXISTS Customers;
CREATE TABLE Customers (CustomerID int PRIMARY KEY,CustomerName varchar(80)) ENGINE=InnoDB;
CREATE TABLE Carriers (CarrierID int PRIMARY KEY,CarrierName varchar(80)) ENGINE=InnoDB;
CREATE TABLE Hubs (HubID int PRIMARY KEY,HubName varchar(80)) ENGINE=InnoDB;
CREATE TABLE Employees (EmployeeID int PRIMARY KEY,EmployeeName varchar(80),SupervisorID int NULL, CONSTRAINT FK_Employees_SupervisorID FOREIGN KEY(SupervisorID) REFERENCES Employees(EmployeeID)) ENGINE=InnoDB;
CREATE TABLE Shipments (ShipmentID int PRIMARY KEY,CustomerID int,CarrierID int,OriginHub int,DestinationHub int,ShipDate date,DeliveredDate date NULL,Cost decimal(10,2), CONSTRAINT FK_Shipments_CustomerID FOREIGN KEY(CustomerID) REFERENCES Customers(CustomerID), CONSTRAINT FK_Shipments_CarrierID FOREIGN KEY(CarrierID) REFERENCES Carriers(CarrierID), CONSTRAINT FK_Shipments_OriginHub FOREIGN KEY(OriginHub) REFERENCES Hubs(HubID), CONSTRAINT FK_Shipments_DestinationHub FOREIGN KEY(DestinationHub) REFERENCES Hubs(HubID)) ENGINE=InnoDB;
CREATE TABLE DeliveryEvents (EventID int PRIMARY KEY,ShipmentID int,EventName varchar(50),EventAt DATETIME, CONSTRAINT FK_DeliveryEvents_ShipmentID FOREIGN KEY(ShipmentID) REFERENCES Shipments(ShipmentID)) ENGINE=InnoDB;
INSERT Customers VALUES(1,'Asha'),(2,'Bala'),(3,'Charu'),(4,'Deepak');
INSERT Carriers VALUES(1,'FastShip'),(2,'RoadRunner'),(3,'AirCargo');
INSERT Hubs VALUES(1,'Chennai'),(2,'Coimbatore'),(3,'Bengaluru'),(4,'Hyderabad');
INSERT Employees VALUES(1,'Manager',NULL),(2,'Agent A',1),(3,'Agent B',1),(4,'Agent C',2);
INSERT Shipments VALUES(1,1,1,1,2,'2026-11-01','2026-11-05',500),(2,2,2,2,3,'2026-11-02','2026-11-03',700),(3,3,1,1,4,'2026-11-03',NULL,900),(4,1,3,3,4,'2026-11-04','2026-11-10',650),(5,1,2,2,1,'2026-11-05','2026-11-06',550),(6,1,1,4,3,'2026-11-06','2026-11-08',600);
INSERT DeliveryEvents VALUES(1,1,'Picked','2026-11-01'),(2,1,'Delivered','2026-11-05'),(3,2,'Delivered','2026-11-03');
-- 1 delayed > 2 days with carrier
SELECT s.ShipmentID,c.CarrierName,DATEDIFF(s.DeliveredDate,s.ShipDate) TransitDays FROM Shipments s JOIN Carriers c ON c.CarrierID=s.CarrierID WHERE s.DeliveredDate>DATE_ADD(s.ShipDate, INTERVAL 2 DAY);
-- 2 hubs with no outbound shipments
SELECT h.HubName FROM Hubs h LEFT JOIN Shipments s ON s.OriginHub=h.HubID WHERE s.ShipmentID IS NULL;
-- 3 employees and supervisors (self join)
SELECT e.EmployeeName, sup.EmployeeName Supervisor FROM Employees e LEFT JOIN Employees sup ON sup.EmployeeID=e.SupervisorID;
-- 4 shipment + customer + carrier
SELECT s.ShipmentID,cu.CustomerName,ca.CarrierName FROM Shipments s INNER JOIN Customers cu ON cu.CustomerID=s.CustomerID INNER JOIN Carriers ca ON ca.CarrierID=s.CarrierID;
-- 5 all hubs and shipment activity (FULL JOIN)
SELECT h.HubName,s.ShipmentID FROM Hubs h LEFT JOIN Shipments s ON s.OriginHub=h.HubID
UNION ALL
SELECT h.HubName,s.ShipmentID FROM Shipments s LEFT JOIN Hubs h ON h.HubID=s.OriginHub WHERE h.HubID IS NULL;
-- 6 customers who shipped to every hub
SELECT cu.CustomerName FROM Customers cu WHERE NOT EXISTS(SELECT 1 FROM Hubs h WHERE NOT EXISTS(SELECT 1 FROM Shipments s WHERE s.CustomerID=cu.CustomerID AND s.DestinationHub=h.HubID));
-- 7 carriers whose average delay exceeds overall average
SELECT ca.CarrierName,AVG(CAST(DATEDIFF(s.DeliveredDate,s.ShipDate) AS DECIMAL(10,2))) AvgDays FROM Carriers ca JOIN Shipments s ON s.CarrierID=ca.CarrierID WHERE s.DeliveredDate IS NOT NULL GROUP BY ca.CarrierName HAVING AVG(CAST(DATEDIFF(s.DeliveredDate,s.ShipDate) AS DECIMAL(10,2)))>(SELECT AVG(CAST(DATEDIFF(DeliveredDate,ShipDate) AS DECIMAL(10,2))) FROM Shipments WHERE DeliveredDate IS NOT NULL);
-- 8 IN: customers with a shipment to hub 4
SELECT * FROM Customers WHERE CustomerID IN(SELECT CustomerID FROM Shipments WHERE DestinationHub=4);
-- 9 second-highest shipping cost per hub
SELECT h.HubName,(SELECT MAX(x.Cost) FROM Shipments x WHERE x.OriginHub=h.HubID AND x.Cost<(SELECT MAX(y.Cost) FROM Shipments y WHERE y.OriginHub=h.HubID)) SecondHighestCost FROM Hubs h;
-- 10 ANY / ALL comparison
SELECT * FROM Shipments WHERE Cost>ANY(SELECT Cost FROM Shipments WHERE CarrierID=2);
SELECT * FROM Shipments WHERE Cost>ALL(SELECT Cost FROM Shipments WHERE CarrierID=2);
-- Rewrite example: EXISTS customer-with-shipment can be expressed as an INNER JOIN + DISTINCT; EXISTS communicates existence intent.
SELECT DISTINCT cu.CustomerID,cu.CustomerName FROM Customers cu JOIN Shipments s ON s.CustomerID=cu.CustomerID;

-- Second rewrite: IN subquery for customers shipping to hub 4, expressed as a JOIN.
SELECT DISTINCT c.CustomerID,c.CustomerName FROM Customers c JOIN Shipments s ON s.CustomerID=c.CustomerID WHERE s.DestinationHub=4;
