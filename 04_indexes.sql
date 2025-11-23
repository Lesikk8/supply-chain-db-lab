-- B-tree Index
CREATE INDEX idx_product_name ON Product(Name);

-- Hash Index
CREATE INDEX idx_order_status_hash ON "Order" USING HASH(Status);
