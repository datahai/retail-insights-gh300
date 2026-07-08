/*
Security and masking examples for analyst-safe access patterns.
*/

CREATE VIEW vw_customer_masked AS
SELECT
    customer_key,
    first_name,
    last_name,
    CASE
        WHEN email IS NULL OR email NOT LIKE '%@%' THEN NULL
        ELSE CONCAT(LEFT(email, 1), '***', SUBSTRING(email, CHARINDEX('@', email), LEN(email)))
    END AS masked_email,
    CASE
        WHEN phone IS NULL OR LEN(phone) < 2 THEN NULL
        ELSE CONCAT(REPLICATE('*', LEN(phone) - 2), RIGHT(phone, 2))
    END AS masked_phone,
    country_code,
    loyalty_tier,
    created_at
FROM dim_customer;

CREATE VIEW vw_sales_analyst_safe AS
SELECT
    fs.order_date,
    fs.customer_key,
    fs.product_key,
    fs.store_key,
    fs.quantity,
    fs.net_amount,
    fs.return_amount,
    fs.margin_amount,
    fs.order_status,
    fs.sales_channel,
    fs.currency_code
FROM fact_sales fs;
