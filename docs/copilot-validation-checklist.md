# Copilot Validation Checklist

Use this checklist for every Copilot-generated SQL script.

## Correctness
- Are all referenced tables and columns real?
- Does the query use the correct grain?
- Are joins correct and non-duplicating?
- Are filters aligned to business rules?
- Are NULLs handled safely?
- Are returns and cancellations treated correctly?

## Quality
- Are object names meaningful?
- Are comments accurate?
- Is logic readable and maintainable?
- Can repeated expressions be refactored into CTEs?

## Testing
- Did I compare row counts before and after refactoring?
- Did I test edge cases?
- Did I validate totals against expected results?
- Did I test invalid and missing data paths?

## Security and privacy
- Did I avoid using real secrets or live PII in prompts?
- Should this file or folder be excluded from Copilot context?
- Is the dataset synthetic or masked?

## Performance
- Are there unnecessary scans or repeated expressions?
- Would indexing improve expected usage?
- Is the aggregation done at the correct layer?
