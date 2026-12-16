# Known Issues

## Tools

### check-speechacts.sh is line-based, not a YAML parser

It reads top-level `key: value` lines. Multi-line scalars, flow mappings, and anchors are not interpreted. `date` format is not validated. Scope: v0.3.0.

### LICENSE is checked only at packaging

`check-docs-freshness.sh` no longer checks `LICENSE`; `package-release.sh` does (D-0009). A missing license is caught at release, not on every branch.

### Verification records are hand-written

`check-status.sh` validates their shape, not their truth: it does not check that `commit` exists or that `result` matches a real run. An unobserved run must not be recorded (`meta/README.md`).

## Skill

### Bundled skill can drift from its external source

`canonical/governance-seed/skills/speechact/` is a verbatim copy. No check compares it to the source; `check-docs-freshness.sh` only confirms it is present (D-0008).

Fix: re-copy when the source changes and note the version in `CHANGELOG.md`.

### Skill-side gaps (reported to the principal; fix belongs in the skill source)

- The skill has no notion of `speechacts/`, `sa-YYYY-MM-DD-NNN` ids, or the draft/accepted lifecycle.
- `policy-guardrail.schema.json` is a policy instance, not a JSON Schema.
- `guardrail.rego` has no rule for DIRECTIVE, EXPRESSIVE, or COMMISSIVE, so they are denied although the policy auto-executes the first two. Its sandbox rule skips the dry-run and rollback checks the policy lists, and its production rule checks only that a signature is non-empty, although the policy requires a cryptographic one.
- Read only; `opa` is not installed, so the Rego was not executed.

## Releases

### The v0.2.0 package carries the old release-policy wording

The tagged v0.2.0 package still says GitLab CI in `governance/release-policy.md`. The fix (D-0016) ships in the next release.

### The v0.2.0 tag is not signed

The tag is annotated and pushed, but not cryptographically signed. `v0.1.0-governance-seed` was never tagged and is not tagged retroactively (D-0014).

## Docs

### Freshness check is shallow

`check-docs-freshness.sh` passes if the word "freshness" appears anywhere under the seed.

### Parts of the GitHub CI are untested

The `validate` and `package` jobs passed on the `v0.2.0` tag run (`vr-2026-12-16-005`). The workflow was not linted with `actionlint`. The GitLab SAST and secret-detection jobs have no equivalent, and GitHub secret scanning is a repository setting that was not checked.
