# Repository Memory

`meta/` is persistent working memory for AI-assisted sessions. It lets a new session resume from the repository instead of from conversation history.

It is not a canonical authority. It records current state only; governance rules live in the canonical files (`AGENTS.md` and the others it lists), and acceptance and obligations live in `speechacts/` and `STATUS.md`.

## Files

| File | Holds | Changes |
|------|-------|---------|
| `SESSION.md` | Branch, last completed work, current status, immediate next task | Every session |
| `CURRENT_STATE.md` | Implemented, stubbed, and not-started components; validation state | When state changes |
| `NEXT_STEPS.md` | Ordered work queue and pending principal decisions | When priorities change |
| `KNOWN_ISSUES.md` | Open problems and their planned fix or scope | When issues are found or resolved |
| `ARCHITECTURE_SUMMARY.md` | Dense architecture overview, loaded at session start | When architecture changes |

## Session Workflow

Start: read `AGENTS.md`, `meta/ARCHITECTURE_SUMMARY.md`, `meta/CURRENT_STATE.md`, and `meta/SESSION.md`, then the accepted speech acts relevant to the task.

During: use `prompts/` and `canonical/governance-seed/skills/` to constrain the work. Do not rely on conversation memory.

End: run `prompts/session-closeout.md` after any meaningful change.

## Rules

- Keep entries short and factual.
- Remove stale entries; record current truth, not history. History belongs in `CHANGELOG.md` and git.
- Mark each item as implemented, planned, experimental, or uncertain. Do not record planned work as implemented.
- Do not record a claim as verified without the command that verified it.
- Update `meta/` in the same unit of work as a change to repository state, architecture, or roadmap, or state why no update is needed.
