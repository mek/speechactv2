# SpeechAct v2 Semantics

This file is the canonical authority for speech act semantics in repositories governed by SpeechAct v2.

## What Is a Speech Act?

A speech act is an **operational repository primitive**: a record that captures intent, commitment, or observation at a semantically significant moment. Speech acts are the primary unit of traceability between intent and release.

Speech acts are stored as YAML files in a `speechacts/` directory, named `sa-YYYY-MM-DD-NNN.yaml`.

## Speech Act Types

| Type | Semantics | When to Use |
|------|-----------|-------------|
| `declaration` | Changes repository state by being uttered | Establishing a policy, naming a release, designating a canonical file |
| `assertion` | Records a fact, belief, or observation | Documenting current state, confirming a property holds |
| `directive` | Issues an instruction for agents or contributors | Mandating a process, constraining future work |
| `commissive` | Commits to future work | Roadmap items, planned features, accepted obligations |
| `expressive` | Records intent, rationale, or sentiment | Explaining a decision, capturing why not how |

## Required Fields

Every speech act record must have:

| Field | Type | Description |
|-------|------|-------------|
| `id` | string | Unique identifier, format: `sa-YYYY-MM-DD-NNN` |
| `type` | enum | One of the five types above |
| `summary` | string | Human-readable summary (minimum 10 characters) |
| `status` | enum | One of: `draft`, `accepted`, `rejected`, `superseded` |

## Optional Fields

| Field | Type | Description |
|-------|------|-------------|
| `date` | date | ISO 8601 date the act was recorded |
| `author` | string | Who or what recorded the act |
| `supersedes` | string | ID of the speech act this replaces |
| `accepted_by` | string | Principal who authorized acceptance; set when `status` becomes `accepted` |
| `context` | string | Rationale or additional background |

## Lifecycle

```
draft → accepted
draft → rejected
accepted → superseded (by a new accepted act)
```

An act in `draft` status has no binding governance effect. An `accepted` act is binding on agents and contributors. A `superseded` act is no longer binding but must be preserved for traceability.

Acceptance is **Principal Authorization**: a human or body with standing to bind the repository accepts the act. A `draft` record is a **Model Locution**: something an agent proposed or drafted. An agent must not mark its own act `accepted` unless the principal has authorized that in the current task. Record the accepting principal in `accepted_by`.

## Operational Acts

A language model is a stateless locution generator. It evaluates local syntax and context, and holds no institutional standing, persistence, or liability. Every operation an agent performs is classified by its illocutionary force and **direction of fit**.

| Act | Direction of fit | Operations | Force in a session | Record type |
|-----|------------------|------------|--------------------|-------------|
| Assertive | Words-to-World | Read, inspect, test, report findings | Permitted within task scope | `assertion` |
| Directive | World-to-Words (advisory) | Plans, proposed diffs, clarifying questions | Proposal only; mutates nothing | `directive` |
| Expressive | Null | Risks, contradictions, drift, design tension | Informational; implies no side effect | `expressive` |
| Commissive | World-to-Words (binding) | Follow-ups, scheduled or external actions (send, schedule, notify) | Valid only with a durable record or human acceptance | `commissive` |
| Declaration | Double | Write, delete, commit, push, deploy, migrate | Requires the Felicity Gate | `declaration` |

A `directive` record binds only once its status is `accepted`; until then it is the advisory Directive above.

### Felicity Gate

A Declaration is felicitous only when all four preconditions hold:

| Precondition | Holds when |
|--------------|-----------|
| Standing | The action is within explicit user authorization and scoped repository rules |
| Locution Validity | The edit or command matches existing interfaces, schemas, and conventions |
| Blast Radius and Reversibility | Unrelated changes are isolated and a diff or rollback path exists |
| Principal Attestation | Protected contracts, public guarantees, external communications, and irreversible actions have explicit human sign-off |

A check that passes locally (a unit test, a schema match) does not establish felicity. The gate also covers context the check cannot see: a freeze, a compatibility guarantee, an accepted speech act.

### Infelicity Classes

| Class | Meaning | Handling |
|-------|---------|----------|
| Misinvocation | The act lacks standing or violates scope or out-of-band context (altered public contract, unrelated files touched, a freeze ignored) | Halt, wave off the Declaration, preserve state, escalate to the principal |
| Misexecution | The act is valid but fails schema, build, test, or dry-run validation, or relies on a stale command | Report the exact command and output; repair within scope or report uncertainty; never mask the failure |
| Abuse | The act is insincere: a claim of verification without command output, or a promise of future action without a durable mechanism | Treat the claim as unverified; remove the hollow commitment |

### Anti-Smuggling Rule

Prose must not imply a completed state change, a completed verification, or a future action. If a tool did not run, or no scheduler or record exists, the act did not occur. An obligation exists only as a `commissive` record, an issue, or another durable artifact.

## Example

```yaml
id: sa-2026-06-26-001
type: declaration
summary: Establish SpeechAct v2 governance seed as canonical governance package
status: accepted
date: 2026-06-26
author: bootstrap
context: Initial governance establishment for this repository.
```

## Schema

The full JSON Schema for speech act records is at `metadata/speechact-record.schema.json`.
