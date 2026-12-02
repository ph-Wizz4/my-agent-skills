# Development estimation

## Outcome

Produce a requirements- and code-informed estimate with concrete technical
impacts, traceable work packages, and a development subtotal that reconciles
with the delivery summary.

## Investigation approach

1. Read the requirements and relevant Confluence/Jira references.
2. Identify repositories and record the inspected branch/commit when available.
3. Trace affected entry points, shared components, and relevant downstream
   behavior. Expand the investigation when findings indicate additional impact.
4. Compare requirements with implementation and flag conflicts or missing scope.
5. Complete the checklist below, recording **Applicable**, **N/A**, or
   **Unresolved**, with rationale, evidence, and dependencies where relevant.

Do not treat lack of access or an unsuccessful search as proof of no impact.
If code is unavailable, request it or propose specific assumptions; clearly
label the affected findings as provisional rather than code-verified.

## Technical impact checklist

### APIs and contracts
- Existing APIs modified and new APIs introduced.
- HTTP methods, paths, and versions; distinguish confirmed and provisional scope.
- Request/response DTOs, models, validation, and error behavior.
- Compatibility and affected consumers.
- OpenAPI/Swagger and related API documentation.

Count distinct APIs by **method + path + version**, avoiding duplicate references
across files or layers. Identify new versus modified APIs separately. If a
non-HTTP interface is relevant, define an appropriate counting unit explicitly.

### Backend functional changes
- Business rules, state transitions, and workflows.
- Affected services, modules, jobs, scripts, and shared logic.
- Cross-component behavior, validation, and error handling.

Count distinct functional changes, not files, lines, or commits. Describe each
change and its affected services/modules. API and backend-change counts can
overlap; they are scope indicators, not additive units of effort.

### Kong and API consumers
- Whether registration/configuration changes are required and why.
- Affected environments, such as d0/t0/t1/p0 or ETE/PROD; confirm actual naming.
- Routes, services, plugins, and policies where relevant.
- Consumer subscriptions, onboarding, and integration support.
- External requests, ownership, prerequisites, and coordination effort.

Do not assume every API modification needs new registration. Determine what
changes in the actual deployment and gateway setup, or label an assumption.

### Database and data
- Schema, persistence, and query changes.
- Migration, backfill, compatibility, and data validation.
- Deployment sequencing and rollback implications.

### Integrations and security
- External system contracts and dependent-team changes.
- Authentication, authorization, roles, and permissions.
- Failure behavior and integration dependencies.

### Frontend
- Screens, fields, validation, and API consumption.
- Integration and coordination with frontend teams.
- Ownership boundaries: distinguish included work from external dependencies.

### Environment and delivery
- Repository and runtime setup.
- Configuration, environment variables, secrets references, and infrastructure.
- Cron jobs and scheduled workloads.
- Target environments and deployment preparation/execution.
- Change plans, rollout sequencing, and rollback requirements.

### Quality, review, and documentation
- Unit, integration, and regression testing impact.
- Code review and integration verification.
- SIT and UAT support and relevant sign-off activities.
- API/technical documentation and Confluence updates.

## Evidence and work packages

Record findings using repository-relative paths and symbols; include line
references where useful. Link requirements and technical findings to stable
source IDs in `breakdown.md`.

Group related small technical steps into independently meaningful work packages.
Assign package IDs and round each package upward to 0.5 MD. Use technical counts
to explain scope, not as automatic effort multipliers.

For every package, make clear:
- What changes and where.
- Relevant API/functional-change counts, when useful.
- What testing, review, and documentation are included.
- Assumptions, source references, dependencies, and other-party actions.

Keep the main worksheet's Assumptions area brief and high-level even for
development estimation. Review detailed assumptions in `breakdown.md`, with
stable assumption IDs and scenario/activity links, then export them to the
shared second tab named `assumptions`. Use short references such as `See A-03`
in development remarks alongside immediate dependencies or other-party actions.
Keep verified technical findings separate from assumptions. Full source details
belong in a separate reference section on the supporting tab.

Apply the standard MD and developer-baseline rules internally; do not restate
them in the deliverable unless asked or a task-specific exception matters.

Allocate each package to one summary category. The development-detail section
contains only work allocated to **Development**. Other delivery effort belongs
in its appropriate summary category, with enough breakdown to substantiate it.

Keep N/A checklist entries in the Markdown technical assessment to demonstrate
coverage. Omit unnecessary effort rows from the development-detail table and
final workbook.

## Reconciliation and handoff

- Development-detail subtotal must equal the summary Development amount.
- Base delivery effort is the sum of all applicable summary categories.
- Do not count included tests/review/documentation again in another category.
- Keep environment-specific Kong work and subscription support explicit, while
  counting shared preparation only once.
- Record external wait time separately from person-effort.
- Keep scenario assumptions and totals independent.

Follow the shared confirmation workflow. Read the Excel guide only once the
breakdown is confirmed and ready for export. Populate a copy of the standard
template and preserve its formatting and alignment, including cloned detail
rows when additional work packages require them.
