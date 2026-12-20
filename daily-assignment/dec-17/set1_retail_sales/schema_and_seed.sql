
-- Day 6 Set 1: Retail Sales Reporting
-- MySQL 8.0+

CREATE DATABASE IF NOT EXISTS RetailSales_Assessment;
USE RetailSales_Assessment;

-- Drop existing tables in foreign-key order
DROP TABLE IF EXISTS OrderItems;
DROP TABLE IF EXISTS Orders;
DROP TABLE IF EXISTS Products;
DROP TABLE IF EXISTS Customers;

-- 1. Create tables
CREATE TABLE Customers (
    CustomerID INT PRIMARY KEY,
    CustomerName VARCHAR(80),
    City VARCHAR(50)
);

CREATE TABLE Products (
    ProductID INT PRIMARY KEY,
    ProductName VARCHAR(80),
    Category VARCHAR(50),
    UnitPrice DECIMAL(10,2)
);

CREATE TABLE Orders (
    OrderID INT PRIMARY KEY,
    CustomerID INT,
    OrderDate DATE,
    PaymentID INT NULL,
    CONSTRAINT FK_Orders_Customers
        FOREIGN KEY (CustomerID) REFERENCES Customers(CustomerID)
);

CREATE TABLE OrderItems (
    OrderID INT,
    ProductID INT,
    Quantity INT,
    UnitPrice DECIMAL(10,2),
    PRIMARY KEY (OrderID, ProductID),
    FOREIGN KEY (OrderID) REFERENCES Orders(OrderID),
    FOREIGN KEY (ProductID) REFERENCES Products(ProductID)
);

-- 2. Insert sample data
INSERT INTO Customers VALUES
(1,'Asha','Coimbatore'),
(2,'Bala','Chennai'),
(3,'Charu','Madurai'),
(4,'Deepak','Coimbatore'),
(5,'Esha','Salem');

INSERT INTO Products VALUES
(1,'Laptop','Electronics',50000),
(2,'Mouse','Electronics',700),
(3,'Chair','Home',3500),
(4,'Book','Books',500),
(5,'Bottle','Home',300);

INSERT INTO Orders VALUES
(101,1,'2026-11-01',1),
(102,1,'2026-11-04',NULL),
(103,2,'2026-11-05',2),
(104,3,'2026-12-01',3),
(105,1,'2026-12-02',4),
(106,4,'2026-12-03',NULL);

INSERT INTO OrderItems VALUES
(101,1,1,50000),
(101,2,2,700),
(102,3,1,3500),
(103,4,3,500),
(104,1,1,49000),
(105,5,4,300),
(106,2,1,700);

-- 3. Eight reports

-- Report 1: Top five products by revenue
SELECT
    p.ProductName,
    SUM(oi.Quantity * oi.UnitPrice) AS Revenue
FROM OrderItems oi
JOIN Products p ON p.ProductID = oi.ProductID
GROUP BY p.ProductID, p.ProductName
ORDER BY Revenue DESC
LIMIT 5;

-- Report 2: Month-wise sales
SELECT
    DATE_FORMAT(o.OrderDate, '%Y-%m') AS SalesMonth,
    SUM(oi.Quantity * oi.UnitPrice) AS Revenue
FROM Orders o
JOIN OrderItems oi ON oi.OrderID = o.OrderID
GROUP BY DATE_FORMAT(o.OrderDate, '%Y-%m')
ORDER BY SalesMonth;

-- Report 3: Customers with more than three orders
SELECT
    c.CustomerName,
    COUNT(*) AS OrderCount
FROM Customers c
JOIN Orders o ON o.CustomerID = c.CustomerID
GROUP BY c.CustomerID, c.CustomerName
HAVING COUNT(*) > 3;

-- Report 4: Average basket value per city
WITH B AS (
    SELECT
        o.OrderID,
        c.City,
        SUM(oi.Quantity * oi.UnitPrice) AS Basket
    FROM Orders o
    JOIN Customers c ON c.CustomerID = o.CustomerID
    JOIN OrderItems oi ON oi.OrderID = o.OrderID
    GROUP BY o.OrderID, c.City
)
SELECT
    City,
    ROUND(AVG(Basket), 2) AS AverageBasket
FROM B
GROUP BY City;

-- Report 5: Orders without payment
SELECT
    OrderID,
    OrderDate
FROM Orders
WHERE PaymentID IS NULL;

-- Report 6: Customers with no orders
SELECT c.*
FROM Customers c
LEFT JOIN Orders o ON o.CustomerID = c.CustomerID
WHERE o.OrderID IS NULL;

-- Report 7: Product-category revenue share
WITH C AS (
    SELECT
        p.Category,
        SUM(oi.Quantity * oi.UnitPrice) AS Revenue
    FROM OrderItems oi
    JOIN Products p ON p.ProductID = oi.ProductID
    GROUP BY p.Category
)
SELECT
    Category,
    Revenue,
    ROUND(
        100.0 * Revenue / NULLIF(SUM(Revenue) OVER (), 0),
        2
    ) AS RevenuePercent
FROM C;

-- Report 8: Day with highest sales
SELECT
    o.OrderDate,
    SUM(oi.Quantity * oi.UnitPrice) AS Revenue
FROM Orders o
JOIN OrderItems oi ON oi.OrderID = o.OrderID
GROUP BY o.OrderDate
ORDER BY Revenue DESC
LIMIT 1;

-- 4. String and date functions + NULL demonstration

SELECT
    UPPER(c.CustomerName) AS Customer,
    CONCAT(c.City, ' customer') AS DisplayName,
    DATEDIFF(MAX(o.OrderDate), MIN(o.OrderDate)) AS OrderSpanDays,
    ROUND(AVG(CAST(o.PaymentID AS DECIMAL(10,2))), 2)
        AS AvgPaymentMarker
FROM Customers c
LEFT JOIN Orders o ON o.CustomerID = c.CustomerID
GROUP BY c.CustomerID, c.CustomerName, c.City;

-- COUNT(*) counts all rows.
-- COUNT(PaymentID) ignores NULL values.
-- AVG(PaymentID) also ignores NULL values.

SELECT
    COUNT(*) AS AllRows,
    COUNT(PaymentID) AS NonNullPayments,
    AVG(CAST(PaymentID AS DECIMAL(10,2))) AS AveragePaymentId
FROM Orders;
