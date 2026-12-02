---
applyTo: "**"
description: GitHub Project discipline for the dbt lab.
---

# Project management

The GitHub Project is the source of truth for work state. The repository is a dbt and Snowflake lab; do not change files without a matching board item.

## Work item lifecycle

1. Read the issue, its parent, acceptance criteria, and relevant comments before editing.
2. Set the issue to `In Progress` when work begins.
3. Keep each change scoped to one issue and one commit.
4. Run the relevant local checks, then push a branch and open a pull request that includes `Closes #<number>`.
5. Leave the issue in progress until its pull request is merged. Record concrete progress as an issue comment when useful.

Tasks must be self-contained: include the behavior, constraints, and acceptance criteria needed to implement them without relying on a plan file or conversation history.

## Commits

Use Conventional Commits (`feat`, `fix`, `refactor`, `test`, `docs`, or `chore`). The commit that completes a task includes `Closes #<number>` so GitHub closes the issue only when the change reaches the default branch.

Do not create a commit, pull request, or board item for work that is not authorized by an existing issue or an explicit user request.