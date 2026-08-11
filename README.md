# Cursor Skills Workflow

A spec-driven development workflow for AI coding agents in Cursor. Rules
define always-on behavior; skills define one stage each (plan, implement,
review, sync docs). Artifacts under `docs/` and `workbench/` keep context
between sessions.

## Quick start

```sh
mkdir -p .cursor
cp -r path/to/Cursor_Skills_Workflow/skills/* .cursor/
cp -r path/to/Cursor_Skills_Workflow/docs .
cp -r path/to/Cursor_Skills_Workflow/workbench .
cp path/to/Cursor_Skills_Workflow/AGENTS.md .
cp path/to/Cursor_Skills_Workflow/.gitignore .
```

Open the project root (the folder with `.cursor/` and `AGENTS.md`) as the
Cursor workspace.

## Documentation

| Guide | For |
|---|---|
| [Getting started](docs/guides/GUIDE-0001-getting-started.md) | Install, env setup, smoke test |
| [Using the workflow](docs/guides/GUIDE-0002-using-the-workflow.md) | Daily use, skill invocation, walkthrough |
| [Repository layout](docs/guides/GUIDE-0003-repo-layout.md) | Folder map and path conventions |
| [Design notes](docs/guides/GUIDE-0004-design-notes.md) | Influences and writing rationale |

Cursor load mechanics (rules vs skills vs hooks): [skills/README.md](skills/README.md).

## What you get

| Piece | Location in this repo | Purpose |
|---|---|---|
| Global operating rules | `skills/rules/00-global.mdc` | Approval gates, scope discipline, definition of done |
| Workflow skills | `skills/skills/*/SKILL.md` | One skill per stage (`planning`, `code-gen`, `review`, …) |
| Document registries | `docs/skills-helpers/` | INDEX, FEATURES, coding conventions, change checklist |
| Workbench | `workbench/` | User uploads and chat handoffs (not shipped code) |
| Agent entry point | `AGENTS.md` | Router for non-Cursor assistants |

## Attribution

Synthesized from [karpathy-guidelines](https://github.com/multica-ai/andrej-karpathy-skills),
[ponytail](https://github.com/DietrichGebert/ponytail), and
[caveman](https://github.com/JuliusBrussee/caveman). Details in
[design notes](docs/guides/GUIDE-0004-design-notes.md).
