---
applyTo: "**/*.sql"
description: dbt model naming, layer, and Snowflake SQL conventions.
---

# dbt and SQL conventions

- Name SQL files and model columns in lowercase `snake_case`.
- Name raw landing models `bronze_<source>_<subject>`; use the existing `bronze_fr_2025_01` model as the local example.
- Keep staged source values and file provenance in bronze as specified by the accepted loading ADR. Do not introduce another layer or materialization without an approved ADR and board item.
- Use dbt `source()` and `ref()` for relations managed by dbt. Keep stage and file-format references consistent with the relevant ADR.
- Write SQL keywords, built-in functions, and identifiers in lowercase. Indent nested SQL by four spaces, and use explicit `AS` for table and column aliases.
- Keep each select expression on its own line and place commas after expressions, not after the final expression.
- Configure and verify SQL with the repository `.sqlfluff` file; it uses the dbt templater and Snowflake dialect.