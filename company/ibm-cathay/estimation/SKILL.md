---
name: estimation
description: Estimate software delivery effort in man-days (MD), using either Confluence-led ballpark estimation or code-informed development estimation. Review breakdown.md with the user, then populate the standard CCE Excel template as one ticket-named workbook after confirmation.
---

# Effort estimation

## Purpose and scope

Produce evidence-based software delivery estimates for features, enhancements,
bug fixes, BAU support, investigations, and technical changes.

Support two modes:
- **Ballpark estimation:** High-level effort, primarily informed by Confluence,
  without implementation details in the deliverable.
- **Development estimation:** Code-informed effort with concrete technical
  impacts, including API counts, backend functional changes, and Kong needs.

Inspect requirements and code to estimate work. Do not implement application
changes, register Kong APIs, deploy services, or update Jira/Confluence as part
of estimation. Write estimation deliverables only as permitted by the active
mode. If file writes are restricted, present the draft in conversation and
explain that an execution-capable mode is required to create the files.

## Shared estimation policy

- **1 MD = 8 hours** of person-effort, not elapsed delivery time.
- Assume a developer familiar with the system and using AI-assisted development.
  Do not apply an arbitrary numerical AI productivity discount.
- Estimate independently meaningful work packages. Small related steps may be
  described within one package rather than estimated individually.
- Round each estimated work package upward to the next **0.5 MD**, with a
  minimum of **0.5 MD**. Sum these rounded values to obtain subtotals.
- Do not charge both parent subtotals and their child activities.
- Include applicable requirements, design, environment setup, development,
  review, testing, SIT/UAT support, documentation, coordination, and deployment.
- Make explicit whether testing, review, and documentation are included in a
  package or estimated separately. Estimate shared work only once.
- API and backend-change counts describe scope; they are not fixed MD multipliers.
- Record external waiting time separately from actual coordination/support effort.

These are internal estimation rules. Do not automatically repeat the MD
definition, rounding policy, familiar-developer baseline, or AI-assisted baseline
in `breakdown.md`, Excel assumptions, or routine handovers. Explain them only
when asked or when a task-specific exception matters. Focus deliverables on
scope, effort, dependencies, and decisions.

### Unknowns and unexpected effort

| Situation | Required treatment |
|---|---|
| Unexpected-work allowance | Put `Unexpected effort: ? MD — user to decide` in remarks. Never select an allowance automatically. This does not block completion. |
| Known required activity with unresolved effort | Ask for clarification or propose a concrete assumption. Resolve it before finalizing a numeric estimate. Never silently use zero. |
| Non-applicable activity | Exclude it from effort totals. Retain its N/A status in the development technical assessment. |
| External waiting time | Record it as a scheduling dependency, separately from MD. |

While unexpected effort is undecided, all numeric totals represent **base effort**.
If the user supplies an allowance, confirm its amount or percentage basis and
show base, allowance, and adjusted total separately. Do not absorb it into
development effort or round it as though it were a work package.

## Files and reference loading

- Interim review: `breakdown.md` in the task's working directory.
- Final output: `<TICKET>_effort_estimation.xlsx` beside `breakdown.md`, such as
  `ICAT-1936_effort_estimation.xlsx`.
- Standard template: `~/Documents/ICAT Projects/CCE_PVT_EE_Template.xlsx`.
- Produce one workbook per ticket; alternative scenarios use separate tabs.
- Copy and edit the standard template, preserving its formatting and alignment.
- Add one shared `assumptions` worksheet in the second tab position. Keep the
  main worksheet's Assumptions area for brief, high-level assumptions only.

Read supporting files relative to this skill's directory:
1. After selecting the mode, read **only the relevant mode guide**:
   `references/ballpark.md` or `references/development.md`.
2. After confirmation and before export, read `references/excel-output.md`.

Read existing deliverables before updating them. Preserve confirmed decisions
for the same ticket. If `breakdown.md` belongs to another ticket, ask for a
task-specific output directory. Before replacing an existing final workbook,
confirm replacement or a revision filename unless the user already directed it.

## Workflow

### 1. Confirm the request

Ask whether the user needs **ballpark** or **development** estimation, unless
they have explicitly selected the mode for the current task.

Obtain or confirm the information needed for the selected mode:
- Ticket identifier, usually `<PROJECT_CODE>-<number>`.
- Application identifier/name, task name, and business objective.
- Included and excluded scope.
- Requirements, Jira/Confluence references, and supporting materials.
- Relevant repositories for development estimation.
- Target environments, external dependencies, and alternative scenarios.

Reuse information already supplied. Ask focused questions only for gaps that
matter. Read the selected mode guide before investigating.

### 2. Research and resolve assumptions

