# Roadmap

## v0.1.0-governance-seed — 2026-06-26 (never tagged; superseded by v0.2.0)

Establish the canonical governance seed package.

- Canonical authority files (AGENTS, SPEECHACT, WRITING, CONTEXT-MODEL, QUALITY-SEMANTICS, SEMANTIC-TRACEABILITY)
- Governance sub-documents (release policy, drift check)
- Speech act record schema
- Validation tools (shell scripts)
- GitLab CI governance validation
- Formal specification (speechact-v2.md)

## v0.2.0 — Operational Speech-Act Model — 2026-12-16 (current)

Align the governance seed with the `speechact` skill v0.2.0.

- Five operational acts with direction of fit, Felicity Gate, infelicity classes, and anti-smuggling rule in the canonical authorities
- Bundled `speechact` skill
- Handoff and finding-classification requirements
- Record integrity checks in `check-speechacts.sh` and validator fixtures and tests (`tests/run-tests.sh`)

## v0.3.0 — Schema Validation (next)

Extend `check-speechacts.sh` toward full validation of speech act records against `speechact-record.schema.json`. Enum, id format, summary length, unknown-field, uniqueness, and `supersedes` checks already ship in v0.2.0.

- Use a minimal POSIX-compatible YAML parser or lint approach
- Validate `date` format and value types
- Cover any remaining schema keyword with fixtures

## v0.4.0 — Governance Drift Detection

Automate detection of semantic drift between accepted speech acts and the current repository state.

- `check-drift.sh` comparing accepted directives against implementation
- Integration into CI drift-check stage

## v1.0.0 — Stable API

Stabilize the governance seed API:

- Freeze canonical file names and required fields
- Publish versioned releases of the governance seed package
- Provide migration guide from pre-1.0 usage
