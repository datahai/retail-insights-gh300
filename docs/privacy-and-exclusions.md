# Privacy and Exclusions

## Sensitive content in this project
The following content types should be treated as sensitive:
- personally identifiable information (PII)
- connection strings
- production data exports
- support tickets containing customer details
- payment references

## Recommended exclusions
Consider excluding:
- `/pii/`
- `/secrets/`
- `/production_exports/`
- any local config containing credentials
- any real incident notes copied from production systems

## Safe alternatives
Use:
- synthetic data
- masked customer values
- placeholder secrets
- anonymized issue descriptions

## Prompting guidance
Do not paste:
- production access tokens
- real passwords
- customer contact lists
- raw production extracts
- regulated or confidential data unless approved and protected

## Exam concept reinforced
This document reinforces GH-300 topics around privacy, content exclusions, safeguards, and responsible use of Copilot.
