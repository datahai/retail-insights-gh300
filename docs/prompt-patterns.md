# Prompt Patterns

## Pattern 1: Strong SQL generation prompt
Using the following schema:
- raw_orders(order_id, customer_id, store_id, order_date, order_status, sales_channel, payment_method, currency_code, order_total)
- raw_order_items(order_item_id, order_id, product_id, quantity, unit_price, discount_amount, line_total, return_flag)

Write a T-SQL query that identifies orders where the header total differs from the sum of line totals by more than 0.01. Return order_id, order_total, computed_line_total, and variance. Use a CTE and add comments.

## Pattern 2: Refactoring prompt
Refactor the following query into readable CTEs without changing logic. Preserve the exact output columns and business logic. Add comments explaining each stage and highlight any assumptions.

## Pattern 3: Test generation prompt
Generate SQL validation queries for this table. For each test, include:
1. business rule being tested
2. SQL query
3. what a failure means

## Pattern 4: Review prompt
Review this SQL script for:
- incorrect joins
- NULL handling risks
- edge cases
- inconsistent naming
- performance issues
- assumptions that require human validation
