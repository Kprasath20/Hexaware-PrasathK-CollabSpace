
-- Day 6 Set 3 Telecom Usage and Billing
-- MySQL 8.0+

CREATE DATABASE IF NOT EXISTS TelecomReports_Assessment;
USE TelecomReports_Assessment;

-- Drop existing tables (child tables first)
DROP TABLE IF EXISTS CallRecords;
DROP TABLE IF EXISTS Invoices;
DROP TABLE IF EXISTS Subscribers;
DROP TABLE IF EXISTS Plans;

-- 1. Create tables

CREATE TABLE Plans (
    PlanID INT PRIMARY KEY,
    PlanName VARCHAR(80),
    DataLimitGB DECIMAL(8,2),
    MonthlyFee DECIMAL(10,2)
);

CREATE TABLE Subscribers (
    SubscriberID INT PRIMARY KEY,
    SubscriberName VARCHAR(80),
    Circle VARCHAR(50),
    PlanID INT,
    FOREIGN KEY (PlanID) REFERENCES Plans(PlanID)
);

CREATE TABLE CallRecords (
    CallID INT PRIMARY KEY,
    SubscriberID INT,
    CallMinutes INT,
    DataGB DECIMAL(8,2),
    StartedAt DATETIME,
    FOREIGN KEY (SubscriberID) REFERENCES Subscribers(SubscriberID)
);

CREATE TABLE Invoices (
    InvoiceID INT PRIMARY KEY,
    SubscriberID INT,
    InvoiceDate DATE,
    DueDate DATE,
    Amount DECIMAL(10,2),
    PaidAt DATE NULL,
    FOREIGN KEY (SubscriberID) REFERENCES Subscribers(SubscriberID)
);

-- 2. Insert sample data

INSERT INTO Plans VALUES
(1,'Basic',5,299),
(2,'Plus',20,599),
(3,'Unlimited',100,999);

INSERT INTO Subscribers VALUES
(1,'Asha','South',1),
(2,'Bala','West',2),
(3,'Charu','South',3),
(4,'Deepak','North',1),
(5,'Esha','East',2);

INSERT INTO CallRecords VALUES
(1,1,20,2,'2026-12-01 08:00:00'),
(2,1,30,4,'2026-12-01 10:00:00'),
(3,2,50,25,'2026-12-02 10:00:00'),
(4,3,10,12,'2026-12-02 11:00:00');

INSERT INTO Invoices VALUES
(1,1,'2026-10-01','2026-10-15',299,NULL),
(2,2,'2026-11-01','2026-11-15',599,'2026-11-10'),
(3,3,'2026-12-01','2026-12-15',999,NULL);

-- 1. Total call minutes per plan

SELECT
    p.PlanName,
    SUM(c.CallMinutes) AS TotalMinutes
FROM Plans p
JOIN Subscribers s ON s.PlanID = p.PlanID
JOIN CallRecords c ON c.SubscriberID = s.SubscriberID
GROUP BY p.PlanName;

-- 2. Subscribers exceeding data limit

SELECT
    s.SubscriberName,
    SUM(c.DataGB) AS UsedGB,
    p.DataLimitGB
FROM Subscribers s
JOIN Plans p ON p.PlanID = s.PlanID
JOIN CallRecords c ON c.SubscriberID = s.SubscriberID
GROUP BY s.SubscriberName, p.DataLimitGB
HAVING SUM(c.DataGB) > p.DataLimitGB;

-- 3. Month-wise revenue

SELECT
    YEAR(InvoiceDate) AS Yr,
    MONTH(InvoiceDate) AS Mn,
    SUM(Amount) AS Revenue
FROM Invoices
GROUP BY YEAR(InvoiceDate), MONTH(InvoiceDate)
ORDER BY Yr, Mn;

-- 4. Invoices overdue by more than 15 days

SELECT
    InvoiceID,
    CONCAT('INV-', LPAD(InvoiceID, 6, '0')) AS InvoiceNumber,
    DueDate,
    DATEDIFF(CURDATE(), DueDate) AS DaysOverdue
FROM Invoices
WHERE PaidAt IS NULL
AND DueDate < DATE_SUB(CURDATE(), INTERVAL 15 DAY);

-- 5. Subscribers with no usage

SELECT s.*
FROM Subscribers s
LEFT JOIN CallRecords c
    ON c.SubscriberID = s.SubscriberID
WHERE c.CallID IS NULL;

-- 6. ARPU by circle

SELECT
    s.Circle,
    SUM(i.Amount) / NULLIF(COUNT(DISTINCT s.SubscriberID), 0) AS ARPU
FROM Subscribers s
LEFT JOIN Invoices i
    ON i.SubscriberID = s.SubscriberID
GROUP BY s.Circle;

-- 7. Plan popularity

SELECT
    p.PlanName,
    COUNT(s.SubscriberID) AS Subscribers
FROM Plans p
LEFT JOIN Subscribers s
    ON s.PlanID = p.PlanID
GROUP BY p.PlanName;

-- 8. Top ten data consumers

SELECT
    s.SubscriberName,
    SUM(c.DataGB) AS DataUsedGB
FROM Subscribers s
JOIN CallRecords c
    ON c.SubscriberID = s.SubscriberID
GROUP BY s.SubscriberName
ORDER BY DataUsedGB DESC
LIMIT 10;

-- 9. NULL effects
-- SUM and AVG ignore NULL values.
-- LEFT JOIN retains subscribers without usage.

SELECT
    COUNT(*) AS RowsAfterLeftJoin,
    COUNT(c.DataGB) AS NonNullUsage,
    SUM(c.DataGB) AS TotalData,
    AVG(c.DataGB) AS AverageData
FROM Subscribers s
LEFT JOIN CallRecords c
    ON c.SubscriberID = s.SubscriberID;
