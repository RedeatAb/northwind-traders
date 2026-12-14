-- ==========================================================
-- Workbook 7: Aggregates and Grouping (Northwind database)
-- ==========================================================

USE northwind;   -- tell MySQL which database to query


-- ----------------------------------------------------------
-- 1. How many suppliers are there?
-- COUNT(*) counts every row; each row in Suppliers is one supplier.
-- ----------------------------------------------------------
SELECT COUNT(*) AS SupplierCount
FROM Suppliers;


-- ----------------------------------------------------------
-- 2. What is the sum of all the employees' salaries?
-- SUM() adds up the values in a numeric column.
-- ----------------------------------------------------------
SELECT SUM(Salary) AS TotalSalaries
FROM Employees;


-- ----------------------------------------------------------
-- 3. What is the price of the cheapest item?
-- MIN() returns the smallest value in the column.
-- ----------------------------------------------------------
SELECT MIN(UnitPrice) AS CheapestPrice
FROM Products;


-- ----------------------------------------------------------
-- 4. What is the average price of items?
-- AVG() adds up the values and divides by how many there are.
-- ----------------------------------------------------------
SELECT AVG(UnitPrice) AS AveragePrice
FROM Products;


-- ----------------------------------------------------------
-- 5. What is the price of the most expensive item?
-- MAX() returns the largest value in the column.
-- ----------------------------------------------------------
SELECT MAX(UnitPrice) AS MostExpensivePrice
FROM Products;


-- ----------------------------------------------------------
-- 6. Supplier ID of each supplier and the number of items they supply.
-- GROUP BY puts the products into one group per supplier,
-- then COUNT(*) counts the products in each group.
-- ----------------------------------------------------------
SELECT SupplierID, COUNT(*) AS ItemCount
FROM Products
GROUP BY SupplierID;


-- ----------------------------------------------------------
-- 7. Category ID of each category and the average price in that category.
-- GROUP BY makes one group per category; AVG() runs on each group.
-- ----------------------------------------------------------
SELECT CategoryID, AVG(UnitPrice) AS AveragePrice
FROM Products
GROUP BY CategoryID;


-- ----------------------------------------------------------
-- 8. Suppliers that provide at least 5 items: supplier ID and item count.
-- HAVING filters groups AFTER they are formed.
-- (WHERE can't be used here because it filters single rows
--  before grouping, so it can't see COUNT(*).)
-- ----------------------------------------------------------
SELECT SupplierID, COUNT(*) AS ItemCount
FROM Products
GROUP BY SupplierID
HAVING COUNT(*) >= 5;


-- ----------------------------------------------------------
-- 9. Product ID, product name, and inventory value
--    (unit price * units on hand), highest value first;
--    ties are sorted alphabetically by product name.
-- Multiplying two columns creates a calculated column.
-- ORDER BY sorts by value (DESC = largest first), then by name.
-- ----------------------------------------------------------
SELECT ProductID,
       ProductName,
       UnitPrice * UnitsInStock AS InventoryValue
FROM Products
ORDER BY InventoryValue DESC, ProductName;