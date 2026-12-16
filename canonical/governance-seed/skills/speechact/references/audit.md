# Repository audit

**Illocutionary Ceiling:** `ASSERTIVE + EXPRESSIVE` (Default read-only). Inventory tracked and relevant untracked project files, excluding secrets, generated artifacts, and vendored dependencies unless relevant. Avoid network access or unsafe build execution without authorization. Note inaccessible directories and scope limitations.

1. Identify repository purpose, boundaries, language, lifecycle, and consumers from evidence.
2. Map governance responsibilities in `governance.md` to existing files, tests, release history, or accessible issue records. Do not demand specific filenames. Determine applicability and explain omissions.
3. Inspect contents: compare documented commands with build manifests; interfaces with code/tests; architecture with dependency direction and actual modules; decisions with implementation; change history with available release evidence; status with actual work; scoped agent rules with each other. Dates alone do not establish staleness.
4. Classify each applicable responsibility: `present`, `partial`, `missing`, `stale`, `conflicting`, `unverified`, or `not applicable`. Map discrepancies to infelicity categories (`Misinvocation`, `Misexecution`, `Abuse`) where applicable. Include evidence path or explain searches and limits. Missing means no relevant artifact found within the inspected scope, not proof of global absence.
5. Prioritize remediation by impact: `critical` (security/data loss or severe integrity risk), `high` (material contract or validation risk), `medium` (maintenance or continuity risk), `low` (minor clarity/housekeeping). Do not inflate severity for missing optional paperwork.
6. Recommend specific bounded actions (`Directives`) and canonical locations. Separate confirmed findings, hypotheses, and decisions requiring principal authorization. Do not edit unless explicitly requested. If remediation is authorized, apply the relevant workflow and recheck affected findings.

## Report

| Responsibility | Classification | Evidence | Impact / priority | Recommended action |
|---|---|---|---|---|

Include audit scope, limitations, top risks, proposed sequence, and handoff. No numerical health score without a defined, justified rubric.
