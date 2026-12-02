---
applyTo: "**/*.{sql,yml,yaml}"
description: "TDD and verification rules for dbt SQL models, YAML unit tests, data tests, and functional checks."
---

# Testing dbt changes

Run the commands from the repository root in PowerShell using the explicit `.venv` paths documented in `AGENTS.md`. Keep dbt unit, data, and functional checks distinct.

## Test levels

1. **dbt unit tests**: exercise a SQL model's transformation logic with static input and expected-output rows. Define them under `unit_tests:` in a YAML file under `models/`, not under `tests/`.
2. **dbt data tests**: check materialized data invariants such as uniqueness, non-null values, and accepted values. Use generic tests in model YAML or singular SQL tests under `tests/`.
3. **Functional tests**: verify an end-to-end board scenario using the appropriate landing files and the `dev` Snowflake target. They complement unit and data tests; they are not another dbt unit-test syntax.

## TDD rules

- When a board item gives an applicable input/output example for a model, write a dbt unit-test case from that example before changing the model logic.
- Include every direct `ref()` or `source()` dependency as a `given` input. Use fixture columns and types that match the input model schema; do not make a test fail by supplying invalid rows.
- Run the specific unit test before the model change and inspect why it failed. A red result is valid only when dbt compiled the test and the actual output differs from the board's expected output. A YAML, fixture, missing-relation, connection, or compilation error is not a behavior failure.
- If the test passes before the planned model change, do not claim that the change was driven by a demonstrated red test. Find an applicable unmet board example or report that red was not observed.
- After the model change, rerun the same unit test and the relevant project tests. Do not edit the expected output merely to match the implementation.
- A model that reads files directly from a Snowflake stage without a mockable `ref()` or `source()` input may not be a suitable unit-test target. Keep the stage/file behavior in a functional test and state why a unit test was not applicable; do not claim it is covered by a unit test.

## Commands

- Parse the project and YAML: `.\.venv\Scripts\dbt.exe parse`
- Run one unit test before and after the model change: `.\.venv\Scripts\dbt.exe test --select <unit_test_name> --target dev`
- Run all unit tests: `.\.venv\Scripts\dbt.exe test --resource-type unit_test --target dev`
- Run the project's data tests: `.\.venv\Scripts\dbt.exe test --target dev`

Unit tests may require schemas for direct upstream relations in the `dev` target. If a prerequisite is missing, report that constraint; do not describe the resulting error as a failing business assertion or a passing test.