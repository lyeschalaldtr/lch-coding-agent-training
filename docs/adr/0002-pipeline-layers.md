# ADR 0002: Pipeline Transformation Layers

- **Status:** Accepted
- **Date:** 2026-12-02
- **Deciders:** Repository owner

## Context

ADR 0001 keeps bronze source-faithful. The pipeline needs a testable path from heterogeneous raw files to conformed data, dimensions, and the two contract tables.

## Decision

Adopt **bronze -> silver -> gold**: bronze remains unchanged; silver has one `ref()`-based staging model per source to normalize dates and amounts, separate declared `TOTAL` values, deduplicate UK sales, and make `RET` values negative, followed by a `ref()`-based model that combines sources and applies dated code mapping; gold has date and historized-product dimensions plus the two contract tables, all reading upstream models through `ref()`.

## Consequences

### Positive

- Silver unit tests can mock bronze `ref()` inputs, and gold unit tests can mock silver `ref()` inputs; source rules, conformance, and contract shaping have clear boundaries.
- Rebuilding bronze and its `ref()` dependents propagates corrected inputs; preserve `source_filename` through silver, while corrective-version selection remains an explicit separate policy.
- The layers clarify source-to-contract lineage, at the cost of additional models and dependency hops.

### Explicitly not doing

- **Transform in bronze:** Rejected because it violates ADR 0001's raw, source-faithful boundary.
- **Transform directly in gold contract models:** Rejected because it mixes source conventions with contract shaping and duplicates logic.

## Superseded by

_(none, current)_