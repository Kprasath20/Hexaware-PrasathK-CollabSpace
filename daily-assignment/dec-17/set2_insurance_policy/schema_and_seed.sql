
-- Day 6 Set 2: Insurance Policy Reporting
-- MySQL 8.0+

CREATE DATABASE IF NOT EXISTS InsuranceReports_Assessment;
USE InsuranceReports_Assessment;

-- 1. Drop existing tables
DROP TABLE IF EXISTS Claims;
DROP TABLE IF EXISTS Policies;
DROP TABLE IF EXISTS Customers;
DROP TABLE IF EXISTS Products;
DROP TABLE IF EXISTS Agents;

-- 2. Create tables
CREATE TABLE Customers (
    CustomerID INT PRIMARY KEY,
    CustomerName VARCHAR(80),
    BirthDate DATE
);

CREATE TABLE Products (
    ProductID INT PRIMARY KEY,
    ProductName VARCHAR(80)
);

CREATE TABLE Agents (
    AgentID INT PRIMARY KEY,
    AgentName VARCHAR(80)
);

CREATE TABLE Policies (
    PolicyID INT PRIMARY KEY,
    PolicyNo VARCHAR(30) UNIQUE,
    CustomerID INT,
    ProductID INT,
    AgentID INT,
    StartDate DATE,
    EndDate DATE,
    Premium DECIMAL(12,2),
    Status VARCHAR(20),
    FOREIGN KEY (CustomerID) REFERENCES Customers(CustomerID),
    FOREIGN KEY (ProductID) REFERENCES Products(ProductID),
    FOREIGN KEY (AgentID) REFERENCES Agents(AgentID)
);

CREATE TABLE Claims (
    ClaimID INT PRIMARY KEY,
    PolicyID INT,
    ClaimDate DATE,
    SettlementDate DATE,
    Status VARCHAR(20),
    DamageCategory VARCHAR(50),
    ClaimAmount DECIMAL(12,2),
    FOREIGN KEY (PolicyID) REFERENCES Policies(PolicyID)
);

-- 3. Insert sample data
INSERT INTO Customers VALUES
(1,'Asha','1990-01-01'),
(2,'Bala','1980-05-05'),
(3,'Charu','2000-07-07'),
(4,'Deepak','1970-02-02'),
(5,'Esha','1995-03-03');

INSERT INTO Products VALUES
(1,'Motor'),
(2,'Health'),
(3,'Home');

INSERT INTO Agents VALUES
(1,'Arun'),
(2,'Banu'),
(3,'Chetan');

INSERT INTO Policies VALUES
(1,'POL-001',1,1,1,'2026-01-01',
 DATE_ADD(CURDATE(), INTERVAL 10 DAY),12000,'Active'),

(2,'POL-002',1,2,2,'2026-02-01',
 DATE_ADD(CURDATE(), INTERVAL 60 DAY),18000,'Active'),

(3,'POL-003',2,1,1,'2026-03-01',
 DATE_ADD(CURDATE(), INTERVAL 5 DAY),9000,'Active'),

(4,'POL-004',3,3,3,'2026-04-01',
 '2027-04-01',6000,'Expired'),

(5,'POL-005',4,2,2,'2026-05-01',
 '2027-05-01',15000,'Active');

INSERT INTO Claims VALUES
(1,1,'2026-06-01','2026-06-10','Closed','Accident',5000),
(2,2,'2026-07-01',NULL,'Open','Medical',3000),
(3,3,'2026-08-01','2026-08-05','Closed','Accident',2500);

-- REPORT 1: Policies expiring in next 30 days
SELECT *
FROM Policies
WHERE EndDate >= CURDATE()
AND EndDate < DATE_ADD(CURDATE(), INTERVAL 30 DAY);

-- REPORT 2: Premium collected per product
SELECT
    pr.ProductName,
    SUM(p.Premium) AS PremiumCollected
FROM Policies p
JOIN Products pr ON pr.ProductID = p.ProductID
GROUP BY pr.ProductID, pr.ProductName;

-- REPORT 3: Customers with more than one active policy
SELECT
    c.CustomerName,
    COUNT(*) AS ActivePolicies
FROM Customers c
JOIN Policies p ON p.CustomerID = c.CustomerID
WHERE p.Status = 'Active'
GROUP BY c.CustomerID, c.CustomerName
HAVING COUNT(*) > 1;

-- REPORT 4: Claim ratio per product
SELECT
    pr.ProductName,
    COUNT(DISTINCT cl.ClaimID) * 1.0 /
    NULLIF(COUNT(DISTINCT p.PolicyID), 0) AS ClaimRatio
FROM Products pr
LEFT JOIN Policies p ON p.ProductID = pr.ProductID
LEFT JOIN Claims cl ON cl.PolicyID = p.PolicyID
GROUP BY pr.ProductID, pr.ProductName;

-- REPORT 5: Policies without claims
SELECT p.*
FROM Policies p
WHERE NOT EXISTS (
    SELECT 1
    FROM Claims c
    WHERE c.PolicyID = p.PolicyID
);

-- REPORT 6: Average premium by age band
SELECT
    CASE
        WHEN TIMESTAMPDIFF(YEAR, c.BirthDate, CURDATE()) < 30
            THEN 'Under 30'
        WHEN TIMESTAMPDIFF(YEAR, c.BirthDate, CURDATE()) < 50
            THEN '30-49'
        ELSE '50+'
    END AS AgeBand,
    AVG(p.Premium) AS AveragePremium
FROM Policies p
JOIN Customers c ON c.CustomerID = p.CustomerID
GROUP BY AgeBand;

-- REPORT 7: Monthly new policies
SELECT
    YEAR(StartDate) AS Yr,
    MONTH(StartDate) AS Mn,
    COUNT(*) AS NewPolicies
FROM Policies
GROUP BY YEAR(StartDate), MONTH(StartDate)
ORDER BY Yr, Mn;

-- REPORT 8: Top five agents by premium
SELECT
    a.AgentName,
    SUM(p.Premium) AS TotalPremium
FROM Agents a
JOIN Policies p ON p.AgentID = a.AgentID
GROUP BY a.AgentID, a.AgentName
ORDER BY TotalPremium DESC
LIMIT 5;

-- 4. Masked policy number and policy age
SELECT
    CONCAT(LEFT(PolicyNo, 4), '****', RIGHT(PolicyNo, 3))
        AS MaskedPolicy,
    DATEDIFF(CURDATE(), StartDate) AS PolicyAgeDays
FROM Policies;

-- 5. WHERE vs HAVING demonstration

-- WHERE filters individual rows before grouping
SELECT
    Status,
    COUNT(*) AS PolicyCount
FROM Policies
WHERE Premium >= 10000
GROUP BY Status;

-- HAVING filters groups after aggregation
SELECT
    Status,
    COUNT(*) AS PolicyCount
FROM Policies
GROUP BY Status
HAVING COUNT(*) > 1;
