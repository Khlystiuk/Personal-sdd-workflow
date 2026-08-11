# Repository layout

**Status:** active  
**Category:** GUIDE

Canonical map of the project after install. Paths below assume `skills/*`
has been copied to `.cursor/` in your project. For the pre-install GitHub
layout, see [GUIDE-0001-getting-started.md](GUIDE-0001-getting-started.md).

## Tree (installed layout)

```
your-project/                           ← workspace root
├── AGENTS.md                           ← entry point for non-Cursor agents
├── .cursor/
│   ├── rules/
│   │   └── 00-global.mdc               ← always-on operating rules
│   ├── skills/                         ← one folder per workflow skill
│   │   ├── codebase-analysis/
│   │   ├── chat-summary/
│   │   ├── code-gen/
│   │   ├── doc-index/
│   │   │   ├── assets/                 ← document templates (FEAT, PLAN, …)
│   │   │   └── references/
│   │   │       └── conventions.md      ← IDs, folders, INDEX format
│   │   ├── doc-sync/
│   │   ├── feature-spec/
│   │   ├── planning/
│   │   ├── review/
│   │   └── workbench-intake/
│   ├── hooks.json
│   ├── mcp.json
│   └── README.md                       ← Cursor load mechanics
│
├── docs/                               ← shipped project documentation
│   ├── skills-helpers/                 ← protected — see README there
│   │   ├── INDEX.md                    ← lookup table: one row per document
│   │   ├── FEATURES.md                 ← feature registry
│   │   ├── CODING_CONVENTIONS.md       ← this project's coding style
│   │   ├── CHANGE_CHECKLIST.md         ← companion finish checks
│   │   └── README.md
│   ├── guides/                         ← ONBD-* + GUIDE-* how-tos
│   ├── features-and-tasks/             ← FEAT-* + PLAN-*
│   ├── architecture/                   ← ARCH-*
│   ├── api/                            ← API-*
│   └── qa/                             ← QA-*
│
└── workbench/                          ← user inputs, not shipped code
    ├── data/                           ← uploads → REF-* after workbench-intake
    └── notes/                          ← drafts (→ REF-*) + CHAT-* handoffs
```

Every numbered document gets an ID like `FEAT-0001` or `PLAN-0003` and a
row in `docs/skills-helpers/INDEX.md`. That table — not a folder search —
is how skills find existing documents.

## Folder reference

| Path | Holds |
|---|---|
| `docs/skills-helpers/` | Protected registries: INDEX, FEATURES, CODING_CONVENTIONS, CHANGE_CHECKLIST. See [README.md](../skills-helpers/README.md). |
| `docs/features-and-tasks/` | `FEAT-*` specs and `PLAN-*` coding tasks |
| `docs/guides/` | `GUIDE-*` how-tos and `ONBD-*` onboarding overviews |
| `docs/architecture/` | `ARCH-*` system/component design |
| `docs/api/` | `API-*` interface references |
| `docs/qa/` | `QA-*` test strategy, coverage notes, suite maps |
| `workbench/data/`, `workbench/notes/` | Uploads catalogued as `REF-*` via `workbench-intake`; `CHAT-*` handoffs from `chat-summary`. See [workbench/README.md](../../workbench/README.md). |

There is no `docs/decisions/` / ADR category — task decisions go in the
`PLAN`; lasting structure goes in `ARCH`. Full naming rules:
`.cursor/skills/doc-index/references/conventions.md`.

## GitHub repo layout (before install)

In this template repository, Cursor config is stored under `skills/` instead
of `.cursor/`:

```
Cursor_Skills_Workflow/
├── AGENTS.md
├── docs/
├── workbench/
└── skills/                 ← copy contents → .cursor/ in your project
    ├── rules/
    ├── skills/
    ├── hooks.json
    └── mcp.json
```
