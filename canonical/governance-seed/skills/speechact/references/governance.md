# Governance model

Operational work changes code, tests, or documentation. Governance preserves intent, architecture, context, authority, and traceability. Neither substitutes for the other.

Use one canonical authority per concern, with references elsewhere. Existing conventions take precedence over suggested filenames. Keep governance proportional; avoid creating documents merely to satisfy a checklist.

## Responsibilities

Baseline for a maintained software repository: discoverable purpose and usage (`README`), applicable agent rules (`AGENTS` or equivalent), a build/test procedure, and enough design context to maintain boundaries. Small projects may combine these. Existing repositories may lack some responsibilities; report gaps and do not invent policy.

Conditional responsibilities: architecture/design (`ARCHITECTURE` or design docs); accepted decisions (`ADRs` or `DECISIONS`); release/change history (`CHANGELOG` or release notes); current work (`STATUS` or issue tracker); roadmap; writing conventions; compatibility/version policy; contribution and security policy; operational runbooks; license if distribution requires it; semantic contracts for languages, DSLs, and protocols; governance (`SPEECHACT`); context inheritance (`CONTEXT-MODEL`); validation semantics (`QUALITY-SEMANTICS`); traceability (`SEMANTIC-TRACEABILITY`). Determine necessity by project scope, lifecycle, consumers, and risks, not filename count.

## Authority and context

Read root and applicable nested instructions. Identify the canonical artifact for each affected concern. Observe code and tests to establish actual behavior; policy documents establish intended constraints, not proof of implementation. A discrepancy is drift, not automatic permission to change either side. Escalate material conflicts and preserve evidence. Decisions require an authorized decision maker; record proposed decisions as proposed. Never infer a license or ownership from silence.

Like a pitch-tracking sensor that sees 3D strike-zone geometry without seeing a balk or a bounced ball, an LLM evaluates local token syntax without automatic awareness of out-of-band repository state. A locally valid patch or passing unit test does not override global governance constraints, frozen contracts, or missing human authorization.

## Doctrine of infelicities (failure classification)

When an act, claim, or check fails governance preconditions, classify and handle it explicitly rather than improvising workarounds:

- **Misinvocation (`Standing` / `Scope` / `Context Misfire`):** Attempting a `Declaration` without authority or when out-of-band preconditions invalidate the act—such as altering a public contract during a bug fix, modifying files outside scope, touching unrelated dirty worktree changes, or acting on a locally valid check that violates a broader freeze or invariant. *Action: Halt execution, wave off the Declaration, preserve state, and escalate to the human principal.*
- **Misexecution (`Flaw` / `Hitch`):** A `Declaration` or `Directive` fails schema, build, test, or dry-run validation, or relies on a stale documented command. *Action: Report exact command and stderr evidence; repair within scope or report uncertainty. Never mask failures or disable tests.*
- **Abuse (`Insincerity` / `Anti-smuggling`):** An `Assertive` claims verification without command output, prose implies an unexecuted side effect, or a `Commissive` promises ongoing monitoring/follow-up without a durable artifact or deterministic scheduler. *Action: Treat unbacked claims as unverified and strip hollow commitments.*

## Documentation freshness

Any meaningful change to behavior, architecture, commands, interfaces, semantics, testing strategy, supported features, or agent workflows triggers review of relevant documentation. Update affected artifacts in the same unit of work. If none needs updates, state the rationale. Preserve historical decisions and released change records; use superseding decisions or unreleased entries rather than rewriting history. Do not manufacture historical entries.

## Traceability and quality

Link objective to acceptance criteria, implementation, validation, documentation, and remaining obligations. Separate **Model Locution** (what was proposed or drafted) from **Principal Authorization** (who approved or committed it). Use existing issue IDs, paths, and revision identifiers when available. Report exact checks and actual results. Keep metadata minimal; avoid duplicating issue trackers. Never store secrets, raw private conversations, or hidden reasoning in durable records.

## Writing

Technical writing: concise, direct, precise, and practical. Narrative writing: thoughtful and readable, with wit only when appropriate. Follow existing `WRITING.md` or equivalent when present. Avoid imposing a house style on an established project.
