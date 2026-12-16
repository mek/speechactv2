# Known Issues

## Tools

### check-speechacts.sh is line-based, not a YAML parser

It reads top-level `key: value` lines. Multi-line scalars, flow mappings, and anchors are not interpreted. `date` format is not validated. Scope: v0.3.0.

### LICENSE is checked only at packaging

`check-docs-freshness.sh` no longer checks `LICENSE`; `package-release.sh` does (D-0009). A missing license is caught at release, not on every branch.

## Skill

### Bundled skill can drift from its external source

`canonical/governance-seed/skills/speechact/` is a verbatim copy. No check compares it to the source; `check-docs-freshness.sh` only confirms it is present (D-0008).

Fix: re-copy when the source changes and note the version in `CHANGELOG.md`.

### Skill-side gaps (reported to the principal; fix belongs in the skill source)

- The skill has no notion of `speechacts/`, `sa-YYYY-MM-DD-NNN` ids, or the draft/accepted lifecycle.
- `policy-guardrail.schema.json` is a policy instance, not a JSON Schema.
- `guardrail.rego` has no rule for DIRECTIVE, EXPRESSIVE, or COMMISSIVE, so they are denied although the policy auto-executes the first two. Its sandbox rule skips the dry-run and rollback checks the policy lists, and its production rule checks only that a signature is non-empty, although the policy requires a cryptographic one.
- Read only; `opa` is not installed, so the Rego was not executed.

## Records and Examples

### Acceptance has no structured evidence

The schema has only `author`. Who accepted a record, and when, is a sentence in `context`. Needs a principal decision.

### Example records describe this repository

`examples/minimal-repo/speechacts/` holds two `accepted` records about this repo, and its README says one record. They are scanned as real records. No accepted commissive covers this; needs a decision.

## Releases

### Release state is unverified

`CHANGELOG.md` has a dated entry for `v0.1.0-governance-seed`, but `git tag -l` is empty locally. The remote was not checked.

Fix: check the remote tags (needs network authorization), then either tag or correct the changelog.

## Spec

### specs/speechact-v2.md is Draft

Not yet accepted via a speech act.

## Docs

### Freshness check is shallow

`check-docs-freshness.sh` passes if the word "freshness" appears anywhere under the seed.

### CI changes are untested

`.gitlab-ci.yml` was edited (branch and tag pipelines only, test runner added) but no pipeline was run.
