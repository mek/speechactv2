# Decisions

Each entry states its status (`proposed` or `accepted`) and date. Dates for D-0001 to D-0006 are the dates of the commits that introduced them.

## D-0001: SpeechAct v2 is spec-first

Status: accepted. Date: 2026-06-26.

The governance framework is defined through specifications and canonical documents before any tooling is built. Implementation must conform to the spec, not drive it.

## D-0002: Tags are the only official release boundary

Status: accepted. Date: 2026-06-26.

GitLab releases and CI artifacts may be added later, but the Git tag is the authoritative record of a release. This keeps the release process portable across hosting platforms and independent of CI availability.

## D-0003: Shell scripts over heavy tooling

Status: accepted. Date: 2026-06-26.

Validation tools are POSIX sh scripts with no external dependencies. This ensures the tools run in any environment that can execute shell (including minimal CI images like `alpine:latest`) without a package install step.

## D-0004: Canonical files must be copy-safe

Status: accepted. Date: 2026-06-26.

Files in `canonical/governance-seed/` must contain no references to this repository's name, URL, or structure. They are designed to be copied verbatim into any repository and remain correct.

## D-0005: Each concern has exactly one canonical authority

Status: accepted. Date: 2026-06-26.

Each governance concern (agent behavior, speech act semantics, writing standards, etc.) is owned by exactly one file. Other documents reference canonical authorities; they do not redefine concerns. This prevents governance drift from duplicated, potentially contradictory rules.

## D-0006: Root-level governance files are synchronized dogfood copies

Status: accepted. Date: 2026-06-26.

The six canonical authority files (`AGENTS.md`, `SPEECHACT.md`, `WRITING.md`, `CONTEXT-MODEL.md`, `QUALITY-SEMANTICS.md`, `SEMANTIC-TRACEABILITY.md`) appear at the repository root as exact copies of their counterparts in `canonical/governance-seed/`. `check-canonical-sync.sh` enforces they remain identical. This demonstrates in-repo adoption of the governance seed while keeping `canonical/` as the single authoritative source.

## D-0007: Record types are kept and mapped to the five operational acts

Status: accepted. Date: 2026-12-16.

The speechact skill classifies agent operations as Assertive, Directive, Expressive, Commissive, and Declaration, each with a direction of fit. Speech act records keep their existing `type` values (`assertion`, `directive`, `expressive`, `commissive`, `declaration`). Renaming `assertion` would break the schema, `check-speechacts.sh`, and existing records for no semantic gain. `SPEECHACT.md` maps each act to its record type.

The skill treats a Directive as advisory, while an accepted `directive` record is binding. These agree once acceptance is understood as Principal Authorization: a `draft` record is a model locution, and acceptance is what binds.

## D-0008: The speechact skill is bundled verbatim in the seed and is not an authority

Status: accepted. Date: 2026-12-16.

The skill lives at `canonical/governance-seed/skills/speechact/` and ships with each release. Its source of truth is external; the bundled copy is a verbatim snapshot and is refreshed by copying, not edited in place. The skill is an execution aid. It does not own a governance concern, and where it differs from a canonical authority file, the canonical file governs (`AGENTS.md`). Because the source is external, no automated check can detect drift between the two copies; `check-docs-freshness.sh` verifies only that the bundle is present.

## D-0009: Release packages are wrapped, ship validation scripts beside the seed, and locate the seed by `GOVERNANCE_ROOT`

Status: accepted. Date: 2026-12-16.

A release package has one top-level directory named for the release. It holds `governance-seed/` (the files adopters copy), `tools/` (only `check-docs-freshness.sh` and `check-speechacts.sh`), and the repository's `README.md`, `CHANGELOG.md`, and `LICENSE`. Adopters copy `governance-seed/` and nothing else, so the package's top-level files cannot overwrite their own. The MIT license notice ships with every package, and `package-release.sh` refuses to build without it.

The scripts stay outside the seed so the seed keeps no repository-layout assumptions and no dogfood sync rule beyond D-0006. `check-docs-freshness.sh` reads the seed location from `GOVERNANCE_ROOT`, defaulting to this repository's `canonical/governance-seed`. The `LICENSE` presence check moved from `check-docs-freshness.sh` to `package-release.sh`, because an adopter's license is the adopter's decision.

Seed files describe locations by role ("the governance seed directory"), not by this repository's paths (D-0004).

## D-0010: The release gate is defined once in `AGENTS.md`; repository-specific checks extend it

Status: accepted. Date: 2026-12-16.

`AGENTS.md` ("Before Releasing") is the only place that defines the release gate. The seed gate names the two scripts that ship in release packages and allows further repository-defined validation. `check-canonical-sync.sh` is not shipped, because it checks this repository's dogfood copies (D-0006, D-0009), so it is declared in `ARCHITECTURE.md` as this repository's extension. Other documents reference the gate and do not restate its items.

## D-0011: Validator fixtures are directories, and the validator tests are part of this repository's release gate

