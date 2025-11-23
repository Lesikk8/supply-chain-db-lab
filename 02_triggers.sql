-- Функція оновлення LastModified
CREATE OR REPLACE FUNCTION set_last_modified()
RETURNS TRIGGER AS $$
BEGIN
    NEW.LastModified = NOW();
    RETURN NEW;
END;
$$ LANGUAGE plpgsql;

-- Функція Soft Delete (IsDeleted = TRUE)
CREATE OR REPLACE FUNCTION soft_delete()
RETURNS TRIGGER AS $$
BEGIN
    NEW.IsDeleted = TRUE;
    NEW.LastModified = NOW();
    RETURN NEW;
END;
$$ LANGUAGE plpgsql;

-- Тригери LastModified для таблиць:

CREATE TRIGGER trg_employee_lastmod
BEFORE UPDATE ON Employee
FOR EACH ROW EXECUTE FUNCTION set_last_modified();

CREATE TRIGGER trg_supplier_lastmod
BEFORE UPDATE ON Supplier
FOR EACH ROW EXECUTE FUNCTION set_last_modified();

CREATE TRIGGER trg_customer_lastmod
BEFORE UPDATE ON Customer
FOR EACH ROW EXECUTE FUNCTION set_last_modified();

CREATE TRIGGER trg_product_lastmod
BEFORE UPDATE ON Product
FOR EACH ROW EXECUTE FUNCTION set_last_modified();

CREATE TRIGGER trg_warehouse_lastmod
BEFORE UPDATE ON Warehouse
FOR EACH ROW EXECUTE FUNCTION set_last_modified();

CREATE TRIGGER trg_inventory_lastmod
BEFORE UPDATE ON Inventory
FOR EACH ROW EXECUTE FUNCTION set_last_modified();

-- Soft delete тригери (для вибраних таблиць)

CREATE TRIGGER trg_product_softdelete
BEFORE UPDATE ON Product
FOR EACH ROW WHEN (NEW.IsDeleted = TRUE)
EXECUTE FUNCTION soft_delete();

CREATE TRIGGER trg_supplier_softdelete
BEFORE UPDATE ON Supplier
FOR EACH ROW WHEN (NEW.IsDeleted = TRUE)
EXECUTE FUNCTION soft_delete();
