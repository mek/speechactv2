# Next Steps

## Immediate

No accepted commissive is open (`sa-003` to `sa-007` and `sa-009` done).

## Waiting on the principal

The one-line summary is `next_action` and `waiting_on` in `meta/status.yaml`.

- Push: `main` is ahead of `origin/main` by the session commits; nothing is pushed

## Before a release

- Settle the release version and tag. No tag exists locally or on the remote, yet `CHANGELOG.md` has a dated `v0.1.0-governance-seed` entry. Either tag a validated commit or correct the changelog.
- Promote `specs/speechact-v2.md` from Draft to Accepted via a speech act

## Roadmap

- v0.2.0 — Operational speech-act model and bundled skill (work done, unreleased)
- v0.3.0 — Full schema-based record validation (integrity checks already ship in v0.2.0)
- v0.4.0 — Governance drift detection (`check-drift.sh`)
- v1.0.0 — Stable API, migration guide
