# Known Issues

## Tools

### check-speechacts.sh is a grep-based check

Observed with fixtures: it accepts duplicate ids, id/filename mismatch, a one-character summary, a dangling `supersedes`, and unknown fields. It wrongly rejects quoted values (`status: "accepted"`) and CRLF line endings. Its loop splits on spaces in paths. Its no-records warning mentions only `examples/` and `metadata/records/`.

Scope: `sa-006` (integrity checks and fixtures) and v0.3.0.

### Release gate is stated inconsistently

README, CI, and `HOW-TO.md` use three scripts; `AGENTS.md`, `release-policy.md`, `drift-check.md`, and `prompts/release.md` use two, omitting `check-canonical-sync.sh`.

Scope: `sa-005`.

### LICENSE is checked only at packaging

`check-docs-freshness.sh` no longer checks `LICENSE`; `package-release.sh` does (D-0009). A missing license is caught at release, not on every branch.

## Skill

### Bundled skill can drift from its external source

`canonical/governance-seed/skills/speechact/` is a verbatim copy. No check compares it to the source; `check-docs-freshness.sh` only confirms it is present (D-0008).

Fix: re-copy when the source changes and note the version in `CHANGELOG.md`.

### Skill-side gaps (report upstream, `sa-007`)

- The skill has no notion of `speechacts/`, `sa-YYYY-MM-DD-NNN` ids, or the draft/accepted lifecycle.
- `policy-guardrail.schema.json` is a policy instance, not a JSON Schema. `guardrail.rego` denies DIRECTIVE, EXPRESSIVE, and COMMISSIVE by default although the policy auto-executes the first two, and it allows sandbox Declarations without the dry-run and rollback the policy requires. Read only; `opa` was not run.

## Records and Examples

### Acceptance has no structured evidence

The schema has only `author`. Who accepted a record, and when, is a sentence in `context`. Needs a principal decision.

### Example records describe this repository

`examples/minimal-repo/speechacts/` holds two `accepted` records about this repo, and its README says one record. They are scanned as real records. `sa-007`.

## Releases

### Release state is unverified

`CHANGELOG.md` has a dated entry for `v0.1.0-governance-seed`, but `git tag -l` is empty locally. The remote was not checked.

Fix: check the remote tags (needs network authorization), then either tag or correct the changelog.

## Spec

### specs/speechact-v2.md is Draft

Not yet accepted via a speech act.

## Tests

### tests/fixtures/ and tests/semantic/ are stubs

No executable tests exist beyond the `tools/` scripts, and the validators themselves are untested. `sa-006`.

## Docs

### Stale or foreign material

- `bootstrap.md` and `bootstrap2.md` at the root are completed one-shot prompts, absent from the README tree and the ARCHITECTURE directory table.
- `meta/README.md` is generic boilerplate (mentions parsers and runtimes).
- README structure tree omits `meta/`, `prompts/`, `bootstrap*.md`, and `LICENSE`.
- CI `validate:governance` runs twice on a branch with an open merge request.
