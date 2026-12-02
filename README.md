# my-agent-skills

A general user-level agent skills repository for Software Development, following the [OpenCode Agent Skills](https://opencode.ai/docs/skills/) specification.

## Structure

```
my-agent-skills/
├── setup.sh        # Setup script to link skills globally (--company for company skills)
├── README.md
├── LICENSE
├── skills/
│   ├── git-commit/     # Git workflow and commit conventions
│   ├── gh-pr/          # Pull request workflow using GitHub CLI
│   ├── code-review/    # Code review guidelines
│   ├── initiative/     # Intent refinement, acceptance criteria, and task tracking
│   ├── plan-test/      # Test scope, test levels, and data preparation planning
│   ├── create-test/    # Test implementation and verification from an agreed plan
│   ├── debugging/      # Delegates to project-specific debug skill
│   └── refactoring/    # Delegates to project-specific refactoring skill
│   └── docs-orch/      # Organize, review locally, and publish documentation
│   └── sdd-template/   # Detailed software design document template
└── company/            # Company-specific skills, linked only on request
    └── ibm-cathay/
        └── estimation/ # Man-day effort estimation with the CCE Excel template

```

## Setup

Run the setup script to link skills globally to OpenCode:

```bash
./setup.sh
```

This creates a symlink at `~/.config/opencode/skills/my-agent-skills` pointing to the `skills/` directory.

## Branch and PR Naming

Use this format for branch names and pull request titles:

```
<project-prefix>-<ticket-id>-<type>-<short-description>
```

Project prefix for this repository: `MAS`

Examples:
- `MAS-123-feat-add-user-auth`
- `MAS-124-fix-login-redirect`
- `MAS-125-chore-update-skill-docs`

## Available Skills

| Skill | Description |
|-------|-------------|
| `git-commit` | Git commit workflow - branch management and commit conventions |
| `gh-pr` | GitHub Pull Request workflow - creating, reviewing, and managing PRs |
| `code-review` | Guidelines for conducting effective code reviews - checklists, feedback best practices |
| `initiative` | Refine project intent into verifiable acceptance criteria and a tracked todo list |
| `plan-test` | Confirm test coverage, unit versus API E2E testing, and data preparation; produce a test plan |
| `create-test` | Implement an agreed test plan using project conventions and report verification results |
| `debugging` | Debugging skill that checks for project-specific debugging configurations |
| `refactoring` | Refactoring skill that checks for project-specific refactoring conventions |
| `docs-orch` | Organize documents into a page tree, review locally as md and PDF, then publish after confirmation (not for writing design content; use `sdd-template`) |
| `sdd-template` | Write detailed software design documents using the 8-section structure |

### Company-Specific Skills

Skills tied to one company's templates, paths, or processes live in `company/<company>/<skill>/SKILL.md` and are not linked by default. Link one company's skills with:

```bash
./setup.sh --company ibm-cathay
```

This adds a symlink at `~/.config/opencode/skills/my-agent-skills-ibm-cathay` pointing to `company/ibm-cathay/`. Repeat `--company <name>` to link more than one.

| Company | Skill | Description |
|---------|-------|-------------|
| `ibm-cathay` | `estimation` | Estimate delivery effort in man-days and fill the CCE Excel template after confirmation |

### Test Planning and Implementation

Use `plan-test` to agree on happy-case or edge-case coverage, decide whether unit tests or API-based E2E tests are needed, and specify test data and mocks. It produces a plan without writing or running tests.

Use `create-test` to implement the agreed scenarios, prepare data and mocks, and run the relevant checks. It reuses decisions from the conversation or a supplied plan and resolves missing decisions through `plan-test` before implementation.

## Adding New Skills

Create a new directory under `skills/` with a `SKILL.md` file:

```bash
mkdir skills/my-new-skill
```

Add frontmatter to `SKILL.md`:

```yaml
---
name: my-new-skill
description: A brief description of what this skill does
---
```

Follow the [OpenCode skill format](https://opencode.ai/docs/skills/) for the rest of the file.

## License

Apache-2.0
