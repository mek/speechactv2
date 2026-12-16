# Minimal Repo Example

This directory demonstrates the minimum structure for a repository governed by SpeechAct v2. The names, dates, and wording in it are illustrative.

## What This Shows

- A `speechacts/` directory containing one speech act record
- Correct `sa-YYYY-MM-DD-NNN.yaml` naming, the required fields, and `accepted_by` on an accepted act

## Adopting the Governance Seed

1. Copy `governance-seed/` from a release package into your repo, as `.governance/` (see `HOW-TO.md` in the seed for placement and the optional validation scripts).
2. Create a `speechacts/` directory.
3. Record your initial governance declaration as `sa-YYYY-MM-DD-001.yaml`.
4. Reference the canonical authority files from your project docs (do not copy their content).

## Validation

From the repository root, run:

```sh
sh tools/check-speechacts.sh examples/minimal-repo
```

Without arguments the script scans `speechacts/`, `examples/`, and `metadata/records/`, so this record is also checked in a default run.
