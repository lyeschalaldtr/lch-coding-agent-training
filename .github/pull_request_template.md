## Board
Closes #<number>

## Summary
Describe the behavior or data change and its scope.

## Pipeline impact
List the dbt models, source families, or data contracts affected.

## Local validation
Run applicable checks locally and record their results:

- `.\.venv\Scripts\dbt.exe parse`:
- `.\.venv\Scripts\sqlfluff.exe lint`:
- `.\.venv\Scripts\dbt.exe test`:

For any check not run, explain why.

## ADR
Link the relevant ADR, or explain why this change introduces no architectural decision.

## Reviewer notes
Call out assumptions, risks, and anything that needs particular attention.