Status: accepted. Date: 2026-12-16.

`tests/run-tests.sh` runs `check-speechacts.sh` against one fixture directory per case: `valid/<case>/` must pass, and `invalid/<case>/` must fail with the message in its `EXPECT` file. `check-speechacts.sh` accepts directories as arguments so a case can be checked alone, and it defaults to this repository's record directories. The runner is part of this repository's release gate beside `check-canonical-sync.sh` (D-0010); it is not shipped, because adopters have no need to test the validator. The suite was checked by mutating the script and confirming every mutant fails a test.

## D-0012: Speech act records carry an optional `accepted_by` field

Status: accepted. Date: 2026-12-16.

Acceptance is Principal Authorization (`SPEECHACT.md`), and until now the authorizer appeared only as a sentence in `context`. The `accepted_by` field names the principal and is optional. Requiring it for every `accepted` record would force a backfill of the 2026-06 records, where the accepting principal would have to be assumed. The accepted records of 2026-12-16 were backfilled because their `context` already names the principal. `check-speechacts.sh` rejects an empty `accepted_by`.

## D-0013: Project state is machine-readable as line-based records, for this repository only

Status: accepted. Date: 2026-12-16.

A viewer needs state without parsing prose, so `meta/status.yaml` holds the position (stage, state, next action, what it waits on) and each verification run is a file `meta/verifications/vr-YYYY-MM-DD-NNN.yaml` with the command, the result, and a required `not_verified` field. The records are line-based YAML read by POSIX sh, like speech act records, because a JSON file cannot be validated under D-0003 (no Python, no package installs, `alpine:latest` in CI). Verification records are append-only and the latest is the highest id, so "latest" is derived and cannot drift. Decisions, approvals, and open decisions stay in `DECISIONS.md` and `speechacts/`; an open decision is a `draft` speech act.

`tools/check-status.sh` validates the records and rejects a state of `implemented_awaiting_review` or `approved` unless the latest verification passed. It joins this repository's release gate beside `check-canonical-sync.sh` and `tests/run-tests.sh` (D-0010, D-0011). Neither the records nor the checker is shipped in the release package, and the governance seed is unchanged. Shipping the idea to adopters would need an owning authority (D-0005) and a separate decision.

## D-0014: Release as v0.2.0; v0.1.0 was never tagged; the spec stays Draft

Status: accepted. Date: 2026-12-16.

The next release tag is `v0.2.0`, without a label, matching the roadmap heading, the spec version (0.2.0), and the bundled skill (0.2.0). The package name already carries `governance-seed`. The unreleased work changes the package layout, adds the `GOVERNANCE_ROOT` setting, and bundles the skill, which is a minor bump before 1.0.

`v0.1.0-governance-seed` was never tagged locally or on the remote, and the commit that matches its dated entry cannot pass today's release gate. It is not tagged retroactively. Tags are immutable (`release-policy.md`), so no claim is made about a state nobody validated as a release. The changelog and roadmap entries stay and say it was never tagged.

`specs/speechact-v2.md` is released as Draft, and the changelog says so. Promoting it to Accepted is a later speech act, not a release blocker. The tag is created only after the branch pipeline passes on the pushed `main`; the remaining steps are in `sa-2026-12-16-011`, accepted by the principal.

## D-0015: CI runs on GitHub Actions

Status: accepted. Date: 2026-12-16.

The repository moved from GitLab to GitHub, where `.gitlab-ci.yml` does not run. `.github/workflows/governance.yml` is now the CI definition, and the release boundary stays the Git tag. The workflow runs on branch and tag pushes only, not pull request events, so a branch with an open pull request does not run twice (the earlier GitLab choice). Its `validate` job runs the five gate commands inside `alpine:latest` through `docker run`. A container job is not used, because JavaScript actions need a glibc runtime. Its `package` job runs on tags after `validate` and uploads `dist/` for 30 days. Actions are pinned by commit SHA and the token has `contents: read`.

Not carried over: the GitLab SAST and secret-detection templates have no equivalent in this workflow. Secret scanning on GitHub is a repository setting whose state is not verified. `.gitlab-ci.yml` stays in the tree, inactive, until the principal decides to remove it. The release steps in D-0014 and `sa-2026-12-16-011` apply with "branch pipeline" meaning the GitHub Actions run.

## D-0016: Remove the GitLab CI file and make the release policy host-neutral

Status: accepted. Date: 2026-12-16.

CI runs on GitHub Actions (D-0015), so `.gitlab-ci.yml` is removed. Its SAST and secret-detection jobs are not replaced, as D-0015 already noted.

`canonical/governance-seed/governance/release-policy.md` named GitLab CI and a job called `validate:governance`. It now says the repository's CI should run the release gate on every tag push, and that a tag whose run fails is not an official release. Its example tag commands used `v0.1.0-governance-seed`, which was never tagged (D-0014), so they use `<version>`. The seed ships in the release package, so the change reaches adopters in the next release; the v0.2.0 package still contains the old wording.

