INSERT INTO raw_customers (customer_id, first_name, last_name, email, phone, country_code, loyalty_tier, created_at, source_system) VALUES
(1, 'Amelia', 'Stone', 'amelia.stone@example.com', '555-0101', 'US', 'GOLD', '2025-01-10T09:15:00', 'crm'),
(2, 'Noah', 'Clarke', 'noah.clarke@example.com', '555-0102', 'UK', 'silver', '2025-01-12T10:30:00', 'crm'),
(3, 'Ava', 'Patel', '', '555-0103', 'United Kingdom', NULL, '2025-01-14T08:45:00', 'web'),
(4, 'Liam', 'Nguyen', 'liam.nguyen@example.com', '555-0104', 'CA', 'PLATINUM', '2025-01-20T11:05:00', 'crm'),
(5, 'Ava', 'Patel', 'ava.patel@example.com', '555-0105', 'GB', 'Gold', '2025-01-21T15:20:00', 'web');

INSERT INTO raw_products (product_id, sku, product_name, category_name, unit_price, standard_cost, is_active, created_at) VALUES
(101, 'SKU-1001', 'Wireless Mouse', 'Accessories', 25.99, 10.00, 1, '2024-11-01T00:00:00'),
(102, 'SKU-1002', 'Mechanical Keyboard', 'Accessories', 79.99, 45.00, 1, '2024-11-02T00:00:00'),
(103, 'SKU-1003', 'USB-C Dock', 'Peripherals', 129.99, 95.00, 1, '2024-11-05T00:00:00'),
(104, 'SKU-1004', 'Laptop Sleeve', 'Accessories', 19.99, 22.00, 1, '2024-11-08T00:00:00'),
(105, 'SKU-1005', '4K Monitor', 'Displays', 349.99, 250.00, 0, '2024-11-10T00:00:00');

INSERT INTO raw_stores (store_id, store_name, region, country_code, opened_date) VALUES
(10, 'Seattle Central', 'North America', 'US', '2020-05-01'),
(20, 'London West', 'EMEA', 'GB', '2021-03-15'),
(30, 'Toronto Downtown', NULL, 'CA', '2022-07-20');

INSERT INTO raw_orders (order_id, customer_id, store_id, order_date, order_status, sales_channel, payment_method, currency_code, order_total) VALUES
(10001, 1, 10, '2025-02-01T13:15:00', 'COMPLETED', 'Online', 'Card', 'USD', 105.98),
(10002, 2, 20, '2025-02-02T09:40:00', 'CANCELLED', 'Store', 'Card', 'GBP', 79.99),
(10003, 3, 20, '2025-02-03T16:20:00', 'COMPLETED', 'Online', 'PayPal', 'GBP', 129.99),
(10004, 4, 30, '2025-02-04T14:05:00', 'COMPLETED', 'Store', 'Card', 'CAD', 39.98),
(10005, 5, 99, '2025-02-05T10:00:00', 'Completed', 'Online', 'Card', 'GBP', 10.00);

INSERT INTO raw_order_items (order_item_id, order_id, product_id, quantity, unit_price, discount_amount, line_total, return_flag) VALUES
(1, 10001, 101, 2, 25.99, 0.00, 51.98, 0),
(2, 10001, 102, 1, 79.99, 25.99, 54.00, 0),
(3, 10002, 102, 1, 79.99, 0.00, 79.99, 0),
(4, 10003, 103, 1, 129.99, 0.00, 129.99, 0),
(5, 10004, 104, 2, 19.99, 0.00, 39.98, 0),
(6, 10005, 999, -1, 10.00, 0.00, -10.00, 0);

INSERT INTO raw_inventory (inventory_snapshot_id, product_id, store_id, snapshot_date, on_hand_qty, reserved_qty, reorder_point) VALUES
(1001, 101, 10, '2025-02-01', 25, 5, 10),
(1002, 102, 10, '2025-02-01', 8, 2, 10),
(1003, 103, 20, '2025-02-01', 12, 15, 5),
(1004, 104, 30, '2025-02-01', 30, 1, 8),
(1005, 105, 20, '2025-02-05', 4, 0, 6);
