# Next Steps

## Immediate

One accepted commissive is open: `sa-2026-12-16-011` (release v0.2.0). `sa-003` to `sa-007` and `sa-009` are done.

## Waiting on the principal

The one-line summary is `next_action` and `waiting_on` in `meta/status.yaml`.

- Push: `main` is ahead of `origin/main` by the session commits; nothing is pushed

## Before a release

- Release v0.2.0 (D-0014, `sa-2026-12-16-011`, accepted): date the changelog entry (the GitHub Actions run on `main` passed, `vr-2026-12-16-003`), record the release declaration and a verification record, then tag. Push and tag each need your authorization.
- Later, not a release blocker: promote `specs/speechact-v2.md` from Draft to Accepted via a speech act

## Roadmap

- v0.2.0 — Operational speech-act model and bundled skill (work done, unreleased)
- v0.3.0 — Full schema-based record validation (integrity checks already ship in v0.2.0)
- v0.4.0 — Governance drift detection (`check-drift.sh`)
- v1.0.0 — Stable API, migration guide
