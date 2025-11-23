-- ============================
-- EMPLOYEE
-- ============================
CREATE TABLE Employee (
    EmployeeID SERIAL PRIMARY KEY,
    FullName TEXT NOT NULL,
    Role TEXT,
    Phone TEXT,
    IsDeleted BOOLEAN DEFAULT FALSE,
    LastModified TIMESTAMP,
    ModifiedBy INT
);

-- ============================
-- SUPPLIER
-- ============================
CREATE TABLE Supplier (
    SupplierID SERIAL PRIMARY KEY,
    Name TEXT NOT NULL,
    Phone TEXT,
    Email TEXT,
    IsDeleted BOOLEAN DEFAULT FALSE,
    LastModified TIMESTAMP,
    ModifiedBy INT REFERENCES Employee(EmployeeID)
);

-- ============================
-- CUSTOMER
-- ============================
CREATE TABLE Customer (
    CustomerID SERIAL PRIMARY KEY,
    FullName TEXT NOT NULL,
    Phone TEXT,
    Email TEXT,
    Address TEXT,
    IsDeleted BOOLEAN DEFAULT FALSE,
    LastModified TIMESTAMP,
    ModifiedBy INT REFERENCES Employee(EmployeeID)
);

-- ============================
-- PRODUCT
-- ============================
CREATE TABLE Product (
    ProductID SERIAL PRIMARY KEY,
    Name TEXT NOT NULL,
    Category TEXT,
    Price NUMERIC,
    SupplierID INT REFERENCES Supplier(SupplierID),
    IsDeleted BOOLEAN DEFAULT FALSE,
    LastModified TIMESTAMP,
    ModifiedBy INT REFERENCES Employee(EmployeeID)
);

-- ============================
-- WAREHOUSE
-- ============================
CREATE TABLE Warehouse (
    WarehouseID SERIAL PRIMARY KEY,
    Name TEXT NOT NULL,
    Location TEXT,
    IsDeleted BOOLEAN DEFAULT FALSE,
    LastModified TIMESTAMP,
    ModifiedBy INT REFERENCES Employee(EmployeeID)
);

-- ============================
-- INVENTORY
-- ============================
CREATE TABLE Inventory (
    InventoryID SERIAL PRIMARY KEY,
    WarehouseID INT REFERENCES Warehouse(WarehouseID),
    ProductID INT REFERENCES Product(ProductID),
    Quantity INT,
    LastModified TIMESTAMP,
    ModifiedBy INT REFERENCES Employee(EmployeeID)
);

-- ============================
-- ORDER
-- ============================
CREATE TABLE "Order" (
    OrderID SERIAL PRIMARY KEY,
    CustomerID INT REFERENCES Customer(CustomerID),
    OrderDate TIMESTAMP,
    Status TEXT,
    LastModified TIMESTAMP,
    ModifiedBy INT REFERENCES Employee(EmployeeID)
);

-- ============================
-- ORDER ITEM
-- ============================
CREATE TABLE OrderItem (
    OrderItemID SERIAL PRIMARY KEY,
    OrderID INT REFERENCES "Order"(OrderID),
    ProductID INT REFERENCES Product(ProductID),
    Quantity INT,
    Price NUMERIC
);

-- ============================
-- SHIPMENT
-- ============================
CREATE TABLE Shipment (
    ShipmentID SERIAL PRIMARY KEY,
    WarehouseID INT REFERENCES Warehouse(WarehouseID),
    SupplierID INT REFERENCES Supplier(SupplierID),
    ShipmentDate TIMESTAMP,
    Status TEXT,
    LastModified TIMESTAMP,
    ModifiedBy INT REFERENCES Employee(EmployeeID)
);

-- ============================
-- SHIPMENT ITEM
-- ============================
CREATE TABLE ShipmentItem (
    ShipmentItemID SERIAL PRIMARY KEY,
    ShipmentID INT REFERENCES Shipment(ShipmentID),
    ProductID INT REFERENCES Product(ProductID),
    Quantity INT
);

-- ============================
-- TRANSPORT
-- ============================
CREATE TABLE Transport (
    TransportID SERIAL PRIMARY KEY,
    Type TEXT,
    NumberPlate TEXT,
    Capacity INT,
    IsDeleted BOOLEAN DEFAULT FALSE,
    LastModified TIMESTAMP,
    ModifiedBy INT REFERENCES Employee(EmployeeID)
);

-- ============================
-- ROUTE
-- ============================
CREATE TABLE Route (
    RouteID SERIAL PRIMARY KEY,
    StartLocation TEXT,
    EndLocation TEXT,
    Distance INT,
    LastModified TIMESTAMP,
    ModifiedBy INT REFERENCES Employee(EmployeeID)
);

-- ============================
-- DELIVERY
-- ============================
CREATE TABLE Delivery (
    DeliveryID SERIAL PRIMARY KEY,
    OrderID INT REFERENCES "Order"(OrderID),
    TransportID INT REFERENCES Transport(TransportID),
    RouteID INT REFERENCES Route(RouteID),
    DeliveryDate TIMESTAMP,
    Status TEXT,
    LastModified TIMESTAMP,
    ModifiedBy INT REFERENCES Employee(EmployeeID)
);

-- ============================
-- PAYMENT
-- ============================
CREATE TABLE Payment (
    PaymentID SERIAL PRIMARY KEY,
    OrderID INT REFERENCES "Order"(OrderID),
    Amount NUMERIC,
    Method TEXT,
    PaymentDate TIMESTAMP
);

-- ============================
-- DOCUMENT
-- ============================
CREATE TABLE Document (
    DocumentID SERIAL PRIMARY KEY,
    OrderID INT REFERENCES "Order"(OrderID),
    Type TEXT,
    FilePath TEXT,
    CreatedAt TIMESTAMP DEFAULT NOW()
);
