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
| `status.yaml` | Machine-readable position: stage, state, next action, what it waits on | Every unit of work that changes it |
| `verifications/vr-*.yaml` | One file per verification run: command, result, what was not verified | Appended; never edited |

## Machine-Readable State

`status.yaml` and `verifications/` are read by tools and a viewer, and checked by `tools/check-status.sh` (D-0013). They are the single place for position and verification evidence. Other `meta/` files and `STATUS.md` point to them and do not restate them.

Values are line-based YAML. An unquoted value must not contain `: ` or ` #`; quote it if it does.

### `status.yaml` (`revision: 1`)

| Key | Value |
|-----|-------|
| `revision` | `1`; bumped when keys change |
| `updated` | `YYYY-MM-DD` |
| `stage` | Short text |
| `state` | `in_progress`, `implemented_awaiting_review`, `approved`, or `blocked` |
| `next_action` | Short text |
| `waiting_on` | Short text, or `none` |

All keys are required, and no others are allowed.

### `verifications/vr-YYYY-MM-DD-NNN.yaml`

| Key | Value |
|-----|-------|
| `id`, `date` | `vr-YYYY-MM-DD-NNN` (matches the file name), `YYYY-MM-DD` |
| `commit` | Revision the run applied to: a short hash, or `<hash>+uncommitted` |
| `platform` | Operating system, architecture, shell |
| `command` | The exact command |
| `result` | Terse counts |
| `outcome` | `pass` (every command exited 0), `fail`, or `partial` (not every command ran or passed) |
| `not_verified` | Required. What this run does not prove, separated by semicolons, or `none` |

- The latest verification is the record with the highest id. It is derived, never stored.
- `state` of `implemented_awaiting_review` or `approved` requires the latest `outcome` to be `pass`. `pass` does not mean everything is verified; `not_verified` lists what is not.
- Add a record when a commissive closes, before any tag or release, and when a new platform or CI run changes what is verified. Not on every commit. Do not write records for runs that were not observed.

### Where the rest of the state lives

| State | Source |
|-------|--------|
| Decisions and their status | `DECISIONS.md` (`Status:` and `Date:` lines) |
| Approvals | `speechacts/*.yaml` (`status`, `accepted_by`) |
| Open decisions | `speechacts/*.yaml` with `status: draft` |
| Obligations and whether they are done | `STATUS.md` |

## Session Workflow

Start: read `AGENTS.md`, `meta/ARCHITECTURE_SUMMARY.md`, `meta/CURRENT_STATE.md`, and `meta/SESSION.md`, then the accepted speech acts relevant to the task.

During: use `prompts/` and `canonical/governance-seed/skills/` to constrain the work. Do not rely on conversation memory.

End: run `prompts/session-closeout.md` after any meaningful change. It updates `status.yaml` and adds a verification record when the rule above applies.

## Rules

- Keep entries short and factual.
- Remove stale entries; record current truth, not history. History belongs in `CHANGELOG.md` and git.
- Mark each item as implemented, planned, experimental, or uncertain. Do not record planned work as implemented.
- Do not record a claim as verified without the command that verified it.
- Update `meta/` in the same unit of work as a change to repository state, architecture, or roadmap, or state why no update is needed.
