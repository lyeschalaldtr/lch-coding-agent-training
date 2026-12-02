---
name: explore-source
description: "Read-only procedure to inspect source CSV, control, and reference file formats before defining dbt and Snowflake loading."
---

# Explore source files

Use this skill before defining how a source file will be parsed or loaded into bronze. Explore the exact file and file type in scope; never assume another distributor, month, correction version, sidecar, or reference table has the same format.

## Boundaries

- Read source files only. Do not edit, rename, copy, move, or delete files under `data/landing/`.
- Never inspect `.env`, `profiles.yml`, credentials, or anything under `trainer/`.
- Do not upload files or create or change Snowflake objects. Do not run `PUT`, `COPY INTO`, DDL, or DML as part of exploration.
- A Snowflake sample is optional and read-only: use `SELECT` from an already available stage and file format only when access is authorized. If the file is not staged or the existing format is unknown, report that rather than creating one.
- Treat delimiter, encoding, header, quoting, and control-file settings as unknown until observed for the exact file type. A match in one family is not evidence for another.

## Procedure

1. Identify the exact path and file type. Record distributor or reference table, month, filename, version, and extension. List files only in the relevant `data/landing/` family; do not silently select a correction version as the latest.
2. Inspect the bytes without changing the file. Record byte size, byte-order mark, line endings, and whether decoding succeeds with a stated candidate encoding. A successful UTF-8 decode of ASCII-only content does not distinguish UTF-8 from other ASCII-compatible encodings.
3. Determine the container before parsing records. For CSV, test plausible delimiters (`;`, `,`, tab, and `|`), quote and escape characters, and header presence. `csv.Sniffer` can suggest a dialect, but verify it by parsing a bounded sample and checking the header and field counts. For non-CSV sidecars, identify the format first and use its structured parser (for example JSON); do not force it through a CSV parser.
4. Inspect the header and a small sample, normally no more than five records. Redact customer or other sensitive values. Record column names, field counts, quoted delimiters or embedded newlines, and any repeated header rows.
5. Check for anomalies without changing the source: inconsistent field counts, blank or duplicate headers, unexpected encodings or BOMs, blank lines, malformed quoting, whitespace, null markers, date/decimal conventions, leading-zero identifiers, and duplicate records. For large files, stream a count or consistency check rather than printing the full file.
6. If an authorized, already-staged sample is available, compare a small read-only Snowflake `SELECT` with the local observations. Record the stage path and existing file format used. Keep local observations separate from Snowflake observations and hypotheses.
7. Propose only settings to validate, not changes to Snowflake: file type, encoding, field delimiter, header handling, quote/escape behavior, and record delimiter. State which observations support each proposal and what remains uncertain.

## Report

Return a concise report with these sections:

- **Fichier observé**: exact path, family, month/version, size, and container type.
- **Observations**: encoding evidence, BOM/newlines, delimiter, header, quoting, sample shape, and anomalies.
- **Hypothèses**: interpretations not proven by the bytes or parse.
- **Snowflake**: sample and existing format observed, or why this could not be checked.
- **Réglages à valider**: candidate file-format options with evidence; do not present them as applied.
- **Non vérifié**: missing samples, inaccessible staging, ambiguous encoding, and other limits.
- **Modifications**: state explicitly that no source or Snowflake object was changed.

## Sample observations in this repository

These are examples from individual files, not defaults for their whole family:

- The sampled France sales CSV has a UTF-8 BOM, semicolon delimiter, double-quote quoting, and seven header fields.
- The sampled UK sales CSV and its control-total CSV are both comma-delimited but have different headers and meanings.
- The sampled US sales CSV is comma-delimited; its `.ctl` companion is JSON with `bottles` and `amount` fields, not another CSV.
- The sampled reference files are comma-delimited CSVs, but distributors, SKU mappings, FX rates, and monthly SKU snapshots have different schemas and must be inspected separately.