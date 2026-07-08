/*
Validation note:
- Validate reporting outputs against independent control totals.
- Check whether excluded statuses and return handling match reporting requirements.
*/

CREATE VIEW vw_monthly_revenue_by_region AS
SELECT
    DATEFROMPARTS(YEAR(fs.order_date), MONTH(fs.order_date), 1) AS revenue_month,
    ds.region,
    SUM(fs.net_amount - fs.return_amount) AS net_revenue
FROM fact_sales fs
INNER JOIN dim_store ds
    ON fs.store_key = ds.store_key
WHERE fs.order_status <> 'CANCELLED'
GROUP BY DATEFROMPARTS(YEAR(fs.order_date), MONTH(fs.order_date), 1), ds.region;

CREATE VIEW vw_top_20_customers AS
SELECT TOP 20
    dc.customer_id,
    dc.first_name,
    dc.last_name,
    SUM(fs.net_amount - fs.return_amount) AS lifetime_value
FROM fact_sales fs
INNER JOIN dim_customer dc
    ON fs.customer_key = dc.customer_key
WHERE fs.order_status <> 'CANCELLED'
GROUP BY dc.customer_id, dc.first_name, dc.last_name
ORDER BY lifetime_value DESC;

CREATE VIEW vw_product_margin_by_category AS
SELECT
    dp.category_name,
    dp.product_name,
    SUM(fs.net_amount) AS total_net_sales,
    SUM(fs.margin_amount) AS total_margin
FROM fact_sales fs
INNER JOIN dim_product dp
    ON fs.product_key = dp.product_key
WHERE fs.order_status <> 'CANCELLED'
GROUP BY dp.category_name, dp.product_name;

CREATE VIEW vw_daily_sales_by_channel AS
SELECT
    fs.order_date,
    fs.sales_channel,
    SUM(fs.net_amount - fs.return_amount) AS daily_net_sales
FROM fact_sales fs
WHERE fs.order_status <> 'CANCELLED'
GROUP BY fs.order_date, fs.sales_channel;

CREATE VIEW vw_low_stock_alert AS
SELECT
    fi.snapshot_date,
    ds.store_name,
    dp.product_name,
    fi.on_hand_qty,
    fi.reorder_point
FROM fact_inventory_snapshot fi
INNER JOIN dim_store ds
    ON fi.store_key = ds.store_key
INNER JOIN dim_product dp
    ON fi.product_key = dp.product_key
WHERE fi.low_stock_flag = 1;

CREATE VIEW vw_return_rate_by_category AS
SELECT
    dp.category_name,
    SUM(CASE WHEN fs.return_amount > 0 THEN 1 ELSE 0 END) AS returned_lines,
    COUNT(*) AS total_lines,
    CAST(SUM(CASE WHEN fs.return_amount > 0 THEN 1 ELSE 0 END) * 1.0 / NULLIF(COUNT(*), 0) AS DECIMAL(10,4)) AS return_rate
FROM fact_sales fs
INNER JOIN dim_product dp
    ON fs.product_key = dp.product_key
GROUP BY dp.category_name;
