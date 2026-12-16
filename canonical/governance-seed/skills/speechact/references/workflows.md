# Workflows

Apply the common lifecycle in `SKILL.md` to each mode. Respect each mode's **Illocutionary Ceiling**, scale effort to risk, and read only relevant sections.

## Bootstrap
**Ceiling:** `LOCAL DECLARATION` (within requested target directory)
Establish purpose, users, non-goals, language/runtime, build/test strategy, architecture boundaries, interfaces, dependencies, and governance sensitivity. Ask for only essential unresolved decisions. Inventory any existing files before writing; never overwrite them blindly. Create the smallest useful project structure, README, agent rules, and relevant architecture/testing/decision records. Use templates selectively. Record assumptions as provisional. Establish a reproducible smoke test where feasible. Deliver an initial handoff; do not invent working features or test results.

## Feature
**Ceiling:** `LOCAL DECLARATION` (escalate `Protected Contract Declarations`)
Identify the requested behavior and acceptance examples, affected interfaces, and compatibility obligations. Inspect existing patterns and tests. Choose the smallest compatible implementation; add focused tests including relevant edge cases. Update usage, architecture, decisions, and changelog when affected. Validate and hand off. If a feature requires changing a protected contract, fail the Felicity Gate (`Standing`), present the decision as a proposed locution, and await authorization before changing it.

## Repair
**Ceiling:** `LOCAL DECLARATION`
Capture symptoms, reproduction, expected behavior, and impact. Distinguish hypothesis from confirmed cause. Add a failing regression test where feasible, then fix the cause rather than masking it. Verify regression and adjacent behavior; if reproduction is impossible, report uncertainty (`Misexecution` / unverified). Do not disable tests to obtain success. Record user-visible fixes in existing change history.

## Investigate
**Ceiling:** `ASSERTIVE + EXPRESSIVE` (Read-only; zero `Declarations`)
Establish the question, evidence sources, and limits. Trace behavior, compare hypotheses, and identify contradictory observations. Report findings with paths and confidence; propose next diagnostic or repair steps (`Directives`) without modifying files or state.

## Audit
**Ceiling:** `ASSERTIVE + EXPRESSIVE` (Read-only; zero `Declarations`)
Apply `audit.md`. Report missing, partial, stale, conflicting, unverified, and not-applicable responsibilities with evidence and prioritized remediation. A missing filename alone is not a finding. Separate audit findings (`Assertives` / `Expressives`) from authorization to repair.

## Refactor
**Ceiling:** `LOCAL DECLARATION` (preserve external contracts)
Declare preserved behavior and boundaries. Establish baseline tests and observable contracts. Make incremental changes, keep interfaces stable, verify equivalence, and update architecture if structure changes. Report any unavoidable behavior change separately; do not smuggle features into refactors.

## Migrate
**Ceiling:** `STAGED DECLARATION` (requires dry-run, rollback plan, and principal sign-off)
Identify old/new contracts, versions, consumers, data, and operational dependencies. Define compatibility window, staged transition, validation, and rollback or recovery plan. Test on safe fixtures or ephemeral sandboxes first. Do not execute irreversible changes without explicit principal attestation. Document the transition and remaining obligations.

## Review
**Ceiling:** `ASSERTIVE + EXPRESSIVE` (Read-only; zero `Declarations`)
Compare proposed changes with intent, architecture, tests, security, and docs. Prioritize concrete findings by impact, cite paths/lines where available, and distinguish defects from preferences. State review limits and missing validation. Do not claim approval authority (`Declaration`) unless explicitly granted.

## Document
**Ceiling:** `LOCAL DECLARATION` (documentation artifacts only)
Identify audience, canonical location, and actual behavior. Verify examples and commands when safe and possible. Mark unknown or historical material; do not fabricate architecture or historical release entries. Preserve existing voice and conventions; reconcile contradictions with the relevant authority. Do not change code unless authorized.

## Retrospective
**Ceiling:** `ASSERTIVE + COMMISSIVE` (no retroactive history rewriting)
Establish a factual timeline and impact using available evidence. Separate observed causes from contributing hypotheses. Avoid blame and invented timestamps. Propose corrective actions with validation criteria and owners only if known. Record accepted obligations in an authorized durable location; proposals (`Directives`) are not commitments (`Commissives`).

## Handoff
**Ceiling:** `ASSERTIVE + COMMISSIVE`
Read existing status, outstanding tasks, decisions, and working tree. Reconcile actual state with prior claims. Record objective, completed work, evidence, unresolved risks, next bounded step, and relevant file paths. Never assert that another agent ran checks without evidence (`Abuse / Insincerity`). Resume from verified state, not from a prior agent's confidence.
