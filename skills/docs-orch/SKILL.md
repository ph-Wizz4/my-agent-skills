---
name: docs-orch
description: Orchestrate and publish documentation - arrange source docs into a page tree, shape concise content and Mermaid diagrams, review locally as md and PDF, then publish (e.g. Confluence) after user confirmation. For writing detailed design documents, use sdd-template.
---

## When to use

Use this skill when the user wants to:
- Organize existing documents into a page tree for a wiki or Confluence space
- Shorten or restructure documents for readers (outcome vs. implementation)
- Review documents locally before publishing
- Publish reviewed documents to a platform

### Difference from `sdd-template`

| Skill | Purpose |
|---|---|
| `sdd-template` | Write the **detailed content** of a design document |
| `docs-orch` | **Arrange, review and publish** documents that already exist |

If the source design document does not exist yet, use `sdd-template` first.

## Required workflow

Each arrow needs the user's confirmation before the next step starts. Never skip to publishing.

```
Draft (local .md)
  -> Review (local .pdf via md2pdf)
  -> Collect comments (from the .md or from the prompt)
  -> Update .md
  -> Review again (.pdf)
  -> [user confirms]
  -> Publish
  -> Load the skill for the target platform
```

1. **Draft** the documents as local `.md` files.
2. **Review:** generate a PDF for each `.md` (see Local review) and ask the user to read it.
3. **Collect comments** from edits in the `.md` or from the prompt. A document the user edited is the source of truth: compare it with the previous version, ask about anything unclear, then update every affected document.
4. **Update** the `.md` files and rebuild the PDFs. Repeat until the user confirms.
5. **Publish** only after explicit confirmation, then load the skill for the target platform.

### Publish step

| Target | Skill to load |
|---|---|
| Confluence | `confluence-publish` |

**TODO:** `confluence-publish` does not exist yet. Until it does, ask the user how to proceed. It must cover:
- Create pages as drafts and never publish them
- Create stub pages first to get their IDs, then fill in content and cross-links
- Read the platform's format guide before writing
- Put each Mermaid diagram in an Expand titled "Diagram: <name> (Mermaid source)" that holds a `mermaid` code block; the user adds the plugin manually
- Re-read a page before editing it, check edits with a dry run, and keep the user's edits
- Confirm each page is still a draft afterwards

## Orchestration

### Layout

- Arrange pages as a tree, from abstract to concrete: root overview, then perspective branches, then one topic per leaf.
- **Default:** two branches, **Functional** (the outcome: what the reader receives and when) and **Design** (the implementation: how it is built). **Confirm this with the user before building.** Offer alternatives only if asked, for example one branch per output file, or one page per topic with two sections.
- Present the plan as a tree plus a table with the columns **Page, Perspective, Content, Source, Remark**.

### Rules

- Titles describe the function and contain no ticket keys. Ticket keys go in the plan's Remark column and in a final **References** section of each page.
- Each fact has one owner. Functional pages own output contracts, columns, text and examples. Design pages own matching, scope, interfaces and risks. Pages that share a topic link to each other.
- Branch pages are thin: one or two lines and links to their children.
- Source documents are inputs. Reorganize them for the audience instead of copying them file by file.

## Content

- Put the summary first. Aim for about 2-3 minutes of reading per page.
- **Functional page:** Summary, When it happens or the file is created, Output contract (columns, text), Example, Open items (business), link to the design page, References.
- **Design page:** Summary, Diagram, Flow, Key fields on comparison, Rows or interface, Failures, Risks, Open items (technical), link to the functional page, References.
- **Key-field table:** Role, Source field, Comparison, Reference field. Bold the match key and list fields that are deliberately not compared.
- **Worked example:** input, reference data, result (label it *in memory* if it is not output), then the output.
- State what is out of scope. Remove open items once they are resolved or dismissed instead of leaving them behind.
- Keep terms consistent across all documents. After every change, search for wording that is now out of date.

## Mermaid diagrams

- Use `flowchart LR` for flows and `sequenceDiagram` for lifecycles.
- Quote node labels and use `<br/>` for line breaks.
- Show the decision branches the reader cares about, for example "any remark? yes: write file, no: no file".
- In local `.md` files, verify every diagram renders by building the PDF with `md2pdf`. A diagram that fails shows as raw source or a syntax error in the PDF.
- Platform handling is covered by the platform skill (see Publish step).

## Local review

- Whenever an edit to a `.md` is complete, generate the PDF for the user to read:

```bash
md2pdf -o <file>.pdf <file>.md
```

- Do this for every changed file, not only the last one.
- If a Mermaid diagram fails to render in `md2pdf`, fix it before asking for review.
- Do not claim a diagram was checked unless the PDF was built.

## Report back

End each round with:
- What changed
- What was left unchanged and why
- What was not verified
- Which PDFs were rebuilt
