

--View Definition:
--CustomerOrderSummary
CREATE VIEW CustomerOrderSummary AS
SELECT 
    c.CustomerID,
    c.CustomerName,
    COUNT(o.OrderID) AS TotalOrders,
    SUM(o.Amount) AS TotalAmountSpent
FROM Customers c
LEFT JOIN Orders o ON c.CustomerID = o.CustomerID
GROUP BY  c.CustomerID, c.CustomerName;

--usecase of above view.
--Shows each customer with their total order count and total amount spent.
SELECT * FROM CustomerOrderSummary WHERE TotalAmountSpent > 1000;

-- Get top 5 customers based on total amount spent
SELECT * FROM CustomerOrderSummary
ORDER BY TotalAmountSpent DESC
LIMIT 5;

-- Find customers who have not placed any orders
SELECT * FROM CustomerOrderSummary
WHERE TotalOrders = 0;


--View Definition:
--OrderDetailsExpanded

CREATE VIEW OrderDetailsExpanded AS
SELECT 
    od.OrderDetailID,
    o.OrderID,
    o.OrderDate,
    c.CustomerName,
    p.ProductName,
    od.Quantity,
    od.Price
FROM OrderDetails od
JOIN Orders o ON od.OrderID = o.OrderID
JOIN Customers c ON o.CustomerID = c.CustomerID
JOIN Products p ON od.ProductID = p.ProductID;

--usecases of above view:
--Shows full order information including product names, customer names, quantity, and price per item.
SELECT * FROM OrderDetailsExpanded WHERE CustomerName = 'Aarav Sharma';
--This Query will gives output like that:
--+---------------+---------+------------+--------------+----------------+----------+----------+
--| OrderDetailID | OrderID | OrderDate  | CustomerName | ProductName    | Quantity | Price    |
--+---------------+---------+------------+--------------+----------------+----------+----------+
--|            11 |      25 | 2025-08-01 | Aarav Sharma | Wireless Mouse |        2 |  1200.00 |
--|            12 |      25 | 2025-08-01 | Aarav Sharma | Keyboard       |        1 |  1500.00 |
--|            15 |      28 | 2025-08-04 | Aarav Sharma | Monitor        |        1 | 14000.00 |
--+---------------+---------+------------+--------------+----------------+----------+----------+

-- Get all product purchases made on a specific date
SELECT * FROM OrderDetailsExpanded
WHERE OrderDate = '2025-08-06';

-- List all items bought by 'Raj Singh'
SELECT * FROM OrderDetailsExpanded
WHERE CustomerName = 'Raj Singh';


--view Definition:
--HighValueOrders

CREATE VIEW HighValueOrder AS
SELECT 
    o.OrderID,
    o.OrderDate,
    c.CustomerName,
    o.Amount
FROM Orders o
JOIN  Customers c ON o.CustomerID = c.CustomerID
WHERE o.Amount > 1000;


--usecase of  above view
--Only shows orders where the total amount exceeds ₹2000.
SELECT * FROM HighValueOrder;

-- Count how many high value orders each customer placed
SELECT CustomerName, COUNT(OrderID) AS HighValueOrderCount
FROM HighValueOrders
GROUP BY CustomerName;


--View Definition:
--ProductSalesSummary
CREATE VIEW ProductSalesSummary AS
SELECT 
    p.ProductID,
    p.ProductName,
    SUM(od.Quantity) AS TotalUnitsSold,
    SUM(od.Quantity * od.Price) AS TotalRevenue
FROM  Products p
JOIN OrderDetails od ON p.ProductID = od.ProductID
GROUP BY  p.ProductID, p.ProductName;

--Summarizes how many units of each product have been sold and total revenue per product.
--usecase of above view

SELECT * FROM ProductSalesSummary ORDER BY TotalRevenue DESC;

-- List products that haven't been sold
SELECT ProductName
FROM Products
WHERE ProductID NOT IN (SELECT ProductID FROM ProductSalesSummary);
