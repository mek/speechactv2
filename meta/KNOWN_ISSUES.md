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

### No release tag exists

`git tag -l` is empty and `git ls-remote --tags origin` returned nothing (checked 2026-12-16), but `CHANGELOG.md` has a dated `[v0.1.0-governance-seed]` entry. The remote `main` was at `c435a57`; later commits are local only.

Decided in D-0014: v0.1.0 is not tagged retroactively; the changelog and roadmap say it was never tagged. The v0.2.0 tag is pending (`sa-2026-12-16-011`).

## Spec

### specs/speechact-v2.md is Draft

Not yet accepted via a speech act.

## Docs

### Freshness check is shallow

`check-docs-freshness.sh` passes if the word "freshness" appears anywhere under the seed.

### Parts of the GitHub CI are untested

The `validate` job passed on a branch push (`vr-2026-12-16-003`). The `package` job runs only on tags and has never run on a GitHub runner; it was exercised locally on macOS only. The workflow was not linted with `actionlint`. The GitLab SAST and secret-detection jobs have no equivalent, and GitHub secret scanning is a repository setting that was not checked. `.gitlab-ci.yml` is legacy and untested.