Follow the selected guide. Keep these evidence categories distinct:
- Verified findings.
- User-confirmed assumptions.
- Proposed assumptions awaiting confirmation.
- Open questions.

For missing information, ask a targeted question or propose a concrete
assumption and explain its effect on scope/effort. A provisional estimate may
use labeled proposed assumptions; final confirmation must cover those assumptions.

Retain source titles and URLs/sections, or repository paths and symbols.
Record branch/commit when available. Link material scope and effort decisions
to supporting sources without implying sources prescribe the MD amount.
Distinguish documented intended behavior from observed implementation. Surface
conflicts. Never invent evidence or treat inaccessible information as no impact.

Stop researching once scope, work packages, dependencies, and material
uncertainties can support the chosen estimate level. Investigate further only
where findings indicate consequential gaps.

### 3. Maintain breakdown.md

Use the structure below, adapting depth to the selected mode. Assign stable
activity IDs to estimated work packages, such as `DEV-01` or `DOC-01`, to trace
them into the workbook. Use source IDs such as `SRC-01` for compact references.

Separate high-level assumptions from detailed task-specific assumptions. Assign
stable assumption IDs such as `A-01`, and identify their scenarios/activities.
Keep detailed assumptions in the Markdown for review before exporting them to
the `assumptions` tab. Evidence and known facts belong in Sources or technical
findings, not in the assumptions list.

```markdown
# <TICKET> — <Task name>

## Status
Draft / Awaiting confirmation / Confirmed

## Estimation context
- Mode, application, ticket, and scenario overview

## Scope
- Included work
- Excluded work
- Impacted areas

## Sources
| ID | Source / URL or code location | Section / finding | Supports |
|---|---|---|---|

## Assumptions and questions

### High-level assumptions
Brief estimate-level assumptions, with IDs and confirmation status.

### Detailed assumptions
| ID | Scenario / activity | Detailed assumption | Effort impact / dependency | Status | Reference |
|---|---|---|---|---|---|

### Open questions
Material questions not yet resolved or covered by proposed assumptions.

## Scenario: <name>

### Effort estimation — summary
| Activity | Breakdown / package IDs | Effort (MD) | Remarks / source IDs |
|---|---|---:|---|

### Technical impact assessment
Development estimation only: applicability, counts, affected components,
evidence, and dependencies.

### Development detail breakdown
Development estimation only.
| ID | Component / technical work package | MD | Remarks / source IDs |
|---|---|---:|---|

### Dependencies, risks, and rollback
Use detail appropriate to the selected mode.

## Confirmation
Record the version/scenarios and assumptions presented for approval, outstanding
decisions, and the user's actual confirmation when received.
```

Use applicable summary categories from the template:
- Requirement review / clarifications / design / estimation.
- Environment setup / external dependencies.
- Development.
- SIT.
- UAT.
- Deployment.
- Others.

Omit non-applicable summary rows. Show **Base delivery effort** as the numeric
summary total, with `Unexpected effort: ? MD — user to decide` in its remarks.
For development estimates, the **Development subtotal** must equal the summary
Development amount; it is not the whole delivery total.

Repeat scenario sections for alternative options, keeping their assumptions
and totals separate. Do not sum mutually exclusive options.

### 4. Review and confirm

Use three states:
1. **Draft:** Research, assumptions, and estimates are evolving.
2. **Awaiting confirmation:** The complete breakdown is ready for user review.
3. **Confirmed:** The user approved the identified breakdown and assumptions.

Before moving to Awaiting confirmation, verify:
- Every included work package has effort supported by evidence or an explicit
  assumption presented for confirmation.
- Material scope questions are resolved or covered by those assumptions.
- Rounded package amounts, subtotals, and descriptions agree arithmetically.
- Development detail and summary reconcile, without duplicate effort.
- Applicable delivery work and external dependencies are covered.
- Unexpected effort remains clearly undecided unless supplied by the user.

Normally seek one consolidated final confirmation, rather than separate
approvals for every assumption and export step. Ask clarification questions
earlier when they materially affect the estimate.

User approval of the complete breakdown authorizes export within this workflow.
A material scope/effort change returns the breakdown to review. Formatting
corrections do not require renewed approval. Never infer approval from silence.

### 5. Export and hand over

Read `references/excel-output.md` and generate the workbook from the confirmed
`breakdown.md` only. Do not re-estimate during export. If export reveals an
inconsistency, correct the Markdown and seek renewed approval when scope or
effort changes.

Populate scenario sheets by editing template copies. Keep only brief high-level
assumptions in their existing Assumptions area; export detailed assumptions to
the shared second tab, `assumptions`, with sources in a separate reference section.

Return the paths to both deliverables, base MD per scenario, and the status of
the user-controlled unexpected allowance. Describe any validation limitation
accurately.
