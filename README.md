# SpeechAct v2

SpeechAct v2 is a semantic governance framework for AI-assisted repositories.

It provides a reusable governance seed — a set of canonical files that any repository can copy in to establish consistent agent behavior, speech act traceability, and documentation standards.

## What is `canonical/`?

`canonical/governance-seed/` is the source of truth for governance files intended to be copied verbatim into other repositories. Each file is a **canonical authority** for exactly one concern:

| File | Authority |
|------|-----------|
| `AGENTS.md` | Agent operating rules |
| `SPEECHACT.md` | Speech act semantics |
| `WRITING.md` | Prose standards |
| `CONTEXT-MODEL.md` | Context inheritance model |
| `QUALITY-SEMANTICS.md` | Semantic validation rules |
| `SEMANTIC-TRACEABILITY.md` | Change traceability requirements |

Other documents must reference these authorities rather than redefine their concerns.

The seed also bundles the `speechact` agent skill at `skills/speechact/`. The skill is an execution aid, not an authority: it applies the operational model (five acts, Felicity Gate, handoff) and defers to the six files above.

## What is `tools/`?

`tools/` contains validation and packaging scripts that run locally or in CI. Scripts are intentionally lightweight — POSIX sh, no external dependencies.

| Script | Purpose |
|--------|---------|
| `check-docs-freshness.sh` | Verify required canonical files and the bundled skill are present and a freshness rule exists |
| `check-speechacts.sh` | Validate speech act records: required fields, enums, id format, summary length, unknown fields, unique ids, id matching the file name, resolvable `supersedes` |
| `check-canonical-sync.sh` | Verify root-level dogfood files match their canonical counterparts |
| `check-status.sh` | Validate `meta/status.yaml` and `meta/verifications/` (repository state; not packaged) |
| `package-release.sh` | Package the governance seed, the two validation scripts, and the license into a wrapped release archive |

The release gate is defined in `AGENTS.md`. This repository adds `check-canonical-sync.sh` and `check-status.sh` to it (see `ARCHITECTURE.md`), so run all four check scripts, and `sh tests/run-tests.sh` (validator fixtures), before tagging a release.

## Dogfood Pattern

This repository governs itself using the same governance seed it distributes. The six canonical authority files appear at two locations:

- `canonical/governance-seed/AGENTS.md` etc. — the authoritative source, distributed to other repos
- `AGENTS.md` etc. at the root — synchronized copies, demonstrating in-repo adoption

`check-canonical-sync.sh` enforces that these are identical. If you update a canonical file, copy it to the root (or vice versa) before committing.

## Tag-Based Releases

Releases are Git tags. No build artifacts are required for governance-seed releases.

To create a release:

1. Run validation: `sh tools/check-docs-freshness.sh && sh tools/check-speechacts.sh && sh tools/check-canonical-sync.sh && sh tools/check-status.sh && sh tests/run-tests.sh`
2. Update `CHANGELOG.md` with the release entry.
3. Tag the commit: `git tag -a <version> -m "Release <version>"`
4. Push the tag: `git push origin <version>`

GitHub Actions runs governance validation on every branch and tag push, and builds the release package on tags. See `.github/workflows/governance.yml`.

## Consuming the Governance Seed

See `canonical/governance-seed/HOW-TO.md` for step-by-step instructions covering both new repositories and existing repositories.

The short version:

1. Copy `governance-seed/` from a release package into your repo (as `.governance/` or inline at root). Release packages hold `governance-seed/`, `tools/`, and the top-level `README.md`, `CHANGELOG.md`, and `LICENSE`; copy only `governance-seed/`.
2. Record a `declaration` speech act in `speechacts/` capturing the adoption decision.
3. Reference canonical authority files from your project docs rather than duplicating their content.
4. Optionally copy the package's `tools/` scripts for local validation, and set `GOVERNANCE_ROOT` to the seed location.

See `examples/minimal-repo/` for a minimal reference implementation.

## License

SpeechAct v2 and the governance seed are licensed under the MIT License. See `LICENSE`.

## Repository Structure

```text
speechactv2/
  README.md                         this file
  LICENSE                           MIT license
  CHANGELOG.md                      version history
  ROADMAP.md                        planned milestones
  STATUS.md                         current phase, completion state, accepted commissives
  DECISIONS.md                      architectural decisions
  ARCHITECTURE.md                   system design and constraints
  AGENTS.md ... SEMANTIC-TRACEABILITY.md
                                    synchronized dogfood copies of the six authority files
  .github/workflows/governance.yml  governance validation and packaging (GitHub Actions)
  .gitlab-ci.yml                    legacy GitLab CI; does not run on GitHub
  .gitattributes                    keeps the CRLF test fixture unchanged

  canonical/governance-seed/        reusable governance files (copy into other repos)
    AGENTS.md                       agent operating rules
    SPEECHACT.md                    speech act semantics
    WRITING.md                      prose standards
    CONTEXT-MODEL.md                context inheritance model
    QUALITY-SEMANTICS.md            semantic validation rules
    SEMANTIC-TRACEABILITY.md        change traceability requirements
    governance/
      release-policy.md             how releases are created and validated
      drift-check.md                how to detect and correct semantic drift
    metadata/
      speechact-record.schema.json  JSON Schema for speech act records
    skills/speechact/               bundled agent skill (verbatim snapshot, not an authority)
    HOW-TO.md                       step-by-step adoption guide
    prompts/
      README.md                     prompt system concepts and runbook
      release.md                    AI agent prompt template for releases

  speechacts/                       this repository's own speech act records
  specs/speechact-v2.md             formal specification
  examples/minimal-repo/            reference implementation
  tests/
    run-tests.sh                    validator test runner
    fixtures/                       valid/ and invalid/ cases for check-speechacts.sh
    semantic/                       description of the semantic checks
  tools/                            validation and packaging scripts
  prompts/                          repository-operational prompts; archive/ holds completed ones
  meta/                             persistent session memory; status.yaml and verifications/ are machine-readable
```
