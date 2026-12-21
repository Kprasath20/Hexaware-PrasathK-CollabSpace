-- MySQL 8.0 compatible script
USE RetailReservation_Assessment;
WITH ProductSales AS (
 SELECT p.Category,p.ProductID,p.ProductName,COALESCE(SUM(ol.Quantity),0) AS UnitsSold
 FROM Products p LEFT JOIN OrderLines ol ON ol.ProductID=p.ProductID GROUP BY p.Category,p.ProductID,p.ProductName
), Ranked AS (SELECT *,ROW_NUMBER() OVER(PARTITION BY Category ORDER BY UnitsSold DESC,ProductID) AS CategoryRank FROM ProductSales)
SELECT * FROM Ranked WHERE CategoryRank<=3;
WITH Monthly AS (
 SELECT ol.ProductID,DATE_FORMAT(o.OrderDate,'%Y-%m-01') AS SalesMonth,SUM(ol.Quantity*ol.UnitPrice) AS Revenue
 FROM OrderLines ol JOIN Orders o ON o.OrderID=ol.OrderID GROUP BY ol.ProductID,DATE_FORMAT(o.OrderDate,'%Y-%m-01')
)
SELECT ProductID,SalesMonth,Revenue,LAG(Revenue) OVER(PARTITION BY ProductID ORDER BY SalesMonth) AS PreviousMonth,
 Revenue-LAG(Revenue) OVER(PARTITION BY ProductID ORDER BY SalesMonth) AS MonthChange,
 LEAD(Revenue) OVER(PARTITION BY ProductID ORDER BY SalesMonth) AS NextMonth FROM Monthly ORDER BY ProductID,SalesMonth;