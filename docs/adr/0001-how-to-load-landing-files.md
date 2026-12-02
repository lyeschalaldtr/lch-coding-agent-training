# ADR 0001: How to load landing files into Snowflake

- Status: Accepted
- Date: 2026-12-02
- Deciders: Repository owner

## Context

The pipeline must make the files in `data/landing/` readable in a Snowflake bronze layer without changing their source values. The files come from France, the United Kingdom, the United States, and reference datasets. Their delimiters, headers, and other CSV conventions differ. Bronze data must retain the source filename so that a row can be traced back to its input file. Corrective versions must also be identifiable and replayable.

The initial implementation in PR #12 used a dbt seed for one French CSV and supplied its filename as a literal in a model. The repository owner reviewed the alternatives and selected option 3 below for the first file and as the direction for family-specific landing reads.

## Decision drivers

- Preserve source values and headers in bronze.
- Support each family's file format without applying one family's settings to another.
- Retain the source filename as load metadata.
- Handle new monthly files and corrective versions without adding one-off hard-coded models for every file.
- Make reruns predictable and observable.
- Keep the implementation and its operational requirements understandable for this project.

## Options

### Option 1: Load files as dbt seeds

Each CSV is discovered through dbt's seed paths, loaded with `dbt seed`, and then exposed through a bronze model. Seed settings can define the delimiter and column types; the model can append a filename value.

**Benefits**

- Small initial setup and a workflow contained in dbt.
- Seed loading, lineage, and downstream tests fit naturally into dbt commands.
- Explicit string column types can preserve raw textual values for small inputs.

**Consequences and risks**

- dbt treats each file as a seed resource. With monthly files and corrective versions, resource selection and loading scope need care; an unqualified seed run can load more files than intended.
- Delimiters and other parsing settings must be scoped by family or seed. A shared semicolon setting would misread UK or US files that use another format.
- Seeds do not provide the staged file's metadata filename as a row value. Adding it requires extra configuration or a model value tied to each file, which can lead to hard-coded filenames and per-file resources.
- Input data becomes part of the dbt seed workflow rather than a distinct ingestion boundary. This is straightforward for small, version-controlled fixtures, but less suitable as the number and volume of production files grow.
- Replacing a corrective version and ensuring old seed rows are not retained must be deliberately handled and tested.

### Option 2: Upload files to a Snowflake stage and load with `COPY INTO`

Files are uploaded to an internal Snowflake stage or made available through an external stage. Family-specific file formats describe delimiters, header handling, and quoting. A `COPY INTO` load creates bronze rows and captures the staged filename as metadata; dbt models can then consume the bronze tables.

**Benefits**

- Separates file ingestion from dbt transformations and better matches a landing-to-bronze boundary.
- A staged filename can be captured as load metadata instead of hard-coded into a per-file model.
- File formats can be configured per family, avoiding a shared delimiter assumption across FR, UK, US, and reference files.
- Snowflake's load history and staged-file metadata provide a basis for observing loads and designing replay behavior.
- Bulk loading scales more naturally as the monthly file set grows.

**Consequences and risks**

- An internal stage needs an upload step, such as `PUT` through an approved Snowflake client; an external stage needs object storage and a configured integration. Either choice adds credentials, permissions, and operational setup.
- The loader must decide how headers map to bronze columns, how each family's file format is maintained, and how malformed or changed files are reported.
- Replaying a corrected file requires an explicit policy for file identity, load history, and replacement of prior rows. A stage alone does not define that policy.
- dbt does not upload local files by itself; ingestion must be implemented in a documented script, external process, or another approved mechanism and coordinated with dbt.
- The repository needs a clear, repeatable way for developers and CI to access the staged files without exposing credentials.

### Option 3: Upload to an internal stage with `PUT` and select from it in dbt

Files are uploaded to a named internal stage with `PUT`. A dbt bronze model reads the staged CSV directly with `SELECT` from `@stage`, using a file format specific to each family and `METADATA$FILENAME` for provenance. The model maps positional fields such as `$1`, `$2`, and `$3` to the bronze column names and is materialized by dbt. This option does not run `COPY INTO` or create a separate pre-dbt loaded table.

