-- 1. Product id, name, unit price and category name of all products,
--    ordered by category name, then product name.
USE northwind
SELECT p.ProductID, p.ProductName, p.UnitPrice, c.CategoryName
FROM Products p
JOIN Categories c ON p.CategoryID = c.CategoryID
ORDER BY c.CategoryName, p.ProductName;