/*
Data quality test pack.
Each query should return zero rows when the rule passes unless noted otherwise.
*/

-- 1. Duplicate customer emails in cleaned dimension
SELECT email, COUNT(*) AS duplicate_count
FROM dim_customer
WHERE email IS NOT NULL
GROUP BY email
HAVING COUNT(*) > 1;

-- 2. Orphan order items without matching orders
SELECT oi.*
FROM raw_order_items oi
LEFT JOIN raw_orders o
    ON oi.order_id = o.order_id
WHERE o.order_id IS NULL;

-- 3. Orphan order items without matching products
SELECT oi.*
FROM raw_order_items oi
LEFT JOIN raw_products p
    ON oi.product_id = p.product_id
WHERE p.product_id IS NULL;

-- 4. Negative quantity where return_flag = 0
SELECT *
FROM raw_order_items
WHERE quantity < 0 AND return_flag = 0;

-- 5. Discount exceeds gross line amount
SELECT *
FROM raw_order_items
WHERE discount_amount > (unit_price * quantity);

-- 6. Null required fields in dim_customer
SELECT *
FROM dim_customer
WHERE first_name IS NULL
   OR last_name IS NULL
   OR country_code IS NULL;

-- 7. Invalid country codes
SELECT *
FROM dim_customer
WHERE country_code NOT IN ('US', 'GB', 'CA');

-- 8. Order header total mismatch
WITH line_totals AS (
    SELECT order_id, SUM(line_total) AS computed_line_total
    FROM raw_order_items
    GROUP BY order_id
)
SELECT o.order_id, o.order_total, lt.computed_line_total,
       o.order_total - lt.computed_line_total AS variance
FROM raw_orders o
INNER JOIN line_totals lt
    ON o.order_id = lt.order_id
WHERE ABS(o.order_total - lt.computed_line_total) > 0.01;

-- 9. Reserved quantity greater than on-hand quantity
SELECT *
FROM raw_inventory
WHERE reserved_qty > on_hand_qty;

-- 10. Inactive products appearing in completed sales
SELECT DISTINCT p.product_id, p.product_name
FROM raw_products p
INNER JOIN raw_order_items oi
    ON p.product_id = oi.product_id
INNER JOIN raw_orders o
    ON oi.order_id = o.order_id
WHERE p.is_active = 0
  AND UPPER(LTRIM(RTRIM(o.order_status))) = 'COMPLETED';

-- 11. Impossible margin values below negative threshold
SELECT *
FROM fact_sales
WHERE margin_amount < -1000;

-- 12. Future-dated orders
SELECT *
FROM raw_orders
WHERE order_date > GETDATE();
