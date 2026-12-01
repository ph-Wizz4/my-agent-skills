# Ballpark estimation

## Outcome

Produce a high-level, evidence-based delivery estimate. The deliverable explains
functional scope and applicable delivery activities without implementation details.

## Research

1. Start with supplied requirements and relevant Confluence pages: business
   flows, architecture, constraints, affected applications, and recorded decisions.
2. Follow relevant Jira references and linked source documents as needed.
3. Identify the major functional changes, integrations, environments, stakeholder
   dependencies, and testing/deployment obligations.
4. Inspect limited code only to resolve an uncertainty that could materially
   affect the estimate. Do not perform a full implementation investigation.
5. If reliable estimation requires substantial technical discovery, explain the
   specific gap and ask whether to proceed with a concrete assumption or move
   to development estimation.

Retain source titles, URLs, and relevant sections. Explain what each source
supports. If sources are missing or unavailable, ask for access/materials or
propose explicit assumptions rather than implying the research was completed.

Stop when the major functional scope, delivery activities, dependencies, and
material uncertainties are sufficiently understood for a high-level estimate.

## Breakdown

- Use functional/component-level work packages rather than technical steps.
- Include applicable requirements/design, environment setup, development,
  review/testing, SIT, UAT, documentation, coordination, and deployment effort.
- Include API gateway or integration support at a high level where relevant.
- Do not include endpoint inventories, file-level changes, backend implementation
  instructions, or detailed code findings in the ballpark deliverable.
- Apply the shared rounding rules to work packages, not every descriptive bullet.
- Explain consequential assumptions and dependencies, with source references.
- Keep the main worksheet's Assumptions area to brief, high-level estimate
  assumptions. Review any detailed task-specific assumptions in `breakdown.md`
  and export them to the shared `assumptions` tab without introducing technical
  implementation details. Keep source facts in the separate reference section.
- Omit standard MD definitions and familiar estimation-policy explanations from
  the deliverable unless requested or needed to explain an exception.
- Keep risks and rollback considerations high-level.
- Separate alternative scenarios with their own assumptions and totals.

Use the common `breakdown.md` structure, omitting the technical impact assessment
and development-detail section entirely. The summary Development amount remains
a high-level estimate.

## Confirmation and Excel handoff

Use the shared readiness and confirmation rules. The unexpected allowance may
remain `?` in remarks; unresolved required scope/effort must be addressed through
clarification or assumptions included in the user's confirmation.

After confirmation, edit a copy of the template, preserving formatting and
alignment. Use the high-level summary, hide the development-detail section, and
clear or hide only its reconciliation indicators without hiding other headers.
Place the shared `assumptions` tab second.
