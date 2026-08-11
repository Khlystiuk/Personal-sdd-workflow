# Cursor load mechanics

How Cursor discovers and loads the workflow files in `.cursor/` (copied from
this repo's `skills/` folder).

> Install steps and env setup:
> [docs/guides/GUIDE-0001-getting-started.md](../docs/guides/GUIDE-0001-getting-started.md)  
> Daily use:
> [docs/guides/GUIDE-0002-using-the-workflow.md](../docs/guides/GUIDE-0002-using-the-workflow.md)

## What loads when

| File | Loads | Purpose |
|---|---|---|
| `rules/00-global.mdc` | Every request (`alwaysApply: true`) | Operating rules: deterministic behavior, approval gates, scope discipline, output economy, definition of done |
| `../AGENTS.md` | Every request | Router for non-Cursor assistants; points at the rule file |
| `skills/*/SKILL.md` | On demand | One procedure file per workflow stage |
| `mcp.json` | Startup | Context7, for current library documentation |
| `hooks.json` | On file edit | Runs `hooks/format-python.sh` |

The split is deliberate. An `alwaysApply` rule costs tokens on every single
request, so it holds only the behavioral floor. Procedure lives in skills,
which Cursor loads only when their `description` matches the request. Long
reference material sits one level deeper again, in
`skills/doc-index/references/` and `skills/doc-index/assets/`, so it costs
nothing until a document is actually being written. Rationale:
[docs/guides/GUIDE-0004-design-notes.md](../docs/guides/GUIDE-0004-design-notes.md).

## Confirm the global rule loads

Open the project root as the Cursor workspace — not a parent directory.
In a fresh chat, ask the agent what its approval gates are. If it does not
know, `rules/00-global.mdc` is not loading.
