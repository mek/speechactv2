# Selective repository templates

Use existing equivalents first. Replace prompts below with verified project-specific information; mark unknowns explicitly. Never write fictional decisions or results. Split into files only when justified.

## README.md
- Purpose, audience, and non-goals
- Prerequisites, build, test, and run commands
- Usage example and limitations
- Links to canonical architecture and contributor rules

## AGENTS.md
- Scope and canonical authority references
- Architectural boundaries and implementation expectations
- Build/test commands and required checks
- Documentation freshness rule (review and update in same change; explain no-change decisions)
- Prohibited actions, permission boundaries, and Felicity Gate escalation criteria
- Handoff and traceability requirements

## ARCHITECTURE.md
- Context, goals, and non-goals
- Components, interfaces, dependency direction, and data flow
- Constraints, invariants, and compatibility
- Known limitations and decision references

## ADR (one per material decision)
- Title, status (`proposed`/`accepted`/`superseded`), date if known
- Context and constraints
- Alternatives and tradeoffs
- Decision and principal authority (if accepted)
- Consequences, validation, and supersession links

## TESTING.md
- Test levels, fixtures, dependencies, and commands
- Required checks and acceptance criteria
- Known gaps and safe environment requirements

## CHANGELOG.md
- Unreleased: added, changed, fixed, removed, security (only relevant categories)
- Released entries supported by actual release evidence

## STATUS.md
- Current objective and status
- Verified results and commands
- Outstanding obligations, risks, and next action
- References to issues/decisions, if available

## SPEECHACT.md
- Scope and authority of governance
- Five operational speech acts and Direction-of-Fit execution matrix:
  - `Assertive` (`Words-to-World`): Read/inspect/test -> Auto-permitted within scope
  - `Directive` (`World-to-Words`): Plans/diffs/questions -> Advisory proposal
  - `Expressive` (`Null`): Risks/drift -> Informational only (no implied side effects)
  - `Commissive` (`World-to-Words`): Obligations/external comms -> Requires durable record or sign-off
  - `Declaration` (`Double`): File/infra/contract mutations -> Requires Felicity Gate (`Standing`, `Validity`, `Blast Radius`, `Attestation`)
- Canonical document map and conflict resolution
- Freshness, validation, and handoff requirements

## CONTEXT-MODEL.md / QUALITY-SEMANTICS.md / SEMANTIC-TRACEABILITY.md
When complexity warrants separate documents, define context scope and inheritance; observable quality gates and evidence; and links between intent, directives, changes, tests, docs, and obligations, respectively.

## docs/design/semantic-contract.md
For language/protocol/DSL projects: syntax or message format; meaning and invariants; examples and counterexamples; error behavior; compatibility; conformance tests.

## Other conditional artifacts
`WRITING.md`: technical and narrative conventions. `COMPATIBILITY.md`: supported versions, public guarantees, and migration policy. `ROADMAP.md`: goals and proposed milestones, not invented commitments. `SECURITY.md`: verified reporting channel and supported versions; leave unknown contacts unresolved. `CONTRIBUTING.md`: actual contribution and review process.
