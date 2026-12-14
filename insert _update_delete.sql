INSERT INTO Suppliers (CompanyName, ContactName, City, Country)
VALUES ('Lone Star Provisions', 'Maria Lopez', 'Dallas', 'USA');

-- Check it and note the SupplierID
SELECT * FROM Suppliers WHERE CompanyName = 'Lone Star Provisions';


INSERT INTO Products (ProductName, SupplierID, CategoryID, UnitPrice, Discontinued)
VALUES ('Texas Pecan Coffee', 30, 1, 20.00, 0);

SELECT p.ProductName, s.CompanyName
FROM Products p
JOIN Suppliers s ON p.SupplierID = s.SupplierID;

UPDATE Products
SET UnitPrice = UnitPrice * 1.15
WHERE ProductName = 'Texas Pecan Coffee';

SELECT p.ProductName, p.UnitPrice
FROM Products p
JOIN Suppliers s ON p.SupplierID = s.SupplierID
WHERE s.CompanyName = 'Lone Star Provisions';

DELETE FROM Products
WHERE ProductName = 'Texas Pecan Coffee';

DELETE FROM Suppliers
WHERE CompanyName = 'Lone Star Provisions';

SELECT * FROM Products;

SELECT * FROM Suppliers;
