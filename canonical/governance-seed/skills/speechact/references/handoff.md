# Governance handoff

For a trivial task, a few sentences suffice. For major work, include the following headings, combining where useful. Use existing durable records if authorized; otherwise provide the handoff in the response. Do not fabricate owners, revisions, approvals, or promises.

- **Declaration (Intent & Authorization):** Objective, scope, acceptance criteria, repository intent, and authorization status—explicitly separating **Model Locution** (proposed/drafted changes) from **Principal Authorization** (`AUTHORIZED_BY_USER`, `LOCAL_SCOPE`, or `PROPOSAL_AWAITING_SIGN_OFF`).
- **Assertive (Verified State):** Actual changes, architecture understanding, affected files, evidence, exact validation commands and outcomes, and remaining unknowns.
- **Directive (Next Bounded Step):** Next bounded actions, required Felicity Gate checks, and proposed decisions.
- **Expressive (Risks & Drift):** Risks, infelicities detected (`Misinvocation`, `Misexecution`, `Abuse`), drift, constraints, compatibility implications, and deviations.
- **Commissive (Durable Obligations):** Documentation freshness rationale/updates, metadata and traceability updates, maintenance obligations, status (`complete`/`partial`/`blocked`/`unverified`), known owner or `unassigned`, and suggested next prompt.

State which obligations are completed, proposed, or outstanding. Explicitly distinguish code completion from verification. Include a reproducible next step and relevant paths. No mandatory extra status file if equivalent context already exists.
