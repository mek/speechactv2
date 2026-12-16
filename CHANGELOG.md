# Changelog

## Unreleased

### Changed
- `governance/release-policy.md` no longer names GitLab CI or a job: the repository's CI should run the release gate on every tag push, and a tag whose run fails is not an official release. Its example tag commands use `<version>` instead of the never-tagged `v0.1.0-governance-seed` (D-0016).
- `specs/speechact-v2.md` moves from Draft to Accepted (`sa-2026-12-16-015`); the version stays 0.2.0.

### Removed
- `.gitlab-ci.yml`. CI runs on GitHub Actions (D-0015, D-0016).

## [v0.2.0] — 2026-12-16

### Added
- GitHub Actions workflow `.github/workflows/governance.yml`: the gate runs in `alpine:latest` on branch and tag pushes, and tags also build and upload the release package. Decision D-0015 and the accepted `sa-2026-12-16-012`; the `validate` job passed on its first run.
- Decision D-0014 (release as v0.2.0, v0.1.0 never tagged, spec stays Draft) and the accepted commissive `sa-2026-12-16-011` for the remaining release steps.
- Machine-readable project state for this repository: `meta/status.yaml`, one `meta/verifications/vr-*.yaml` per verification run with a required `not_verified` field, `tools/check-status.sh`, and 22 fixtures under `tests/fixtures/status/`. The contract is in `meta/README.md` (D-0013, `sa-2026-12-16-010`).
- Optional `accepted_by` field on speech act records (schema, checker, `SPEECHACT.md`, spec, fixtures); the accepted records of 2026-12-16 are backfilled (D-0012, `sa-2026-12-16-008`).
- `DECISIONS.md` entries carry a status and date.
- `check-speechacts.sh` record integrity checks: minimum summary length, unknown fields, unique ids, id matching the file name, resolvable `supersedes`. It accepts quoted values and CRLF line endings and takes directories as arguments.
- `tests/run-tests.sh` and fixtures under `tests/fixtures/` (D-0011); `.gitattributes` keeps the CRLF fixture unchanged.
- Bundled `speechact` skill (v0.2.0) at `canonical/governance-seed/skills/speechact/`, including optional policy-as-code assets.
- `SPEECHACT.md`: Operational Acts section covering direction of fit, the Felicity Gate, infelicity classes, and the anti-smuggling rule.
- `AGENTS.md`: Authority and Precedence and Felicity Gate sections.
- `SEMANTIC-TRACEABILITY.md`: Locution and Authorization and Handoff sections.
- `check-docs-freshness.sh` verifies the bundled skill is present.
- Speech acts `sa-2026-12-16-001` and `sa-2026-12-16-002`; decisions D-0007 and D-0008.
- MIT License metadata for the repository and governance seed.

### Changed
- CI moved from GitLab to GitHub; `.gitlab-ci.yml` is legacy and no longer runs. `README.md`, `ARCHITECTURE.md`, and `STATUS.md` name the new workflow.
- The README release steps use a `<version>` placeholder instead of the `v0.1.0-governance-seed` tag.
- `STATUS.md`, `meta/CURRENT_STATE.md`, and `meta/SESSION.md` point to `meta/status.yaml` and the latest verification instead of restating position, counts, and CI state; the CI row no longer claims "Active". `prompts/session-closeout.md` updates the new files.
- `tests/run-tests.sh` runs a second suite for `check-status.sh`; the release gate, CI, and `package-release.sh` include `check-status.sh`.
- `examples/minimal-repo` holds one generic adoption record and a README that matches it. The two earlier records, which are this repository's own accepted declarations, moved unchanged to `speechacts/` (`sa-2026-12-16-009`).
- `bootstrap.md` and `bootstrap2.md` moved to `prompts/archive/` as completed historical prompts.
- README structure tree lists every top-level path and the dogfood copies; `meta/README.md` rewritten for this repository.
- CI creates branch and tag pipelines only, so a branch with an open merge request no longer runs twice.
- `package-release.sh`, CI, and this repository's release gate also run `tests/run-tests.sh`.
- Spec invariant 2, `tests/semantic/README.md`, and the roadmap describe the checks the script performs; v0.3.0 keeps full schema validation only.
- Release gate defined once in `AGENTS.md`; `release-policy.md`, `drift-check.md`, `prompts/release.md`, the spec, and the README reference it. This repository's extension (`check-canonical-sync.sh`) is declared in `ARCHITECTURE.md` (D-0010).
- Release package layout: one wrapped directory holding `governance-seed/`, `tools/` (two validation scripts), and `README.md`, `CHANGELOG.md`, `LICENSE`. The archive directory no longer carries a `tmp-` prefix (D-0009).
- `check-docs-freshness.sh` reads the seed location from `GOVERNANCE_ROOT`; the `LICENSE` check moved to `package-release.sh`.
- Seed files no longer name this repository's paths or wording (`CONTEXT-MODEL.md`, `SPEECHACT.md` example, `prompts/release.md`, `prompts/README.md`); `HOW-TO.md` and the spec describe the package layout.
- `SPEECHACT.md` lifecycle: `accepted` is Principal Authorization; `draft` is a model locution.
- `QUALITY-SEMANTICS.md`: felicity and evidence checks and related defects.
- `CONTEXT-MODEL.md`: trust boundary for repository content and command output.
- `governance/drift-check.md`: finding classification.
- `HOW-TO.md`: skill installation and update steps.
- `specs/speechact-v2.md` moves to 0.2.0 (Draft) with an Operational Acts section.
- Roadmap renumbered: schema validation is v0.3.0 and drift detection is v0.4.0.

## [v0.1.0-governance-seed] — 2026-06-26

Never tagged; superseded by v0.2.0 (D-0014).

### Added
- Canonical governance-seed package with six authority files: `AGENTS.md`, `SPEECHACT.md`, `WRITING.md`, `CONTEXT-MODEL.md`, `QUALITY-SEMANTICS.md`, `SEMANTIC-TRACEABILITY.md`
- Governance sub-documents: `governance/release-policy.md`, `governance/drift-check.md`
- Speech act record JSON Schema: `metadata/speechact-record.schema.json`
- Release prompt template: `prompts/release.md`
- Validation tools: `check-docs-freshness.sh`, `check-speechacts.sh`, `package-release.sh`
- Formal specification: `specs/speechact-v2.md`
- Minimal example repository: `examples/minimal-repo/`
- GitLab CI governance validation stage
- Root documentation: `README.md`, `ARCHITECTURE.md`, `ROADMAP.md`, `STATUS.md`, `DECISIONS.md`
