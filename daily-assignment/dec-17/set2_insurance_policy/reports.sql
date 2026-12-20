-- MySQL 8.0 compatible script
-- Day 6 Set 2 Insurance Policy Reporting
CREATE DATABASE IF NOT EXISTS InsuranceReports_Assessment;
USE InsuranceReports_Assessment;
DROP TABLE IF EXISTS Claims;DROP TABLE IF EXISTS Policies;DROP TABLE IF EXISTS Customers;DROP TABLE IF EXISTS Products;DROP TABLE IF EXISTS Agents;
CREATE TABLE Customers (CustomerID int PRIMARY KEY,CustomerName varchar(80),BirthDate date) ENGINE=InnoDB;
CREATE TABLE Products (ProductID int PRIMARY KEY,ProductName varchar(80)) ENGINE=InnoDB;
CREATE TABLE Agents (AgentID int PRIMARY KEY,AgentName varchar(80)) ENGINE=InnoDB;
CREATE TABLE Policies (PolicyID int PRIMARY KEY,PolicyNo varchar(30) UNIQUE,CustomerID int,ProductID int,AgentID int,StartDate date,EndDate date,Premium decimal(12,2),Status varchar(20), CONSTRAINT FK_Policies_CustomerID FOREIGN KEY(CustomerID) REFERENCES Customers(CustomerID), CONSTRAINT FK_Policies_ProductID FOREIGN KEY(ProductID) REFERENCES Products(ProductID), CONSTRAINT FK_Policies_AgentID FOREIGN KEY(AgentID) REFERENCES Agents(AgentID)) ENGINE=InnoDB;
CREATE TABLE Claims (ClaimID int PRIMARY KEY,PolicyID int,ClaimDate date,SettlementDate date,Status varchar(20),DamageCategory varchar(50),ClaimAmount decimal(12,2), CONSTRAINT FK_Claims_PolicyID FOREIGN KEY(PolicyID) REFERENCES Policies(PolicyID)) ENGINE=InnoDB;
INSERT Customers VALUES(1,'Asha','1990-01-01'),(2,'Bala','1980-05-05'),(3,'Charu','2000-07-07'),(4,'Deepak','1970-02-02'),(5,'Esha','1995-03-03');
INSERT Products VALUES(1,'Motor'),(2,'Health'),(3,'Home');
INSERT Agents VALUES(1,'Arun'),(2,'Banu'),(3,'Chetan');
INSERT Policies VALUES(1,'POL-001',1,1,1,'2026-01-01',DATE_ADD(CURDATE(), INTERVAL 10 DAY),12000,'Active'),(2,'POL-002',1,2,2,'2026-02-01',DATE_ADD(CURDATE(), INTERVAL 60 DAY),18000,'Active'),(3,'POL-003',2,1,1,'2026-03-01',DATE_ADD(CURDATE(), INTERVAL 5 DAY),9000,'Active'),(4,'POL-004',3,3,3,'2026-04-01','2027-04-01',6000,'Expired'),(5,'POL-005',4,2,2,'2026-05-01','2027-05-01',15000,'Active');
INSERT Claims VALUES(1,1,'2026-06-01','2026-06-10','Closed','Accident',5000),(2,2,'2026-07-01',NULL,'Open','Medical',3000),(3,3,'2026-08-01','2026-08-05','Closed','Accident',2500);
-- 1 Policies expiring in next 30 days
SELECT * FROM Policies WHERE EndDate>=CURDATE() AND EndDate<DATE_ADD(CURDATE(), INTERVAL 30 DAY);
-- 2 Premium collected per product
SELECT pr.ProductName,SUM(p.Premium) PremiumCollected FROM Policies p JOIN Products pr ON pr.ProductID=p.ProductID GROUP BY pr.ProductName;
-- 3 Customers with >1 active policy
SELECT c.CustomerName,COUNT(*) ActivePolicies FROM Customers c JOIN Policies p ON p.CustomerID=c.CustomerID WHERE p.Status='Active' GROUP BY c.CustomerName HAVING COUNT(*)>1;
-- 4 Claim ratio per product
SELECT pr.ProductName,COUNT(cl.ClaimID)*1.0/NULLIF(COUNT(DISTINCT p.PolicyID),0) ClaimRatio FROM Products pr LEFT JOIN Policies p ON p.ProductID=pr.ProductID LEFT JOIN Claims cl ON cl.PolicyID=p.PolicyID GROUP BY pr.ProductName;
-- 5 Policies without claims
SELECT p.* FROM Policies p WHERE NOT EXISTS(SELECT 1 FROM Claims c WHERE c.PolicyID=p.PolicyID);
-- 6 Average premium by age band
SELECT CASE WHEN TIMESTAMPDIFF(YEAR,c.BirthDate,CURDATE())<30 THEN 'Under 30' WHEN TIMESTAMPDIFF(YEAR,c.BirthDate,CURDATE())<50 THEN '30-49' ELSE '50+' END AgeBand,AVG(p.Premium) AveragePremium FROM Policies p JOIN Customers c ON c.CustomerID=p.CustomerID GROUP BY CASE WHEN TIMESTAMPDIFF(YEAR,c.BirthDate,CURDATE())<30 THEN 'Under 30' WHEN TIMESTAMPDIFF(YEAR,c.BirthDate,CURDATE())<50 THEN '30-49' ELSE '50+' END;
-- 7 Monthly new policies
SELECT YEAR(StartDate) Yr,MONTH(StartDate) Mn,COUNT(*) NewPolicies FROM Policies GROUP BY YEAR(StartDate),MONTH(StartDate) ORDER BY Yr,Mn;
-- 8 Top five agents by premium
SELECT a.AgentName,SUM(p.Premium) TotalPremium FROM Agents a JOIN Policies p ON p.AgentID=a.AgentID GROUP BY a.AgentName ORDER BY TotalPremium DESC LIMIT 5;
-- Masked policy number and policy age
SELECT CONCAT(LEFT(PolicyNo,4),'****',RIGHT(PolicyNo,3)) MaskedPolicy,DATEDIFF(CURDATE(),StartDate) PolicyAgeDays FROM Policies;
-- WHERE filters rows before grouping; HAVING filters grouped results after aggregation.
