-- Day 8 Set 1: Bank Funds Transfer (MySQL 8.0 / InnoDB)
CREATE DATABASE IF NOT EXISTS BankTransfer_Assessment;
USE BankTransfer_Assessment;
DROP TABLE IF EXISTS TransferFees; DROP TABLE IF EXISTS Transactions; DROP TABLE IF EXISTS Accounts;
CREATE TABLE Accounts (AccountID INT PRIMARY KEY,Balance DECIMAL(12,2) NOT NULL CHECK(Balance>=0),Status VARCHAR(20) NOT NULL) ENGINE=InnoDB;
CREATE TABLE Transactions (TransactionID INT AUTO_INCREMENT PRIMARY KEY,FromAccount INT NOT NULL,ToAccount INT NOT NULL,Amount DECIMAL(12,2) NOT NULL,PostedAt DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,FOREIGN KEY(FromAccount) REFERENCES Accounts(AccountID),FOREIGN KEY(ToAccount) REFERENCES Accounts(AccountID)) ENGINE=InnoDB;
INSERT INTO Accounts VALUES(1,10000,'Active'),(2,5000,'Active'),(3,200,'Blocked');
CREATE TABLE TransferFees (FeeID INT AUTO_INCREMENT PRIMARY KEY,FromAccount INT NOT NULL,FeeAmount DECIMAL(8,2) NOT NULL,PostedAt DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,FOREIGN KEY(FromAccount) REFERENCES Accounts(AccountID)) ENGINE=InnoDB;

DROP PROCEDURE IF EXISTS TransferFunds;
DELIMITER $$
CREATE PROCEDURE TransferFunds(IN p_from INT,IN p_to INT,IN p_amount DECIMAL(12,2),IN p_fail_after_debit BOOLEAN,IN p_fail_fee BOOLEAN,OUT p_result VARCHAR(255))
BEGIN
 DECLARE v_balance DECIMAL(12,2);
 DECLARE v_message TEXT DEFAULT '';
 DECLARE EXIT HANDLER FOR SQLEXCEPTION
 BEGIN
  GET DIAGNOSTICS CONDITION 1 v_message = MESSAGE_TEXT;
  ROLLBACK;
  SET p_result = CONCAT('ROLLED BACK: ',v_message);
 END;
 SET p_result='';
 START TRANSACTION;
 IF p_amount<=0 THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT='Transfer amount must be positive'; END IF;
 SELECT Balance INTO v_balance FROM Accounts WHERE AccountID=p_from AND Status='Active' FOR UPDATE;
 IF v_balance IS NULL THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT='Source account missing or inactive'; END IF;
 IF NOT EXISTS(SELECT 1 FROM Accounts WHERE AccountID=p_to AND Status='Active') THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT='Destination account missing or inactive'; END IF;
 IF v_balance<p_amount THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT='Insufficient funds'; END IF;
 UPDATE Accounts SET Balance=Balance-p_amount WHERE AccountID=p_from;
 IF p_fail_after_debit THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT='Deliberate failure after debit'; END IF;
 UPDATE Accounts SET Balance=Balance+p_amount WHERE AccountID=p_to;
 INSERT INTO Transactions(FromAccount,ToAccount,Amount) VALUES(p_from,p_to,p_amount);
 -- Fee posting is isolated: a fee error rolls back only this block, not the transfer.
 SAVEPOINT fee_posting;
 BEGIN
  DECLARE CONTINUE HANDLER FOR SQLEXCEPTION BEGIN ROLLBACK TO SAVEPOINT fee_posting; END;
  INSERT INTO TransferFees(FromAccount,FeeAmount) VALUES(p_from,10.00);
  IF p_fail_fee THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT='Simulated fee posting failure'; END IF;
 END;
 RELEASE SAVEPOINT fee_posting;
 COMMIT;
 SET p_result='COMMITTED';
END$$
DELIMITER ;

-- Successful transfer.
CALL TransferFunds(1,2,1000,FALSE,FALSE,@transfer_result); SELECT @transfer_result AS TransferResult;
SELECT * FROM Accounts;
-- Fee-only failure: balances transfer, but the fee insert is rolled back to the savepoint.
CALL TransferFunds(1,2,100,FALSE,TRUE,@fee_result); SELECT @fee_result AS FeeFailureTransferResult; SELECT * FROM TransferFees;
-- Deliberate failure after debit; outer handler rolls back the complete transfer.
CALL TransferFunds(1,2,250,TRUE,FALSE,@failure_result); SELECT @failure_result AS FailureResult;
-- Balances must remain the same as immediately before the failed call.
SELECT AccountID,Balance FROM Accounts WHERE AccountID IN(1,2);
-- MySQL isolation comparison: READ COMMITTED gives a fresh committed read per statement.
-- REPEATABLE READ (InnoDB default) uses a consistent snapshot for ordinary consistent reads.
-- MySQL does not provide an isolation level literally named SNAPSHOT; demonstrate RR in Session A and RC in Session B.
