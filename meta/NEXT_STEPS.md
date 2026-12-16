# Next Steps

## Immediate (accepted commissives)

1. `sa-005` — one release gate in `AGENTS.md`, referenced elsewhere
2. `sa-006` — validator fixtures, test runner, record-integrity checks (duplicate ids, id/filename, summary length, `supersedes`, unknown fields, quoted values, CRLF)
3. `sa-007` — low-priority audit findings; report skill-side gaps upstream

## Waiting on the principal

- Add an `accepted_by` field to the record schema? (acceptance evidence is currently a `context` sentence)
- Make `examples/minimal-repo` records generic?
- Check remote tags with `git ls-remote --tags origin`? (network)
- Archive or delete `bootstrap.md` and `bootstrap2.md`?
- Add status and date to `DECISIONS.md` entries?
- Whether `meta/README.md` should keep its generic boilerplate

## Before a release

- Settle the release version and tag (nothing is tagged locally)
- Promote `specs/speechact-v2.md` from Draft to Accepted via a speech act

## Roadmap

- v0.2.0 — Operational speech-act model and bundled skill (work done, unreleased)
- v0.3.0 — Schema-based record validation, including integrity checks from `sa-006`
- v0.4.0 — Governance drift detection (`check-drift.sh`)
- v1.0.0 — Stable API, migration guide
