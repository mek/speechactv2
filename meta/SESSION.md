# Session

## Branch

`main` (in sync with `origin/main`)

## Last Completed Work

- CI moved to GitHub Actions: `.github/workflows/governance.yml`, D-0015, `sa-012` (accepted). The `validate` job passed on push (`vr-003`).
- Released `v0.2.0`: annotated tag on `e74f31a` pushed; CI passed on the commit and the tag (`vr-005`). `sa-011` done; `sa-013` is the release declaration.
- Machine-readable state: `meta/status.yaml`, `meta/verifications/`, `tools/check-status.sh`, 22 status fixtures (`sa-010`, D-0013). Uncommitted.
- `sa-009` done: `examples/minimal-repo` is generic; the two repo-specific records moved to `speechacts/` unchanged (`574db28`).
- Decisions applied: optional `accepted_by` on records (`sa-008`, D-0012); status and date on every `DECISIONS.md` entry; `sa-009` recorded as a draft. Remote tags checked: none exist.
- `sa-007` done: README tree, `meta/README.md`, CI duplicate pipelines, `bootstrap*.md` archived to `prompts/archive/`. Commit `f2d3d81`.
- `sa-006` done: record integrity checks, fixtures, `tests/run-tests.sh` (D-0011). Commit `36a35e9`.
- `sa-005` done: release gate defined once in `AGENTS.md` (D-0010). Commit `b38efc2`.
- `sa-004` done: copy-safe seed, wrapped release package, `GOVERNANCE_ROOT` (D-0009). Commit `dfc84f5`.
- `sa-003` done: installed skill replaced (`~/.local/share/speechact`, shared by four client symlinks; backup `~/.local/share/speechact.pre-0.2.0`).
- Skill alignment and bundling (`sa-001`, `sa-002`; D-0007, D-0008). Commit `dfc84f5`.

## Current Status

Position: `meta/status.yaml`. Latest verification: `meta/verifications/`. `v0.2.0` is tagged and pushed; see Last Completed Work.

## Immediate Next Task

See `next_action` in `meta/status.yaml`, then `meta/NEXT_STEPS.md`.
