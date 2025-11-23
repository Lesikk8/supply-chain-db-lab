-- 1. Додати нового постачальника
CREATE OR REPLACE FUNCTION add_supplier(_name TEXT, _phone TEXT, _email TEXT, _employee INT)
RETURNS VOID AS $$
BEGIN
    INSERT INTO Supplier(Name, Phone, Email, ModifiedBy)
    VALUES (_name, _phone, _email, _employee);
END;
$$ LANGUAGE plpgsql;

-- 2. Оновити продукт
CREATE OR REPLACE FUNCTION update_product_price(_id INT, _new_price NUMERIC)
RETURNS VOID AS $$
BEGIN
    UPDATE Product SET Price = _new_price WHERE ProductID = _id;
END;
$$ LANGUAGE plpgsql;

-- 3. М’яке видалення продукту
CREATE OR REPLACE FUNCTION delete_product(_id INT)
RETURNS VOID AS $$
BEGIN
    UPDATE Product SET IsDeleted = TRUE WHERE ProductID = _id;
END;
$$ LANGUAGE plpgsql;

-- 4. Отримати всі активні продукти
CREATE OR REPLACE FUNCTION get_active_products()
RETURNS TABLE(ProductID INT, Name TEXT, Price NUMERIC) AS $$
BEGIN
    RETURN QUERY SELECT ProductID, Name, Price FROM Product WHERE IsDeleted = FALSE;
END;
$$ LANGUAGE plpgsql;

-- 5. Додати склад
CREATE OR REPLACE FUNCTION add_warehouse(_name TEXT, _location TEXT, _emp INT)
RETURNS VOID AS $$
BEGIN
    INSERT INTO Warehouse(Name, Location, ModifiedBy) VALUES(_name, _location, _emp);
END;
$$ LANGUAGE plpgsql;

-- 6. Додати товар у склад
CREATE OR REPLACE FUNCTION add_inventory(_wh INT, _prod INT, _qty INT, _emp INT)
RETURNS VOID AS $$
BEGIN
    INSERT INTO Inventory(WarehouseID, ProductID, Quantity, ModifiedBy)
    VALUES (_wh, _prod, _qty, _emp);
END;
$$ LANGUAGE plpgsql;

-- 7. Створити замовлення
CREATE OR REPLACE FUNCTION create_order(_cust INT, _emp INT)
RETURNS INT AS $$
DECLARE new_id INT;
BEGIN
    INSERT INTO "Order"(CustomerID, OrderDate, Status, ModifiedBy)
    VALUES (_cust, NOW(), 'Created', _emp)
    RETURNING OrderID INTO new_id;
    RETURN new_id;
END;
$$ LANGUAGE plpgsql;

-- 8. Додати позицію в замовлення
CREATE OR REPLACE FUNCTION add_order_item(_order INT, _prod INT, _qty INT, _price NUMERIC)
RETURNS VOID AS $$
BEGIN
    INSERT INTO OrderItem(OrderID, ProductID, Quantity, Price)
    VALUES (_order, _prod, _qty, _price);
END;
$$ LANGUAGE plpgsql;

-- 9. Отримати історію доставок
CREATE OR REPLACE FUNCTION get_delivery_history()
RETURNS TABLE(OrderID INT, DeliveryDate TIMESTAMP, Status TEXT) AS $$
BEGIN
    RETURN QUERY SELECT OrderID, DeliveryDate, Status FROM Delivery;
END;
$$ LANGUAGE plpgsql;

-- 10. Помітити доставку як завершену
CREATE OR REPLACE FUNCTION complete_delivery(_id INT)
RETURNS VOID AS $$
BEGIN
    UPDATE Delivery SET Status = 'Completed' WHERE DeliveryID = _id;
END;
$$ LANGUAGE plpgsql;
