# Current State

## Phase

See `meta/status.yaml`. Released as `v0.2.0` (annotated tag on `e74f31a`, 2026-12-16; D-0014). `v0.1.0-governance-seed` was never tagged. See `CHANGELOG.md`.

## Implemented

| Component | Status |
|-----------|--------|
| `canonical/governance-seed/` — 6 authority files incl. operational acts, Felicity Gate, infelicity classes | Complete (released in `v0.2.0`) |
| `canonical/governance-seed/skills/speechact/` — bundled skill 0.2.0 (verbatim) | Complete |
| `canonical/governance-seed/governance/`, `HOW-TO.md`, `metadata/`, `prompts/` | Complete; text is copy-safe |
| Root dogfood copies (6 authority files) | Complete, synced |
| `tools/check-docs-freshness.sh` (reads `GOVERNANCE_ROOT`) | Complete |
| `tools/check-speechacts.sh` — enums, id format, summary length, unknown fields, unique ids, id/filename, `supersedes`; takes directory arguments | Complete |
| `tests/run-tests.sh` + `tests/fixtures/` (speechacts and status suites) | Complete; part of this repo's release gate |
| `tools/check-status.sh`, `meta/status.yaml`, `meta/verifications/` | Complete; part of this repo's release gate (D-0013) |
| `tools/check-canonical-sync.sh` | Complete |
| `tools/package-release.sh` — wrapped package: `governance-seed/`, `tools/` (2 scripts), README, CHANGELOG, LICENSE | Complete |
| `examples/minimal-repo/` + 1 generic record | Complete |
| `.github/workflows/governance.yml` (validate in alpine + package on tags) | `validate` and `package` passed on the `v0.2.0` tag run (`vr-2026-12-16-005`; D-0015) |
| `.gitlab-ci.yml` | Legacy, inactive on GitHub |
| Root docs, `meta/`, `prompts/session-closeout.md`, `prompts/archive/`, `.gitignore` (ignores `dist/`) | Complete |
| `specs/speechact-v2.md` | Draft (0.2.0) |

## Accepted Commissives

Tracked in `STATUS.md`. `sa-003` to `sa-007` and `sa-009` done. None open.

## Not Started / Stub

| Component | Notes |
|-----------|-------|
| Schema-based record validation | v0.3.0 |
| Drift detection (`check-drift.sh`) | v0.4.0 |

## Validation State

See the latest record in `meta/verifications/`. Counts are not restated here.
