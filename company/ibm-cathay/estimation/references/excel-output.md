# Final Excel export

## Input contract

Export only after the user confirms the complete `breakdown.md`, including
assumptions and scenarios. Treat that confirmed document as the source of truth.

Do not introduce scope, assumptions, or effort during export. If an inconsistency
is found, correct the Markdown first. Obtain renewed confirmation if scope or
effort changes; formatting-only corrections do not require another approval.

## Paths and preservation

- Template: `~/Documents/ICAT Projects/CCE_PVT_EE_Template.xlsx`.
- Output: `<TICKET>_effort_estimation.xlsx`, beside `breakdown.md`.
- Expand `~` using the current user's home directory.
- If the template is unavailable, ask for its location. Do not substitute the
  historical example workbook or invent a replacement layout silently.
- Duplicate the template workbook, then edit that copy. Do not reconstruct the
  estimation sheets in a blank workbook. Preserve the source template.
- Read existing output before replacement and follow the main skill's overwrite
  confirmation rule.

Use available spreadsheet tooling that preserves the required workbook features.
Inspect the template layout, formulas, merged cells, row/column formatting, and
print settings before editing. Do not assume fixed row addresses across versions.

### Formatting contract

- Edit existing content cells while preserving their horizontal/vertical
  alignment, wrapping, fonts, fills, borders, and number formats.
- Preserve column widths, row heights, merged ranges if present, frozen panes,
  page settings, and print layout. Do not globally restyle or auto-fit the sheets.
- Prefer hiding unused rows over deleting them. Retain existing hidden states
  unless the estimate requires a deliberate change.
- When additional detail rows are necessary, clone the appropriate template
  row's styles and dimensions, then update all affected formula references.
- Adjust individual row heights only where needed to prevent clipped text.
- Route long assumptions and reference text to the supporting tab instead of
  expanding or redesigning the main estimation layout.
- Style the new supporting tab consistently using suitable template styles;
  its new table may use widths/alignment appropriate to its content.
- Verify deliberate layout changes against the template after saving.

## Template semantics

The inspected CCE template contains:
- Application and task/scenario headers.
- Assumptions.
- A delivery summary covering requirements/design, environment setup,
  development, SIT, UAT, deployment, and Others.
- A development-detail section.
- A reconciliation indicator comparing summary Development to detail subtotal.

Its development-detail total is **not** the whole delivery total.
All prefilled descriptions, MD values, and sample assumptions are placeholders.
The current template's instructions and actual structure take precedence over
historical example workbook layouts.

At inspection, the template has one `Effort by Task ` sheet, Assumptions in
`B5:C5`, summary total in `D18`, development total in `D29`, and reconciliation
in `D3` comparing `D13` with `D29`. Rows 23–24 are hidden and the top three rows
are frozen. There is no existing `assumptions` tab. Treat these as inspection
landmarks, not immutable addresses; verify the current template on every export.

## Mapping from the confirmed breakdown

| Markdown content | Workbook destination |
|---|---|
| Application ID/name | Application header |
| Ticket, task, and scenario | Task header and scenario title |
| Brief high-level assumptions | Existing Assumptions content cell (currently C5) |
| Detailed task-specific assumptions | Shared second tab named `assumptions` |
| Summary categories and package descriptions | Summary rows and effort cells |
| Development work packages | Development-detail rows, development mode only |
| Dependencies and other-party actions | Concise relevant remarks, linked to detailed assumptions where needed |
| Sources and code references | Short source IDs in remarks; full references in a separate section of `assumptions` |
| Unexpected allowance | Remarks beside the summary total |

Carry package IDs into descriptions/remarks to retain traceability. Include
technical counts and relevant findings without obscuring the effort tables.

For summary rows with no existing remarks column, use an existing adjacent blank
cell (such as E18 beside the current total), with a concise `Remarks:` prefix.
Preserve the cell's formatting/alignment rather than adding a new column or
redesigning the table. Do not put unexpected effort into a numeric MD cell while
it remains undecided.

## Assumptions and concise output

The main worksheet's Assumptions area is for brief, high-level assumptions that
materially frame the estimate, in either estimation mode. For example:
- Existing API version retained.
- Frontend changes delivered by another team.

Keep this area concise and use assumption IDs to point to elaboration. Do not
fill it with detailed technical assumptions, long source lists, standard MD
definitions, rounding rules, or familiar/AI-assisted developer-baseline statements.
Apply those standard policies internally and explain them only on request or
when a task-specific exception needs to be recorded.

Create one shared worksheet named exactly `assumptions`, in the second position:

| ID | Scenario / activity | Detailed assumption | Effort impact / dependency | Status | Reference |
|---|---|---|---|---|---|

- Populate it from the confirmed Markdown; do not introduce new assumptions.
- Use stable IDs such as `A-01` and identify each applicable scenario/activity.
- Use `All scenarios` for genuinely shared assumptions; record conflicting
  scenario assumptions separately.
