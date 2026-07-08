/*
Stored procedures for common reporting scenarios.
*/

CREATE PROCEDURE usp_get_monthly_revenue_by_region
    @start_date DATE,
    @end_date DATE
AS
BEGIN
    SET NOCOUNT ON;

    SELECT
        DATEFROMPARTS(YEAR(fs.order_date), MONTH(fs.order_date), 1) AS revenue_month,
        ds.region,
        SUM(fs.net_amount - fs.return_amount) AS net_revenue
    FROM fact_sales fs
    INNER JOIN dim_store ds
        ON fs.store_key = ds.store_key
    WHERE fs.order_status <> 'CANCELLED'
      AND fs.order_date >= @start_date
      AND fs.order_date < DATEADD(DAY, 1, @end_date)
    GROUP BY DATEFROMPARTS(YEAR(fs.order_date), MONTH(fs.order_date), 1), ds.region
    ORDER BY revenue_month, ds.region;
END;
GO

CREATE PROCEDURE usp_get_low_stock_alerts
    @snapshot_date DATE
AS
BEGIN
    SET NOCOUNT ON;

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
    WHERE fi.snapshot_date = @snapshot_date
      AND fi.low_stock_flag = 1
    ORDER BY ds.store_name, dp.product_name;
END;
GO
