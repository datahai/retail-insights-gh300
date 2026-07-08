# Test Cases

## Reporting validation
1. Monthly revenue excludes cancelled orders.
2. Returns reduce net revenue.
3. Top customer ranking is based on non-cancelled net sales.

## Data quality validation
1. Orphan product references are detected.
2. Negative non-return quantities are detected.
3. Inventory over-reservation is detected.

## Security validation
1. Customer email is masked in analyst-facing views.
2. Customer phone exposes only the last two digits.
