# AGENTS.md

- This project builds a dbt + Snowflake pipeline that consolidates the monthly sell-out files in `data/landing/` (see `README.md`).
- The GitHub Project "de-lab" (#12, owner lyeschalaldtr) is the single source of truth.
- Do not change anything that does not have an item on the board.
- Never take an architecture decision (loading, layering, materialization) without an ADR approved by me first.

## Board

- Tool: GitHub Projects.
- Repository: `lyeschalaldtr/lch-coding-agent-training`.
- Board: `de-lab` (project #12, owner `lyeschalaldtr`): https://github.com/users/lyeschalaldtr/projects/12
- Hierarchy: an issue labelled `epic` contains child issues labelled `task`; this board does not use a Feature level.
- States: To Do = `Todo`; In Progress = `In Progress`; Done = `Done`.
- Closing reference: the task's final commit and pull request description use `Closes #<number>`.

## Commands

Run these commands from the repository root in PowerShell. Use the repository virtual environment explicitly; do not rely on `PATH`.

- Install the SQLFluff dbt templater: `.\.venv\Scripts\python.exe -m pip install -r requirements-dev.txt`
- Parse the dbt project: `.\.venv\Scripts\dbt.exe parse`
- Run dbt unit tests: `.\.venv\Scripts\dbt.exe test --resource-type unit_test`
- Run dbt tests: `.\.venv\Scripts\dbt.exe test`
- Lint SQL with SQLFluff: `.\.venv\Scripts\sqlfluff.exe lint`
- Enable the Git pre-commit hook in this clone: `git config core.hooksPath .githooks`

## LESSONS

- 2026-12-02: dbt and SQLFluff are installed in `.venv` but are not on `PATH`; commands and hooks must invoke `.venv\Scripts\*.exe` explicitly.
- 2026-12-02: Bronze models read staged files directly and contain no business rules; verify them with data tests and a functional check of row counts per file, columns, and `METADATA$FILENAME`. Start dbt unit tests at downstream models that consume bronze through `ref()`.
- 2026-12-02: The pre-commit hook ran every dbt test, so it rejected the TDD commit that adds a red unit test alone. It now runs `dbt test --exclude test_type:unit`; unit tests run on every pull request instead. Never bypass the hook with `--no-verify`.
- 2026-12-02: The security hook inspects all tool text, pull request descriptions included: never quote a blocked option or file literally; describe it in other words.