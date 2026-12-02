---
name: adr
description: Record and supersede durable architecture decisions for the dbt and Snowflake pipeline.
---

# Architecture Decision Records

An ADR records why a durable technical choice was made. Use one for decisions about ingestion, file formats, layers, materialization, replay behavior, or other cross-cutting pipeline choices. Follow `AGENTS.md`: do not implement an unapproved architecture decision.

## Create an ADR

1. Read the board item, the relevant pipeline code, and existing ADRs. Identify the problem, constraints, and alternatives before proposing a solution.
2. Choose the next `NNNN` number in `docs/adr/`, ignoring `0000-template.md`. Use a short lowercase, hyphenated title in the filename.
3. Copy `docs/adr/0000-template.md` to `docs/adr/<NNNN>-<title>.md`.
4. Fill in the status, date, deciders, context, decision, and consequences. Include benefits, accepted trade-offs, and alternatives explicitly not chosen.
5. Mark a new decision `Proposed` until the repository owner approves it; only then mark it `Accepted` and implement it.
6. Link the ADR from the pull request. If the change does not introduce an architectural decision, say so in the pull request template.

## Supersede an ADR

Create a new ADR rather than rewriting the old decision. Set the old ADR's status to `Superseded`, link it to the new ADR, and preserve its original context and decision.