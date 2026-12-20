-- MySQL 8.0 compatible script
-- Day 6 Set 1 Retail Sales Reporting. Sample schema + 8 reports.
CREATE DATABASE IF NOT EXISTS RetailSales_Assessment;
USE RetailSales_Assessment;
DROP TABLE IF EXISTS Payments; DROP TABLE IF EXISTS OrderItems; DROP TABLE IF EXISTS Orders; DROP TABLE IF EXISTS Products; DROP TABLE IF EXISTS Customers;
CREATE TABLE Customers (CustomerID int PRIMARY KEY,CustomerName varchar(80),City varchar(50)) ENGINE=InnoDB;
CREATE TABLE Products (ProductID int PRIMARY KEY,ProductName varchar(80),Category varchar(50),UnitPrice decimal(10,2)) ENGINE=InnoDB;
CREATE TABLE Orders (OrderID int PRIMARY KEY,CustomerID int,OrderDate date, CONSTRAINT FK_Orders_CustomerID FOREIGN KEY(CustomerID) REFERENCES Customers(CustomerID)) ENGINE=InnoDB;
CREATE TABLE Payments (PaymentID int PRIMARY KEY,OrderID int NOT NULL UNIQUE,Amount DECIMAL(10,2) NOT NULL,PaidAt DATE,CONSTRAINT FK_Payments_OrderID FOREIGN KEY(OrderID) REFERENCES Orders(OrderID)) ENGINE=InnoDB;
CREATE TABLE OrderItems (OrderID int,ProductID int,Quantity int,UnitPrice decimal(10,2),PRIMARY KEY(OrderID,ProductID), CONSTRAINT FK_OrderItems_OrderID FOREIGN KEY(OrderID) REFERENCES Orders(OrderID), CONSTRAINT FK_OrderItems_ProductID FOREIGN KEY(ProductID) REFERENCES Products(ProductID)) ENGINE=InnoDB;
INSERT Customers VALUES(1,'Asha','Coimbatore'),(2,'Bala','Chennai'),(3,'Charu','Madurai'),(4,'Deepak','Coimbatore'),(5,'Esha','Salem');
INSERT Products VALUES(1,'Laptop','Electronics',50000),(2,'Mouse','Electronics',700),(3,'Chair','Home',3500),(4,'Book','Books',500),(5,'Bottle','Home',300);
INSERT Orders VALUES(101,1,'2026-11-01'),(102,1,'2026-11-04'),(103,2,'2026-11-05'),(104,3,'2026-12-01'),(105,1,'2026-12-02'),(106,4,'2026-12-03'),(107,1,'2026-12-05');
INSERT Payments VALUES(1,101,51400,'2026-11-01'),(2,103,1500,'2026-11-05'),(3,104,49000,'2026-12-01'),(4,105,1200,'2026-12-02');
INSERT OrderItems VALUES(101,1,1,50000),(101,2,2,700),(102,3,1,3500),(103,4,3,500),(104,1,1,49000),(105,5,4,300),(106,2,1,700),(107,4,1,500);
-- 1 Top five products by revenue
SELECT p.ProductName,SUM(oi.Quantity*oi.UnitPrice) Revenue FROM OrderItems oi JOIN Products p ON p.ProductID=oi.ProductID GROUP BY p.ProductName ORDER BY Revenue DESC LIMIT 5;
-- 2 Month-wise sales
SELECT DATE_FORMAT(o.OrderDate,'%Y-%m') SalesMonth,SUM(oi.Quantity*oi.UnitPrice) Revenue FROM Orders o JOIN OrderItems oi ON oi.OrderID=o.OrderID GROUP BY DATE_FORMAT(o.OrderDate,'%Y-%m') ORDER BY SalesMonth;
-- 3 Customers with more than three orders
SELECT c.CustomerName,COUNT(*) OrderCount FROM Customers c JOIN Orders o ON o.CustomerID=c.CustomerID GROUP BY c.CustomerName HAVING COUNT(*)>3;
-- 4 Average basket value per city
WITH B AS(SELECT o.OrderID,c.City,SUM(oi.Quantity*oi.UnitPrice) Basket FROM Orders o JOIN Customers c ON c.CustomerID=o.CustomerID JOIN OrderItems oi ON oi.OrderID=o.OrderID GROUP BY o.OrderID,c.City)
SELECT City,ROUND(AVG(Basket),2) AverageBasket FROM B GROUP BY City;
-- 5 Orders without payment
SELECT o.OrderID,o.OrderDate FROM Orders o LEFT JOIN Payments pay ON pay.OrderID=o.OrderID WHERE pay.PaymentID IS NULL;
-- 6 Customers with no orders
SELECT c.* FROM Customers c LEFT JOIN Orders o ON o.CustomerID=c.CustomerID WHERE o.OrderID IS NULL;
-- 7 Product-category revenue share
WITH C AS(SELECT p.Category,SUM(oi.Quantity*oi.UnitPrice) Revenue FROM OrderItems oi JOIN Products p ON p.ProductID=oi.ProductID GROUP BY p.Category)
SELECT Category,Revenue,ROUND(100.0*Revenue/NULLIF(SUM(Revenue) OVER(),0),2) RevenuePercent FROM C;
-- 8 Day with highest sales
SELECT o.OrderDate,SUM(oi.Quantity*oi.UnitPrice) Revenue FROM Orders o JOIN OrderItems oi ON oi.OrderID=o.OrderID GROUP BY o.OrderDate ORDER BY Revenue DESC LIMIT 1;
-- Friendly output + NULL demonstration
SELECT UPPER(c.CustomerName) Customer,CONCAT(c.City,' customer') DisplayName,DATEDIFF(MAX(o.OrderDate),MIN(o.OrderDate)) OrderSpanDays,ROUND(AVG(pay.Amount),2) AveragePayment FROM Customers c LEFT JOIN Orders o ON o.CustomerID=c.CustomerID LEFT JOIN Payments pay ON pay.OrderID=o.OrderID GROUP BY c.CustomerName,c.City;
SELECT COUNT(*) JoinedRows,COUNT(pay.PaymentID) NonNullPayments,AVG(pay.Amount) AveragePayment FROM Orders o LEFT JOIN Payments pay ON pay.OrderID=o.OrderID;
