---
applyTo: "**"
description: Working principles for the dbt and Snowflake lab.
---

# Working principles

- Keep changes small and limited to the active board item.
- Read the existing model, tests, project configuration, and relevant ADR before changing pipeline behavior.
- Do not choose or change loading, layering, or materialization strategies without an approved ADR.
- Use SQL and YAML conventions documented for this repository; do not add application frameworks or JavaScript tooling to this dbt project.
- Verify changes with the narrowest relevant dbt or SQLFluff check before widening validation.
- Preserve unrelated working-tree changes. Never reset, discard, or overwrite work that is not part of the active task.

## Delivery

Work on one board task at a time. Use a branch from up-to-date `main`, unless the task depends on an unmerged pull request; in that case, base the branch on that pull request's branch and explain the dependency in the pull request description.

Before opening a pull request, run the checks required by the task, write a Conventional Commit message containing `Closes #<number>`, push the branch, and include the issue reference in the pull request description. Do not merge unless explicitly asked.

## Lessons

When a user correction reveals a reusable failure mode, add one concise dated lesson here or in the relevant instruction file.