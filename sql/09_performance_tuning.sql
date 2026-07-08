/*
Performance tuning notes and candidate optimizations.
Review all suggestions manually before implementation.
*/

-- Candidate nonclustered indexes
CREATE INDEX IX_raw_orders_order_date_status
    ON raw_orders (order_date, order_status);

CREATE INDEX IX_raw_order_items_order_product
    ON raw_order_items (order_id, product_id);

CREATE INDEX IX_raw_inventory_snapshot_store_product
    ON raw_inventory (snapshot_date, store_id, product_id);

-- Review points:
-- 1. Validate whether DATEFROMPARTS-based grouping is acceptable for your SQL engine and workload.
-- 2. Confirm statistics are current before comparing performance.
-- 3. Consider materializing heavy reporting layers if volume grows.
