# Expected Results

## Known seeded anomalies
- One orphan product reference should be returned by the orphan product test.
- One negative non-return quantity should be returned by the quantity test.
- One store record should default region to `UNKNOWN` in `dim_store`.
- One inventory row should be flagged where reserved quantity exceeds on-hand quantity.
- One inactive product may appear in completed sales depending on joins and filters.

## Review expectation
You should use these seeded anomalies to compare Copilot-generated logic against expected control outputs.
