-- 1
SELECT COUNT(*) FROM Suppliers;

-- 2
SELECT SUM(Salary) FROM Employees;

-- 3
SELECT MIN(UnitPrice) FROM Products;

-- 4
SELECT AVG(UnitPrice) FROM Products;

-- 5
SELECT MAX(UnitPrice) FROM Products;

-- 6
SELECT Suppliers.SupplierID, Suppliers.CompanyName, COUNT(DISTINCT Products.ProductID)
FROM Suppliers
JOIN Products ON Products.SupplierID = Suppliers.SupplierID
GROUP BY Suppliers.SupplierID, Suppliers.CompanyName;

-- 7
SELECT Categories.CategoryID, Categories.CategoryName, AVG(Products.UnitPrice)
FROM Categories
JOIN Products ON Products.CategoryID = Categories.CategoryID
GROUP BY Categories.CategoryID, Categories.CategoryName;

-- 8
SELECT Suppliers.SupplierID, Suppliers.CompanyName, COUNT(DISTINCT Products.ProductID)
FROM Suppliers
JOIN Products ON Products.SupplierID = Suppliers.SupplierID
GROUP BY Suppliers.SupplierID, Suppliers.CompanyName
HAVING COUNT(DISTINCT Products.ProductID) >= 5;

-- 9
SELECT Products.ProductID, Products.ProductName, Products.UnitPrice * Products.UnitsInStock AS InventoryValue
FROM Products
ORDER BY InventoryValue DESC