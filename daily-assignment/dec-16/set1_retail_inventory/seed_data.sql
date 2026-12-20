-- MySQL 8.0 compatible script
-- Run after schema.sql
USE RetailInventory_Assessment;
INSERT INTO Suppliers(SupplierName,Phone) VALUES
('North Supply','9000000001'),('Bright Traders','9000000002'),('Metro Wholesale','9000000003'),('Apex Goods','9000000004'),('Prime Source','9000000005'),('Delta Supply','9000000006'),('Greenline','9000000007'),('City Distributors','9000000008'),('Omni Retail','9000000009'),('Nova Supply','9000000010');
INSERT INTO Categories(CategoryName) VALUES ('Electronics'),('Home'),('Books'),('Sports'),('Beauty'),('Grocery'),('Toys'),('Office'),('Clothing'),('Garden');
INSERT INTO Warehouses(WarehouseName) VALUES ('Chennai'),('Coimbatore'),('Bengaluru'),('Hyderabad'),('Mumbai'),('Delhi'),('Pune'),('Kochi'),('Jaipur'),('Kolkata');
INSERT INTO Products(SKU,ProductName,CategoryID,SupplierID,ReorderLevel) VALUES
('SKU-001','Product 1',1,1,5),('SKU-002','Product 2',2,2,5),('SKU-003','Product 3',3,3,5),('SKU-004','Product 4',4,4,5),('SKU-005','Product 5',5,5,5),('SKU-006','Product 6',6,6,5),('SKU-007','Product 7',7,7,5),('SKU-008','Product 8',8,8,5),('SKU-009','Product 9',9,9,5),('SKU-010','Product 10',10,10,5);
INSERT INTO Stock(ProductID,WarehouseID,Quantity) SELECT p.ProductID,w.WarehouseID,10+p.ProductID+w.WarehouseID FROM Products p CROSS JOIN Warehouses w;
-- Four deliberately failing examples: run ONE AT A TIME after the successful statements.
-- Duplicate unique SKU: INSERT INTO Products(SKU,ProductName,CategoryID,SupplierID) VALUES('SKU-001','Duplicate',1,1);
-- Missing parent category: INSERT INTO Products(SKU,ProductName,CategoryID,SupplierID) VALUES('SKU-X','Orphan',999,1);
-- Negative quantity: INSERT INTO Stock(ProductID,WarehouseID,Quantity) VALUES(1,1,-1);
-- NULL mandatory product name: INSERT INTO Products(SKU,ProductName,CategoryID,SupplierID) VALUES('SKU-NULL',NULL,1,1);
-- UPDATE/DELETE with before-and-after evidence
SELECT * FROM Suppliers WHERE SupplierID=1;
UPDATE Suppliers SET Phone='9111111111' WHERE SupplierID=1;
SELECT * FROM Suppliers WHERE SupplierID=1;
SELECT * FROM Products WHERE SKU='SKU-010';
DELETE FROM Products WHERE SKU='SKU-010'; -- Stock rows cascade automatically
SELECT * FROM Products WHERE SKU='SKU-010';
SELECT COUNT(*) AS RemainingStockRows FROM Stock;
