/*
Validation note:
- Review Copilot-generated normalization logic against actual source values.
- Verify that quarantine rules do not silently drop valid business records.
*/

WITH normalized_customers AS (
    SELECT
        customer_id,
        LTRIM(RTRIM(first_name)) AS first_name,
        LTRIM(RTRIM(last_name)) AS last_name,
        NULLIF(LTRIM(RTRIM(email)), '') AS email,
        LTRIM(RTRIM(phone)) AS phone,
        CASE
            WHEN UPPER(LTRIM(RTRIM(country_code))) IN ('UK', 'GB', 'UNITED KINGDOM') THEN 'GB'
            WHEN UPPER(LTRIM(RTRIM(country_code))) IN ('US', 'USA', 'UNITED STATES') THEN 'US'
            WHEN UPPER(LTRIM(RTRIM(country_code))) IN ('CA', 'CAN', 'CANADA') THEN 'CA'
            ELSE UPPER(LTRIM(RTRIM(country_code)))
        END AS normalized_country_code,
        COALESCE(NULLIF(UPPER(LTRIM(RTRIM(loyalty_tier))), ''), 'STANDARD') AS normalized_loyalty_tier,
        created_at,
        source_system
    FROM raw_customers
),
normalized_orders AS (
    SELECT
        order_id,
        customer_id,
        store_id,
        order_date,
        UPPER(LTRIM(RTRIM(order_status))) AS normalized_order_status,
        UPPER(LTRIM(RTRIM(sales_channel))) AS normalized_sales_channel,
        UPPER(LTRIM(RTRIM(payment_method))) AS normalized_payment_method,
        UPPER(LTRIM(RTRIM(currency_code))) AS normalized_currency_code,
        order_total
    FROM raw_orders
),
invalid_order_items AS (
    SELECT *
    FROM raw_order_items
    WHERE quantity < 0 AND return_flag = 0
)
SELECT * FROM normalized_customers;

SELECT * FROM normalized_orders;

SELECT * FROM invalid_order_items;
