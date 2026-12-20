-- MySQL 8.0 compatible script
-- Day 6 Set 3 Telecom Usage and Billing
CREATE DATABASE IF NOT EXISTS TelecomBilling_Assessment;
USE TelecomBilling_Assessment;
DROP TABLE IF EXISTS CallRecords;DROP TABLE IF EXISTS Invoices;DROP TABLE IF EXISTS Subscribers;DROP TABLE IF EXISTS Plans;
CREATE TABLE Plans (PlanID int PRIMARY KEY,PlanName varchar(80),DataLimitGB decimal(8,2),MonthlyFee decimal(10,2)) ENGINE=InnoDB;
CREATE TABLE Subscribers (SubscriberID int PRIMARY KEY,SubscriberName varchar(80),Circle varchar(50),PlanID int, CONSTRAINT FK_Subscribers_PlanID FOREIGN KEY(PlanID) REFERENCES Plans(PlanID)) ENGINE=InnoDB;
CREATE TABLE CallRecords (CallID int PRIMARY KEY,SubscriberID int,CallMinutes int,DataGB decimal(8,2),StartedAt DATETIME, CONSTRAINT FK_CallRecords_SubscriberID FOREIGN KEY(SubscriberID) REFERENCES Subscribers(SubscriberID)) ENGINE=InnoDB;
CREATE TABLE Invoices (InvoiceID int PRIMARY KEY,SubscriberID int,InvoiceDate date,DueDate date,Amount decimal(10,2),PaidAt date NULL, CONSTRAINT FK_Invoices_SubscriberID FOREIGN KEY(SubscriberID) REFERENCES Subscribers(SubscriberID)) ENGINE=InnoDB;
INSERT Plans VALUES(1,'Basic',5,299),(2,'Plus',20,599),(3,'Unlimited',100,999);
INSERT Subscribers VALUES(1,'Asha','South',1),(2,'Bala','West',2),(3,'Charu','South',3),(4,'Deepak','North',1),(5,'Esha','East',2);
INSERT CallRecords VALUES(1,1,20,2,'2026-12-01T08:00:00'),(2,1,30,4,'2026-12-01T10:00:00'),(3,2,50,25,'2026-12-02T10:00:00'),(4,3,10,12,'2026-12-02T11:00:00');
INSERT Invoices VALUES(1,1,'2026-10-01','2026-10-15',299,NULL),(2,2,'2026-11-01','2026-11-15',599,'2026-11-10'),(3,3,'2026-12-01','2026-12-15',999,NULL);
-- 1 Total call minutes per plan
SELECT p.PlanName,SUM(c.CallMinutes) TotalMinutes FROM Plans p JOIN Subscribers s ON s.PlanID=p.PlanID JOIN CallRecords c ON c.SubscriberID=s.SubscriberID GROUP BY p.PlanName;
-- 2 Subscribers exceeding data limit
SELECT s.SubscriberName,SUM(c.DataGB) UsedGB,p.DataLimitGB FROM Subscribers s JOIN Plans p ON p.PlanID=s.PlanID JOIN CallRecords c ON c.SubscriberID=s.SubscriberID GROUP BY s.SubscriberName,p.DataLimitGB HAVING SUM(c.DataGB)>p.DataLimitGB;
-- 3 Month-wise revenue
SELECT YEAR(InvoiceDate) Yr,MONTH(InvoiceDate) Mn,SUM(Amount) Revenue FROM Invoices GROUP BY YEAR(InvoiceDate),MONTH(InvoiceDate) ORDER BY Yr,Mn;
-- 4 Invoices overdue >15 days
SELECT InvoiceID,CONCAT('INV-',LPAD(InvoiceID,6,'0')) InvoiceNumber,DueDate,DATEDIFF(CURDATE(),DueDate) DaysOverdue FROM Invoices WHERE PaidAt IS NULL AND DueDate<DATE_ADD(CURDATE(), INTERVAL -15 DAY);
-- 5 Subscribers with no usage
SELECT s.* FROM Subscribers s LEFT JOIN CallRecords c ON c.SubscriberID=s.SubscriberID WHERE c.CallID IS NULL;
-- 6 ARPU by circle
SELECT s.Circle,SUM(i.Amount)*1.0/NULLIF(COUNT(DISTINCT s.SubscriberID),0) ARPU FROM Subscribers s LEFT JOIN Invoices i ON i.SubscriberID=s.SubscriberID GROUP BY s.Circle;
-- 7 Plan popularity
SELECT p.PlanName,COUNT(s.SubscriberID) Subscribers FROM Plans p LEFT JOIN Subscribers s ON s.PlanID=p.PlanID GROUP BY p.PlanName;
-- 8 Top ten data consumers
SELECT s.SubscriberName,SUM(c.DataGB) DataUsedGB FROM Subscribers s JOIN CallRecords c ON c.SubscriberID=s.SubscriberID GROUP BY s.SubscriberName ORDER BY DataUsedGB DESC LIMIT 10;
-- NULL effects: SUM/AVG ignore NULL; LEFT JOIN retains subscribers without usage.
SELECT COUNT(*) RowsAfterLeftJoin,COUNT(c.DataGB) NonNullUsage, SUM(c.DataGB) TotalData,AVG(c.DataGB) AverageData FROM Subscribers s LEFT JOIN CallRecords c ON c.SubscriberID=s.SubscriberID;
