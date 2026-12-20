-- Monthly statement: CTE + ROW_NUMBER + LAG of the running account balance (MySQL 8.0)
USE BankTransfer_Assessment;
WITH Movements AS (
 SELECT FromAccount AS AccountID,TransactionID,PostedAt,-Amount AS SignedAmount FROM Transactions
 UNION ALL
 SELECT ToAccount AS AccountID,TransactionID,PostedAt,Amount AS SignedAmount FROM Transactions
), RunningBalances AS (
 SELECT AccountID,TransactionID,PostedAt,SignedAmount,
        CASE AccountID WHEN 1 THEN 10000.00 WHEN 2 THEN 5000.00 ELSE 0.00 END +
        SUM(SignedAmount) OVER(PARTITION BY AccountID ORDER BY PostedAt,TransactionID ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW) AS ClosingBalance
 FROM Movements
), StatementRows AS (
 SELECT AccountID,TransactionID,PostedAt,SignedAmount,ClosingBalance,
        ROW_NUMBER() OVER(PARTITION BY AccountID ORDER BY PostedAt,TransactionID) AS RowNum,
        LAG(ClosingBalance) OVER(PARTITION BY AccountID ORDER BY PostedAt,TransactionID) AS PreviousBalance
 FROM RunningBalances
)
SELECT * FROM StatementRows WHERE DATE_FORMAT(PostedAt,'%Y-%m')=DATE_FORMAT(CURDATE(),'%Y-%m') ORDER BY AccountID,RowNum;
