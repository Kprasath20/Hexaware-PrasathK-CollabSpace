-- MySQL 8.0 compatible script
-- Run after schema.sql
USE BankAccounts_Assessment;
INSERT INTO Customers(CustomerName,Address) VALUES ('Asha','Coimbatore'),('Bala','Chennai'),('Charu','Madurai'),('Deepak','Salem'),('Esha','Erode'),('Farhan','Trichy'),('Gita','Tiruppur'),('Hari','Kochi'),('Isha','Bengaluru'),('Jai','Hyderabad');
INSERT INTO Branches(BranchName) VALUES('Central'),('North'),('South'),('West'),('East'),('Airport'),('City'),('Market'),('Lake'),('Hill');
INSERT INTO RelationshipManagers(ManagerName,BranchID) SELECT CONCAT('Manager ',BranchID),BranchID FROM Branches;
INSERT INTO Accounts(AccountNumber,CustomerID,BranchID,ManagerID,AccountType,Balance,OpenedAt) SELECT CONCAT('AC',LPAD(CustomerID,6,'0')),CustomerID,CustomerID,CustomerID,IF(MOD(CustomerID,2)=0,'Savings','Current'),CustomerID*1250.00,DATE_SUB(CURDATE(),INTERVAL CustomerID*10 DAY) FROM Customers;
-- Demonstrate DROP / TRUNCATE / DELETE on a disposable InnoDB table.
DROP TABLE IF EXISTS IdentityTest;
CREATE TABLE IdentityTest (ID INT AUTO_INCREMENT PRIMARY KEY,ValueText VARCHAR(20)) ENGINE=InnoDB;
INSERT INTO IdentityTest(ValueText) VALUES('A'),('B');
START TRANSACTION; DELETE FROM IdentityTest WHERE ValueText='A'; ROLLBACK;
SELECT 'DELETE rolled back' AS TestResult, ID, ValueText FROM IdentityTest;
-- TRUNCATE is DDL in MySQL and causes an implicit COMMIT; do not expect rollback.
TRUNCATE TABLE IdentityTest;
INSERT INTO IdentityTest(ValueText) VALUES('C');
SELECT 'After TRUNCATE (AUTO_INCREMENT reset)' AS TestResult,ID,ValueText FROM IdentityTest;
-- DROP removes the table definition and rows; it also implicitly commits.
DROP TABLE IdentityTest;
-- Required UPDATE and DELETE examples on account records.
UPDATE Accounts SET Balance=Balance+250.00 WHERE AccountID=1;
SELECT * FROM Accounts WHERE AccountID=1;
DELETE FROM Accounts WHERE AccountID=10;
SELECT * FROM Accounts WHERE AccountID=10;
-- Required filtering with AND, OR, IN and BETWEEN.
SELECT * FROM Accounts WHERE OpenedAt BETWEEN DATE_SUB(CURDATE(),INTERVAL 3 MONTH) AND CURDATE() AND Balance>5000 AND AccountType IN('Savings','Current') AND (BranchID<=5 OR ManagerID IS NOT NULL);
