# Architecture Summary

## Repository Role

Dogfood + distribution repository for SpeechAct v2 governance framework.

## Core Pattern

```text
canonical/governance-seed/  →  authoritative source, distributed to other repos
Root AGENTS.md etc.         →  synchronized dogfood copies (check-canonical-sync.sh enforces)
```

## Directory Map

```text
canonical/governance-seed/   6 authority files + governance/ + metadata/ + prompts/ + skills/speechact/ (verbatim, not an authority)
tools/                       5 POSIX sh scripts: freshness, speechacts, sync, status, package (freshness + speechacts ship in the package)
specs/                       speechact-v2.md (Accepted)
examples/minimal-repo/       reference implementation with speech acts
tests/                       run-tests.sh + fixtures/{valid,invalid}/<case>/ for check-speechacts.sh; semantic/ describes checks
meta/                        persistent session memory; status.yaml + verifications/ are machine-readable (D-0013)
prompts/                     repo-operational prompts (session-closeout); archive/ holds completed bootstrap prompts
dist/                        packaged releases (gitignored)
```

## Six Canonical Authorities

| File | Owns |
|------|------|
| `AGENTS.md` | Agent behavior |
| `SPEECHACT.md` | Speech act semantics |
| `WRITING.md` | Prose standards |
| `CONTEXT-MODEL.md` | Context inheritance |
| `QUALITY-SEMANTICS.md` | Semantic validation |
| `SEMANTIC-TRACEABILITY.md` | Change traceability |

Each file exists at both `canonical/governance-seed/<FILE>` and `<FILE>` (root dogfood copy).

`SPEECHACT.md` owns the operational acts, Felicity Gate, infelicity classes, and anti-smuggling rule. Record types are unchanged (D-0007).

## Release Model

- Tags are the only official release boundary
- Tag format: `vMAJOR.MINOR.PATCH[-label]`
- Release gate defined once in `AGENTS.md` (2 shipped scripts + CHANGELOG + directives); this repo adds `check-canonical-sync.sh` (D-0010), `tests/run-tests.sh` (D-0011), and `tools/check-status.sh` (D-0013)
- Package: one wrapped directory with `governance-seed/`, `tools/` (2 scripts), README, CHANGELOG, LICENSE (D-0009)
- Adopters locate the seed via `GOVERNANCE_ROOT` (default `canonical/governance-seed`)
- CI enforces on every tag push and branch/MR

## Tooling Constraints

- POSIX sh only — no Bash-isms, no external dependencies
- No build system, no package manager
- Canonical files must be copy-safe (no repo-specific references)
