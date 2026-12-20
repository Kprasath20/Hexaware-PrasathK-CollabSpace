-- MySQL 8.0 compatible script
-- Day 7 Set 3 Retail Returns and Refunds
CREATE DATABASE IF NOT EXISTS RetailReturns_Assessment;
USE RetailReturns_Assessment;
DROP TABLE IF EXISTS Refunds;DROP TABLE IF EXISTS Returns;DROP TABLE IF EXISTS Employees;DROP TABLE IF EXISTS Stores;DROP TABLE IF EXISTS Products;DROP TABLE IF EXISTS Customers;
CREATE TABLE Customers (CustomerID int PRIMARY KEY,CustomerName varchar(80)) ENGINE=InnoDB;
CREATE TABLE Products (ProductID int PRIMARY KEY,ProductName varchar(80)) ENGINE=InnoDB;
CREATE TABLE Stores (StoreID int PRIMARY KEY,StoreName varchar(80),Region varchar(40)) ENGINE=InnoDB;
CREATE TABLE Employees (EmployeeID int PRIMARY KEY,EmployeeName varchar(80),ManagerID int NULL, CONSTRAINT FK_Employees_ManagerID FOREIGN KEY(ManagerID) REFERENCES Employees(EmployeeID)) ENGINE=InnoDB;
CREATE TABLE Returns (ReturnID int PRIMARY KEY,CustomerID int,ProductID int,StoreID int,ReturnDate date,Reason varchar(100), CONSTRAINT FK_Returns_CustomerID FOREIGN KEY(CustomerID) REFERENCES Customers(CustomerID), CONSTRAINT FK_Returns_ProductID FOREIGN KEY(ProductID) REFERENCES Products(ProductID), CONSTRAINT FK_Returns_StoreID FOREIGN KEY(StoreID) REFERENCES Stores(StoreID)) ENGINE=InnoDB;
CREATE TABLE Refunds (RefundID int PRIMARY KEY,ReturnID int,Amount decimal(10,2),RefundDate date, CONSTRAINT FK_Refunds_ReturnID FOREIGN KEY(ReturnID) REFERENCES Returns(ReturnID)) ENGINE=InnoDB;
INSERT Customers VALUES(1,'Asha'),(2,'Bala'),(3,'Charu'),(4,'Deepak'),(5,'Esha');
INSERT Products VALUES(1,'Laptop'),(2,'Mouse'),(3,'Chair');
INSERT Stores VALUES(1,'Central','South'),(2,'North Mall','North'),(3,'City','South'),(4,'West End','West');
INSERT Employees VALUES(1,'Manager',NULL),(2,'Staff A',1),(3,'Staff B',1),(4,'Staff C',2);
INSERT Returns VALUES(1,1,1,1,'2026-11-01','Damaged'),(2,2,2,2,'2026-11-02','Wrong item'),(3,1,3,1,'2026-11-03','Changed mind'),(4,3,2,3,'2026-11-04','Damaged'),(5,4,2,4,'2026-11-05','Defective'),(6,NULL,3,4,'2026-11-06','Anonymous return');
INSERT Refunds VALUES(1,1,500,'2026-11-05'),(2,3,300,'2026-11-06');
-- 1 product return rate >10% (assume 20 sales per product for demonstration denominator)
SELECT p.ProductName,COUNT(r.ReturnID)*100.0/20 ReturnRatePercent FROM Products p LEFT JOIN Returns r ON r.ProductID=p.ProductID GROUP BY p.ProductName HAVING COUNT(r.ReturnID)*100.0/20>10;
-- 2 customers with returns but no refund
SELECT DISTINCT c.CustomerName FROM Customers c JOIN Returns r ON r.CustomerID=c.CustomerID LEFT JOIN Refunds f ON f.ReturnID=r.ReturnID WHERE f.RefundID IS NULL;
-- 3 stores with highest refund value
SELECT s.StoreName,SUM(f.Amount) RefundValue FROM Stores s JOIN Returns r ON r.StoreID=s.StoreID JOIN Refunds f ON f.ReturnID=r.ReturnID GROUP BY s.StoreName ORDER BY RefundValue DESC;
-- 4 employees and managers
SELECT e.EmployeeName,m.EmployeeName ManagerName FROM Employees e LEFT JOIN Employees m ON m.EmployeeID=e.ManagerID;
-- 5 NOT IN NULL pitfall demonstration: a NULL in the subquery can make comparisons UNKNOWN
SELECT * FROM Customers WHERE CustomerID NOT IN(SELECT CustomerID FROM Returns);
-- Correct anti-join
SELECT c.* FROM Customers c WHERE NOT EXISTS(SELECT 1 FROM Returns r WHERE r.CustomerID=c.CustomerID);
-- 6 ANY: store refund greater than at least one other store in its region
SELECT s.StoreName FROM Stores s WHERE COALESCE((SELECT SUM(f.Amount) FROM Returns r JOIN Refunds f ON f.ReturnID=r.ReturnID WHERE r.StoreID=s.StoreID),0)>ANY(SELECT COALESCE((SELECT SUM(f2.Amount) FROM Returns r2 JOIN Refunds f2 ON f2.ReturnID=r2.ReturnID WHERE r2.StoreID=s2.StoreID),0) FROM Stores s2 WHERE s2.Region=s.Region AND s2.StoreID<>s.StoreID);
-- 7 ALL: store refund greater than every other store in region
SELECT s.StoreName FROM Stores s WHERE COALESCE((SELECT SUM(f.Amount) FROM Returns r JOIN Refunds f ON f.ReturnID=r.ReturnID WHERE r.StoreID=s.StoreID),0)>ALL(SELECT COALESCE((SELECT SUM(f2.Amount) FROM Returns r2 JOIN Refunds f2 ON f2.ReturnID=r2.ReturnID WHERE r2.StoreID=s2.StoreID),0) FROM Stores s2 WHERE s2.Region=s.Region AND s2.StoreID<>s.StoreID);
-- 8 nested: customers whose return count is above average customer return count
SELECT c.CustomerName FROM Customers c WHERE (SELECT COUNT(*) FROM Returns r WHERE r.CustomerID=c.CustomerID)>(SELECT AVG(ReturnCount) FROM (SELECT COUNT(*) ReturnCount FROM Returns GROUP BY CustomerID)x);
-- 9 nested: products returned from stores in the South region
SELECT * FROM Products WHERE ProductID IN(SELECT ProductID FROM Returns WHERE StoreID IN(SELECT StoreID FROM Stores WHERE Region='South'));
-- 10 combined return-feedback report
SELECT r.ReturnID,c.CustomerName,p.ProductName,s.StoreName,f.Amount FROM Returns r JOIN Customers c ON c.CustomerID=r.CustomerID JOIN Products p ON p.ProductID=r.ProductID JOIN Stores s ON s.StoreID=r.StoreID LEFT JOIN Refunds f ON f.ReturnID=r.ReturnID;