- Distinguish assumptions from verified facts. Put full source URLs, code paths,
  symbols, and supporting findings in a separate **References** section on this
  tab, linked by source IDs.
- Keep detailed assumptions out of the scenario-sheet remarks: use `See A-03`
  alongside short immediate dependencies or required actions.
- For ballpark estimates, keep supporting detail at requirements/dependency
  level, without implementation instructions.
- If there are no detailed assumptions, state that briefly and retain the tab
  for its references; do not invent entries to fill the table.

## Modes

### Ballpark
- Populate the high-level summary and assumptions without implementation detail.
- Hide the development-detail section.
- Clear or adjust its reconciliation indicator and detail-total header so they
  do not show a false mismatch or leftover sample values. Do not hide shared
  header rows containing the application or task name.

### Development
- Populate the development-detail section with development packages only.
- Ensure its subtotal equals the summary Development amount.
- Put other delivery activities in their corresponding summary categories.
- Hide unnecessary detail and summary rows, following the template and preserving
  their styles. Remove rows only when hiding cannot meet the required layout.

Clear placeholder values and descriptions in unused rows even when hiding them.
Ensure hidden rows cannot contribute stale values to a total.

## Scenarios and worksheet names

Produce one workbook with a separate worksheet for each confirmed scenario.
For multiple scenarios, duplicate the pristine template sheet before populating
scenario-specific content. Preserve its formatting, dimensions, and sheet
settings; explicitly copy settings not retained by the worksheet-copy tool.

Place the single shared `assumptions` tab second:
- One scenario: `Effort by Task | assumptions`.
- Multiple scenarios: `Effort - Option A | assumptions | Effort - Option B`.

- Use distinct worksheet names of at most 31 characters.
- Avoid Excel-invalid characters (`:`, `\\`, `/`, `?`, `*`, `[`, `]`) and leading
  or trailing apostrophes; avoid names differing only by case.
- Use concise labels such as `Effort - API v1` and `Effort - API v1 & v2`.
- Keep the full scenario name in the sheet header.
- Keep formulas and totals scenario-local.
- Do not sum mutually exclusive options into a grand total.
- Remove unused template/example sheets from the output copy, retaining the
  shared `assumptions` tab.

## Numbers, formulas, and unexpected effort

- Keep estimated MD cells numeric.
- **Base delivery effort** = sum of applicable summary categories.
- **Development subtotal** = sum of development work packages.
- In development mode, summary Development must equal Development subtotal.
- Never sum parent totals and their child packages together.
- While unexpected is undecided, write
  `Unexpected effort: ? MD — user to decide; numeric total is base effort`
  in remarks. Preserve the numeric base total; do not make `?` an arithmetic input.
- If the user confirmed an allowance, show its amount and calculation explicitly
  in remarks, distinguishing base effort from adjusted total. Preserve the base
  total and label any additional adjusted-total field clearly.

When adding/removing rows, update affected subtotal ranges, reconciliation
formulas, total headers, merged areas, and print ranges. Verify references
explicitly rather than assuming the editing library updates them.

Follow the formatting contract when making necessary layout changes.
Store prose and external source text as text, not executable spreadsheet formulas.

## Validation

After saving, reopen the output with an available workbook reader and check:
1. Expected scenario sheets exist with valid, unique names.
2. Ticket/application/task/scenario fields and assumptions match the Markdown.
3. Applicable package IDs, descriptions, estimates, and sources are carried over.
4. Sample values and placeholder descriptions have been removed or replaced,
   including in hidden rows.
5. Work-package effort respects the shared 0.5 MD rounding policy.
6. Subtotals and base totals match independently computed Markdown amounts.
7. Development summary/detail reconcile in development mode.
8. Formula references and ranges are valid after layout changes, without stale
   rows, double-counted totals, or cross-scenario references.
9. Unexpected effort is represented correctly in remarks.
10. Ballpark sheets contain no leftover implementation details or misleading
     development-detail indicators.
11. Exactly one `assumptions` tab is second, with detailed assumptions matching
    the confirmed Markdown and accurate scenario/activity links.
12. Main-sheet assumptions remain brief and high-level; standard definitions
    and baseline facts are omitted unless explicitly needed. Source facts are
    separated from assumptions.
13. Compare actual style properties (not just style IDs) against corresponding
    template cells: alignment, wrapping, fonts, fills, borders, and number formats.
    Check column widths, row heights, frozen panes, hidden states, and page/print
    settings. Allow only deliberate hiding, required cloned rows, targeted height
    changes, and related formula/print-range adjustments.

Use an available calculation engine to recalculate formulas. If unavailable,
independently verify arithmetic and formula references, request recalculation on
opening where supported, and explain that Excel may recalculate displayed results.
Do not claim calculated or visual/rendered verification unless it was performed.

Return the final workbook path, the confirmed `breakdown.md` path, base MD per
scenario, the unexpected-allowance status, and any actual validation limitation.
