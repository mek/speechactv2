# Declaration

You are preparing an official release of this repository.

# Context

Read the following files before acting:

1. `ARCHITECTURE.md` — understand release model and constraints
2. `CHANGELOG.md` — understand what is already released
3. `governance/release-policy.md` in the governance seed directory — understand the release process
4. `AGENTS.md` in the governance seed directory — understand your operating rules
5. `STATUS.md` — understand current completion state
6. `speechacts/` — review accepted speech acts relevant to this release

# Release Checklist

The validation scripts and the `GOVERNANCE_ROOT` setting are described in `HOW-TO.md`.

Before tagging, verify each item:

- [ ] The release gate in `AGENTS.md` ("Before Releasing") passes; report each script's result
- [ ] The `CHANGELOG.md` entry for this version carries today's date
- [ ] All accepted `directive` speech acts for this release scope are implemented or explicitly deferred
- [ ] `STATUS.md` reflects the current completion state

# Actions

1. Run the validation scripts named by the release gate and report results.
2. If validation fails, identify and fix each failure before proceeding.
3. Update `CHANGELOG.md` with the release entry if not already done.
4. Record a `declaration` speech act for the release:
   - `id`: next available `sa-YYYY-MM-DD-NNN`
   - `type`: declaration
   - `summary`: Release vX.Y.Z[-label]
   - `status`: accepted
   - `date`: today's date
5. Report the exact tag command to run. Do not create the tag yourself unless explicitly instructed.

# Constraints

- Do not tag if the release gate fails.
- Do not modify canonical files during a release unless a pre-release speech act authorizes the change.
- State explicitly if any item on the checklist cannot be verified.
