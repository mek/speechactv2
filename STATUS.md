# Status

Current position: `meta/status.yaml`. Latest verification: the highest id in `meta/verifications/`. Neither is restated here.

## Deliverable Completion

| Deliverable | Status |
|-------------|--------|
| `canonical/governance-seed/AGENTS.md` | Complete |
| `canonical/governance-seed/SPEECHACT.md` | Complete |
| `canonical/governance-seed/WRITING.md` | Complete |
| `canonical/governance-seed/CONTEXT-MODEL.md` | Complete |
| `canonical/governance-seed/QUALITY-SEMANTICS.md` | Complete |
| `canonical/governance-seed/SEMANTIC-TRACEABILITY.md` | Complete |
| `canonical/governance-seed/governance/release-policy.md` | Complete |
| `canonical/governance-seed/governance/drift-check.md` | Complete |
| `canonical/governance-seed/metadata/speechact-record.schema.json` | Complete |
| `canonical/governance-seed/prompts/release.md` | Complete |
| `tools/check-docs-freshness.sh` | Complete |
| `tools/check-speechacts.sh` | Complete |
| `tools/check-canonical-sync.sh` | Complete |
| `tests/run-tests.sh` and `tests/fixtures/` | Complete |
| `tools/check-status.sh`, `meta/status.yaml`, `meta/verifications/` | Complete (Unreleased) |
| `tools/package-release.sh` | Complete |
| Root-level dogfood copies | Complete |
| `canonical/governance-seed/skills/speechact/` | Complete (verbatim snapshot) |
| Operational speech-act model in canonical authorities | Complete (released in `v0.2.0`) |
| `specs/speechact-v2.md` | Draft (0.2.0) |
| `examples/minimal-repo/` | Complete |
| GitHub Actions governance workflow | `validate` and `package` jobs passed on the `v0.2.0` tag run (`vr-2026-12-16-005`) |
| `.gitlab-ci.yml` | Legacy; the repository moved to GitHub and it does not run |

## Commissives

Obligations from `commissive` speech acts. The record lifecycle has no fulfilled state, so completion is tracked here.

| Speech act | Obligation | Status |
|------------|-----------|--------|
| `sa-2026-12-16-003` | Replace the installed pre-0.2.0 skill with 0.2.0 | Done 2026-12-16: `~/.local/share/speechact` matches the source (`diff -r` clean); backup at `~/.local/share/speechact.pre-0.2.0` |
| `sa-2026-12-16-004` | Copy-safe seed and self-sufficient release package | Done 2026-12-16 (see `CHANGELOG.md` v0.2.0, D-0009) |
| `sa-2026-12-16-005` | One release gate referenced everywhere | Done 2026-12-16 (D-0010) |
| `sa-2026-12-16-006` | Validator fixtures and record-integrity checks | Done 2026-12-16 (D-0011) |
| `sa-2026-12-16-007` | Low-priority audit findings and upstream report | Done 2026-12-16 (warning text and filename splitting fixed under `sa-006`; upstream report delivered in the session, see `meta/KNOWN_ISSUES.md`) |
| `sa-2026-12-16-009` | Generic `examples/minimal-repo` | Done 2026-12-16 (two records moved to `speechacts/`, not deleted) |
| `sa-2026-12-16-011` | Release v0.2.0 after the CI branch pipeline passes | Done 2026-12-16: tag `v0.2.0` on `e74f31a`; CI passed on the commit and on the tag (`vr-2026-12-16-005`; D-0014, D-0015, `sa-2026-12-16-013`) |

## Validation

Run before any release:

```sh
sh tools/check-docs-freshness.sh
sh tools/check-speechacts.sh
sh tools/check-canonical-sync.sh
sh tools/check-status.sh
sh tests/run-tests.sh
```

## Next

See `ROADMAP.md` for upcoming milestones.
