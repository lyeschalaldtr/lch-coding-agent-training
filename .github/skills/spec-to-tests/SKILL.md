---
name: spec-to-tests
description: "Turn GitHub board examples into dbt unit tests before changing model SQL; use for spec-driven TDD on this data pipeline."
---

# Board specification to dbt unit tests

Use this workflow when a board item gives an example of expected model behavior. The board is the source of truth for expected values; do not infer them from the current SQL.

## Workflow

1. Read the issue, parent, acceptance criteria, and comments. Copy each applicable `given ... then ...` example into a small list of concrete input and expected-output cases.
2. Identify the model that owns the behavior. Read its SQL, contract, and direct `ref()`/`source()` dependencies. If the behavior is outside the model boundary, or the model reads a stage directly with no mockable relation input, explain why a unit test is not applicable and use the relevant functional check instead.
3. Add a `unit_tests:` entry in a YAML file under `models/` before changing the model SQL. Name the test for the behavior and use static `given` fixtures plus explicit `expect` rows. Supply every direct `ref()` or `source()` input and use columns and types valid for those inputs.
4. Run `dbt parse` to distinguish invalid YAML, missing references, and compilation errors from a behavior failure. Then run the specific test on `dev` with `dbt test --select <unit_test_name> --target dev`.
5. Inspect the result. Continue only when dbt compiled the fixture and the test fails because actual rows differ from the board's expected rows. If it fails because of invalid fixture data, a missing upstream relation, or a connection/compilation problem, repair or report that prerequisite and rerun; do not call it the red phase.
6. If the test passes before the model change, state that the red phase was not observed. Do not alter correct expected rows to force a failure; find an unmet applicable example or report the gap.
7. Change the model only after recording the red result. Rerun the same test and relevant tests after the change. Report the exact commands, outcomes, and any examples that could not be covered.

## YAML shape

Use the real model and input names, columns, and values from the board and schema. This illustrates the dbt structure only:

```yaml
version: 2

unit_tests:
  - name: net_bottles_subtracts_returns
    model: net_sales
    given:
      - input: ref('bronze_sales')
        format: dict
        rows:
          - { sold_bottles: 24, returned_bottles: 6 }
    expect:
      format: dict
      rows:
        - { bottles: 18 }
```

## Run and report

- One case: `.\.venv\Scripts\dbt.exe test --select <unit_test_name> --target dev`
- All unit tests: `.\.venv\Scripts\dbt.exe test --resource-type unit_test --target dev`
- Data tests: `.\.venv\Scripts\dbt.exe test --target dev`

Use the exact executable paths from `AGENTS.md`. Report whether the test failed on the expected row mismatch before the model edit and passed afterward. If the result cannot be observed, say so and do not claim the rule is covered.