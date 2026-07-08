/*
Validation note:
- Reconcile fact totals to source order totals.
- Confirm treatment of returns and cancelled orders with finance stakeholders.
*/

CREATE VIEW fact_sales AS
SELECT
    o.order_id,
    CAST(o.order_date AS DATE) AS order_date,
    o.customer_id AS customer_key,
    oi.product_id AS product_key,
    o.store_id AS store_key,
    oi.quantity,
    oi.unit_price,
    (oi.quantity * oi.unit_price) AS gross_amount,
    oi.discount_amount,
    CASE
        WHEN UPPER(LTRIM(RTRIM(o.order_status))) = 'CANCELLED' THEN 0
        ELSE oi.line_total
    END AS net_amount,
    CASE
        WHEN oi.return_flag = 1 THEN ABS(oi.line_total)
        ELSE 0
    END AS return_amount,
    CASE
        WHEN UPPER(LTRIM(RTRIM(o.order_status))) = 'CANCELLED' THEN 0
        ELSE oi.line_total - (oi.quantity * p.standard_cost)
    END AS margin_amount,
    UPPER(LTRIM(RTRIM(o.order_status))) AS order_status,
    UPPER(LTRIM(RTRIM(o.sales_channel))) AS sales_channel,
    UPPER(LTRIM(RTRIM(o.currency_code))) AS currency_code
FROM raw_orders o
INNER JOIN raw_order_items oi
    ON o.order_id = oi.order_id
LEFT JOIN raw_products p
    ON oi.product_id = p.product_id;

CREATE VIEW fact_inventory_snapshot AS
SELECT
    inventory_snapshot_id,
    snapshot_date,
    product_id AS product_key,
    store_id AS store_key,
    on_hand_qty,
    reserved_qty,
    reorder_point,
    CASE
        WHEN on_hand_qty <= reorder_point THEN 1
        ELSE 0
    END AS low_stock_flag
FROM raw_inventory;
