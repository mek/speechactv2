# Session

## Branch

`main` (local; not pushed)

## Last Completed Work

- `sa-009` done: `examples/minimal-repo` is generic; the two repo-specific records moved to `speechacts/` unchanged (uncommitted).
- Decisions applied: optional `accepted_by` on records (`sa-008`, D-0012); status and date on every `DECISIONS.md` entry; `sa-009` recorded as a draft. Remote tags checked: none exist.
- `sa-007` done: README tree, `meta/README.md`, CI duplicate pipelines, `bootstrap*.md` archived to `prompts/archive/`. Commit `6539169`.
- `sa-006` done: record integrity checks, fixtures, `tests/run-tests.sh` (D-0011). Commit `8691898`.
- `sa-005` done: release gate defined once in `AGENTS.md` (D-0010). Commit `216e5bf`.
- `sa-004` done: copy-safe seed, wrapped release package, `GOVERNANCE_ROOT` (D-0009). Commit `90181e8`.
- `sa-003` done: installed skill replaced (`~/.local/share/speechact`, shared by four client symlinks; backup `~/.local/share/speechact.pre-0.2.0`).
- Skill alignment and bundling (`sa-001`, `sa-002`; D-0007, D-0008). Commit `90181e8`.

## Current Status

Session commits `90181e8` to `e715dd8` are local; `origin/main` is at `c435a57`. The `sa-009` change is uncommitted. Nothing is tagged or pushed. Validation passes: freshness, speechacts (13 records), canonical sync, tests (17). Not run: GitLab CI, BusyBox/alpine.

## Immediate Next Task

Commit the `sa-009` change. Then see `meta/NEXT_STEPS.md`: decide the release version, tag, and push.
