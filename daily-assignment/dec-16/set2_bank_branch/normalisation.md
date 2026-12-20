3NF/BCNF decomposition:
- Customer(CustomerID, CustomerName, Address)
- Branch(BranchID, BranchName)
- RelationshipManager(ManagerID, ManagerName, BranchID)
- Account(AccountID, AccountNumber, CustomerID, BranchID, ManagerID, AccountType, Balance, OpenedAt)
Candidate key: AccountNumber. Primary key: AccountID. AccountID and AccountNumber are alternate unique keys. In the source sheet, customer/address and branch/manager details repeat for every account; splitting entities removes update and deletion anomalies.
MongoDB activity logs are append-oriented, time-stamped and can have evolving event attributes. A capped collection bounds storage and retains recent events automatically.
