-- MySQL 8.0 compatible script
-- Day 7 Set 2 Bank Loan Portfolio
CREATE DATABASE IF NOT EXISTS BankLoans_Assessment;
USE BankLoans_Assessment;
DROP TABLE IF EXISTS Repayments;DROP TABLE IF EXISTS Guarantors;DROP TABLE IF EXISTS Loans;DROP TABLE IF EXISTS Customers;DROP TABLE IF EXISTS Branches;
CREATE TABLE Branches (BranchID int PRIMARY KEY,BranchName varchar(80)) ENGINE=InnoDB;
CREATE TABLE Customers (CustomerID int PRIMARY KEY,CustomerName varchar(80)) ENGINE=InnoDB;
CREATE TABLE Loans (LoanID int PRIMARY KEY,CustomerID int,BranchID int,Principal decimal(12,2),DueInstallments int,OverdueInstallments int, CONSTRAINT FK_Loans_CustomerID FOREIGN KEY(CustomerID) REFERENCES Customers(CustomerID), CONSTRAINT FK_Loans_BranchID FOREIGN KEY(BranchID) REFERENCES Branches(BranchID)) ENGINE=InnoDB;
CREATE TABLE Guarantors (GuarantorID int PRIMARY KEY,CustomerID int,BorrowerCustomerID int, CONSTRAINT FK_Guarantors_CustomerID FOREIGN KEY(CustomerID) REFERENCES Customers(CustomerID), CONSTRAINT FK_Guarantors_BorrowerCustomerID FOREIGN KEY(BorrowerCustomerID) REFERENCES Customers(CustomerID)) ENGINE=InnoDB;
CREATE TABLE Repayments (RepaymentID int PRIMARY KEY,LoanID int,RepaymentDate date,Amount decimal(12,2), CONSTRAINT FK_Repayments_LoanID FOREIGN KEY(LoanID) REFERENCES Loans(LoanID)) ENGINE=InnoDB;
INSERT Branches VALUES(1,'Central'),(2,'North'),(3,'South'),(4,'West'),(5,'Airport');
INSERT Customers VALUES(1,'Asha'),(2,'Bala'),(3,'Charu'),(4,'Deepak'),(5,'Esha');
INSERT Loans VALUES(1,1,1,500000,12,4),(2,1,2,200000,12,0),(3,2,1,300000,10,1),(4,3,3,700000,20,5),(5,4,4,100000,6,0);
INSERT Guarantors VALUES(1,2,1),(2,3,2),(3,1,4);
INSERT Repayments VALUES(1,1,'2026-11-01',10000),(2,2,'2026-10-01',5000),(3,3,'2026-06-01',8000);
-- 1 loans overdue by >3 instalments
SELECT l.*,c.CustomerName FROM Loans l JOIN Customers c ON c.CustomerID=l.CustomerID WHERE OverdueInstallments>3;
-- 2 customers with loans in >1 branch
SELECT c.CustomerName,COUNT(DISTINCT l.BranchID) BranchCount FROM Customers c JOIN Loans l ON l.CustomerID=c.CustomerID GROUP BY c.CustomerName HAVING COUNT(DISTINCT l.BranchID)>1;
-- 3 guarantors who are also borrowers (self join)
SELECT g.GuarantorID,c1.CustomerName Guarantor,c2.CustomerName Borrower FROM Guarantors g JOIN Customers c1 ON c1.CustomerID=g.CustomerID JOIN Customers c2 ON c2.CustomerID=g.BorrowerCustomerID JOIN Loans l ON l.CustomerID=g.CustomerID;
-- 4 branches with no loans
SELECT b.* FROM Branches b LEFT JOIN Loans l ON l.BranchID=b.BranchID WHERE l.LoanID IS NULL;
-- 5 customers whose total exposure exceeds their branch average exposure
SELECT c.CustomerName,SUM(l.Principal) Exposure FROM Customers c JOIN Loans l ON l.CustomerID=c.CustomerID GROUP BY c.CustomerID,c.CustomerName,l.BranchID HAVING SUM(l.Principal)>(SELECT AVG(x.Principal) FROM Loans x WHERE x.BranchID=l.BranchID);
-- 6 loans with no repayment in last 60 days
SELECT l.* FROM Loans l WHERE NOT EXISTS(SELECT 1 FROM Repayments r WHERE r.LoanID=l.LoanID AND r.RepaymentDate>=DATE_ADD(CURDATE(), INTERVAL -60 DAY));
-- 7 branches whose highest loan exceeds bank-wide average of branch maxima
SELECT b.BranchName FROM Branches b WHERE (SELECT MAX(l.Principal) FROM Loans l WHERE l.BranchID=b.BranchID)>(SELECT AVG(x.MaxLoan) FROM (SELECT MAX(Principal) MaxLoan FROM Loans GROUP BY BranchID)x);
-- 8 correlated subquery: exposure compared to branch average
SELECT l.* FROM Loans l WHERE l.Principal>(SELECT AVG(l2.Principal) FROM Loans l2 WHERE l2.BranchID=l.BranchID);
-- 9 branch/customer/loan report
SELECT b.BranchName,c.CustomerName,l.Principal FROM Loans l JOIN Branches b ON b.BranchID=l.BranchID JOIN Customers c ON c.CustomerID=l.CustomerID;
-- 10 repayment totals
SELECT l.LoanID,COALESCE(SUM(r.Amount),0) Repaid FROM Loans l LEFT JOIN Repayments r ON r.LoanID=l.LoanID GROUP BY l.LoanID;
