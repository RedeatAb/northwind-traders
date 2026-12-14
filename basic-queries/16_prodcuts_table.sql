SELECT SupplierID, CompanyName
FROM suppliers
WHERE CompanyName = 'Tokyo Traders';

SELECT ProductID, ProductName, SupplierID
FROM products
WHERE SupplierID = 4;