# AGENTS.md

- This project builds a dbt + Snowflake pipeline that consolidates the monthly sell-out files in `data/landing/` (see `README.md`).
- The GitHub Project "de-lab" (#12, owner lyeschalaldtr) is the single source of truth.
- Do not change anything that does not have an item on the board.
- Never take an architecture decision (loading, layering, materialization) without an ADR approved by me first.

## Commands

Run these commands from the repository root in PowerShell. Use the repository virtual environment explicitly; do not rely on `PATH`.

- Install the SQLFluff dbt templater: `.\.venv\Scripts\python.exe -m pip install -r requirements-dev.txt`
- Parse the dbt project: `.\.venv\Scripts\dbt.exe parse`
- Run dbt tests: `.\.venv\Scripts\dbt.exe test`
- Lint SQL with SQLFluff: `.\.venv\Scripts\sqlfluff.exe lint`
- Enable the Git pre-commit hook in this clone: `git config core.hooksPath .githooks`

## LESSONS

- 2026-12-02: dbt and SQLFluff are installed in `.venv` but are not on `PATH`; commands and hooks must invoke `.venv\Scripts\*.exe` explicitly.