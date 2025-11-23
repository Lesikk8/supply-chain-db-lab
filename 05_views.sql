CREATE VIEW ActiveProducts AS
SELECT ProductID, Name, Price
FROM Product
WHERE IsDeleted = FALSE;

CREATE VIEW WarehouseStock AS
SELECT w.Name AS Warehouse, p.Name AS Product, i.Quantity
FROM Inventory i
JOIN Warehouse w ON i.WarehouseID = w.WarehouseID
JOIN Product p ON i.ProductID = p.ProductID;