**Benefits**

- Keeps the original files in Snowflake's stage and avoids a separate `COPY INTO` loading step.
- Makes the filename available from `METADATA$FILENAME` without a per-file literal in the model.
- Allows separate file formats for France, the UK, the US, and reference files.
- Keeps the parsing and bronze projection visible in dbt models, with dbt managing the materialized output and its tests.
- A repeated read of an unchanged set of staged files is non-append-only: it returns the same staged records rather than adding another copy to a landing table.

**Consequences and risks**

- `PUT` is still a client-side upload operation outside dbt. It needs a documented command or script, credentials, stage privileges, and a repeatable way for developers and CI to upload the correct files.
- Direct staged-file reads do not use `COPY INTO` load history. Snowflake therefore does not automatically record which files a dbt model has ingested or suppress an already-read file.
- The model must explicitly select the intended paths and versions. A new corrective filename such as `v2` can be read alongside `v1` unless the model filters to the latest version; replacing bytes at the same path changes the next model result.
- Reruns are stable only while the staged file set, file formats, and version-selection logic remain unchanged. The stage must retain the inputs needed for reproducible rebuilds, and overwrite/cleanup rules must be defined.
- CSV fields are exposed positionally, so the model must map each family's header to named columns. Header or layout changes require corresponding file-format or model changes.
- Each model execution reads and parses the staged files again. This avoids a separate ingestion table but can add query cost and couples model rebuilds to stage availability and contents.

## Comparison

| Concern | dbt seeds | Stage + `COPY INTO` | Internal stage + dbt `SELECT` |
| --- | --- | --- | --- |
| Initial setup | Low | Medium to high; upload or storage integration required | Medium; internal stage and client-side `PUT` required |
| Family-specific formats | Possible, but configuration must be scoped carefully | Natural fit through separate file formats | Natural fit through a file format per family |
| Source filename | Must be supplied by configuration/model logic | Available from staged-file metadata during load | Read from `METADATA$FILENAME` in the model |
| Bronze materialization | Seed tables plus dbt models | Loaded tables before downstream dbt models | dbt materializes the direct stage query; no `COPY INTO` table |
| Monthly file growth | More seed resources and selection/configuration to manage | Designed for recurring bulk file loads | Selection patterns and query cost grow with staged files |
| Corrective-file replay | Same seed can be reloaded, but choosing the latest among separate versions is explicit | Load history helps track copied files; replacement/force policy is still required | No load history; same staged set gives the same read, but version filtering and overwrite policy are explicit |
| Idempotence | Stable for an unchanged selected seed; multiple versions can still be combined incorrectly | Load history helps avoid reloading files; exact replay behavior depends on copy options and replacement policy | Read is not append-only; stable only while staged bytes, selected paths, and formats are unchanged |
| dbt integration | Direct | dbt consumes loaded bronze tables; upload/load is a separate step | Parsing and projection are dbt models; `PUT` remains a separate step |

## Decision

Option 3 is accepted: upload each source file to a named internal stage with `PUT`, then have dbt bronze models query staged files directly with the appropriate family-specific file format and `METADATA$FILENAME`. Do not use `COPY INTO` for this path. For the first French file, the dbt operation uploads to a fixed stage path with `OVERWRITE = TRUE`, and the bronze model selects only that file and materializes the result as a table.

## Consequences of the decision

- The upload requires a separate dbt `run-operation` using the local Snowflake client connection, and the role needs permission to create/use the internal stage and France file format.
- Repeating `PUT` with `OVERWRITE = TRUE` to the same stage path replaces that filename rather than appending another file. Rebuilding the table from that exact staged path is deterministic while the source bytes and file format stay unchanged.
- Direct stage reads do not use Snowflake `COPY INTO` load history. New corrective versions with different filenames must not be included together accidentally; selecting the latest version and defining replay cleanup remain explicit requirements for future multi-file work.
- Each source family must have its own file format and explicit positional-to-column mapping. This accepted decision does not authorize applying the France delimiter or mapping to UK, US, or reference files.
- The first implementation remains intentionally limited to the single French file in issue #11; additional families and version-selection rules require their own board items and tests.