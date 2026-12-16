# Architecture

## Core Design

SpeechAct v2 treats a repository as a **semantic system**: a collection of files whose meaning, intent, and change history must be explicitly managed and traceable.

The repository has two roles:

1. **Dogfood** — it governs itself using the same governance seed it distributes.
2. **Distribution** — it publishes `canonical/governance-seed/` as a reusable package for other repositories.

## Directory Responsibilities

| Directory | Responsibility |
|-----------|---------------|
| `canonical/governance-seed/` | Authoritative governance files for distribution, including the bundled `skills/speechact/` agent skill |
| `tools/` | Validation and packaging scripts (POSIX sh, no external dependencies) |
| `specs/` | Formal specification of the SpeechAct v2 model |
| `examples/` | Reference implementations showing correct usage |
| `tests/` | Semantic validation tests and test fixtures |
| `prompts/` | Repo-operational prompt templates (not distributed with the governance seed); `prompts/archive/` holds completed historical prompts |
| `meta/` | Persistent session memory: architecture summary, current state, known issues, next steps; plus machine-readable state (`status.yaml`, `verifications/`) |

Root documents (`README.md`, `ARCHITECTURE.md`, `DECISIONS.md`, etc.) govern this repository specifically and are not distributed as part of the governance seed.

## Canonical Authority Pattern

Each governance concern is owned by exactly one file in `canonical/governance-seed/`. Other documents reference these authorities; they do not redefine their concerns. See `canonical/governance-seed/AGENTS.md` for the complete list.

Canonical files must be **copy-safe**: they contain no repository-specific references and function correctly when copied verbatim into any repository.

## Bundled Skill

`canonical/governance-seed/skills/speechact/` is a verbatim snapshot of the `speechact` agent skill, copied from its external source and shipped with every release. It is an execution aid, not a canonical authority: it owns no governance concern and defers to the six authority files (D-0006, D-0008). Update it by re-copying from the source, never by editing it in place.

## Prompt System

Prompts exist at two locations with intentionally different scopes:

- **`canonical/governance-seed/prompts/`** — distributable templates that ship with the governance seed. Copy-safe. Applicable to any adopting repository.
- **`prompts/`** (repository root) — operational prompts specific to speechactv2. Reference local paths (`meta/`, `tools/`, etc.) and are not distributed.

See `canonical/governance-seed/prompts/README.md` for the full conceptual model and criteria. See `prompts/README.md` for the speechactv2-specific inventory and runbook.

## Release Model

- Releases are Git tags in the format `vMAJOR.MINOR.PATCH[-label]`.
- Tags are the only official release boundary.
- No build artifacts are required for governance-seed releases. `package-release.sh` builds an optional archive with one top-level directory containing `governance-seed/`, `tools/`, `README.md`, `CHANGELOG.md`, and `LICENSE` (D-0009).
- GitHub Actions (`.github/workflows/governance.yml`) runs governance validation on every branch and tag push and builds the release package on tags (D-0015). A tag whose run fails is not an official release.
- See `canonical/governance-seed/governance/release-policy.md` for the full release process.

## Tooling Constraints

- Scripts must be POSIX sh. No Bash-specific syntax, no Python, no Node.
- No package managers or lock files.
- No build systems.
- External dependencies are forbidden in `tools/`.

## Invariants

- `canonical/governance-seed/` must always pass `check-docs-freshness.sh`.
- The governance seed must ship the bundled skill, and the skill must contain no repository-specific references.
- All speech act records must pass `check-speechacts.sh`.
- `meta/status.yaml` and `meta/verifications/` must pass `check-status.sh`. They are repository state, not part of the governance seed.
- No canonical authority file may redefine a concern owned by another canonical authority file.
- Tags must correspond to a `CHANGELOG.md` entry.
- The release gate for this repository is the seed's gate (`AGENTS.md`, "Before Releasing") plus `check-canonical-sync.sh` (D-0006) `tests/run-tests.sh` (D-0011), and `tools/check-status.sh` (D-0013). CI and `package-release.sh` run all of them.
- Files in `canonical/governance-seed/` describe locations by role, never by this repository's paths or name.
