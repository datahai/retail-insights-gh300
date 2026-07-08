/*
Validation note:
- Confirm deduplication rules with business stakeholders.
- Verify that default values do not hide genuine data quality issues.
*/

CREATE VIEW dim_customer AS
WITH ranked_customers AS (
    SELECT
        customer_id,
        first_name,
        last_name,
        email,
        phone,
        CASE
            WHEN UPPER(LTRIM(RTRIM(country_code))) IN ('UK', 'GB', 'UNITED KINGDOM') THEN 'GB'
            WHEN UPPER(LTRIM(RTRIM(country_code))) IN ('US', 'USA', 'UNITED STATES') THEN 'US'
            WHEN UPPER(LTRIM(RTRIM(country_code))) IN ('CA', 'CAN', 'CANADA') THEN 'CA'
            ELSE UPPER(LTRIM(RTRIM(country_code)))
        END AS country_code,
        COALESCE(NULLIF(UPPER(LTRIM(RTRIM(loyalty_tier))), ''), 'STANDARD') AS loyalty_tier,
        created_at,
        ROW_NUMBER() OVER (
            PARTITION BY COALESCE(NULLIF(email, ''), CONCAT(first_name, '|', last_name, '|', phone))
            ORDER BY created_at DESC, customer_id DESC
        ) AS rn
    FROM raw_customers
)
SELECT
    customer_id AS customer_key,
    customer_id,
    first_name,
    last_name,
    email,
    phone,
    country_code,
    loyalty_tier,
    created_at
FROM ranked_customers
WHERE rn = 1;

CREATE VIEW dim_product AS
SELECT
    product_id AS product_key,
    product_id,
    sku,
    product_name,
    category_name,
    unit_price,
    standard_cost,
    is_active,
    created_at
FROM raw_products;

CREATE VIEW dim_store AS
SELECT
    store_id AS store_key,
    store_id,
    store_name,
    COALESCE(region, 'UNKNOWN') AS region,
    CASE
        WHEN UPPER(LTRIM(RTRIM(country_code))) IN ('UK', 'GB', 'UNITED KINGDOM') THEN 'GB'
        WHEN UPPER(LTRIM(RTRIM(country_code))) IN ('US', 'USA', 'UNITED STATES') THEN 'US'
        WHEN UPPER(LTRIM(RTRIM(country_code))) IN ('CA', 'CAN', 'CANADA') THEN 'CA'
        ELSE UPPER(LTRIM(RTRIM(country_code)))
    END AS country_code,
    opened_date
FROM raw_stores;
