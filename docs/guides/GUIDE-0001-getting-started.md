# Getting started

**Status:** active  
**Category:** GUIDE

Install the workflow into a project, configure optional tooling, and confirm
Cursor loads the global rule.

> **Path note:** In this GitHub repo, Cursor config lives under `skills/` for
> browsing. After install, the same files live under `.cursor/` in your
> project. Unless marked "repo layout", docs below use `.cursor/` paths.

## Install into a project

This repository ships Cursor config under `skills/` so the layout is easy
to browse on GitHub. In your target project, map it to Cursor's expected
paths:

```sh
# From your project root
mkdir -p .cursor
cp -r path/to/Cursor_Skills_Workflow/skills/* .cursor/
cp -r path/to/Cursor_Skills_Workflow/docs .
cp -r path/to/Cursor_Skills_Workflow/workbench .
cp path/to/Cursor_Skills_Workflow/AGENTS.md .
cp path/to/Cursor_Skills_Workflow/.gitignore .
```

Alternatively, clone this repo and use it as the workspace root after
copying `skills/*` into `.cursor/` inside the same tree.

## Open the workspace root

Open **the project root** — the folder that contains `.cursor/` and
`AGENTS.md` — as the Cursor workspace. Do not open a parent directory
that merely contains the project. Cursor discovers nested `.cursor/skills/`
directories and scopes them to their folder, but nested `.cursor/rules/`
discovery is not documented; with the parent opened as root,
`rules/00-global.mdc` may never load.

## Smoke test

In a fresh chat, ask the agent what its approval gates are. If it does not
know, the global rule is not loading — check the workspace root and that
`.cursor/rules/00-global.mdc` exists.

## Environment setup

### Context7 MCP (library docs)

1. Create an API key at [context7.com/dashboard](https://context7.com/dashboard).
2. In `.cursor/mcp.json`, reference the environment variable — never commit
   a real key:

   ```json
   "CONTEXT7_API_KEY": "${env:CONTEXT7_API_KEY}"
   ```

3. Export the key in your shell (add to `~/.bashrc`, `~/.zshrc`, or
   equivalent):

   ```sh
   export CONTEXT7_API_KEY=ctx7sk-your-key-here
   ```

4. Restart Cursor from a terminal that has the variable set.

### Python formatting hook (optional)

The `afterFileEdit` hook runs `ruff` on edited `.py` files when ruff is on
`PATH`:

```sh
pip install ruff
# or: uv tool install ruff
```

Without ruff, the hook no-ops and `code-gen` reports formatting as
unverified.

### `.cursorignore` (recommended)

Add a `.cursorignore` at the workspace root so the agent skips build
artifacts and secrets. Start from this repo's `.gitignore` and adapt for
your stack. Leave dependency lock files readable — `codebase-analysis`
reads them for real version numbers.

### User-level skill name collisions

Empty folders under `~/.cursor/skills/` that share a name with a project
skill (for example `planning/`) can shadow the project copy. Remove or
rename any empty user-level folder that has no `SKILL.md`.

## Next steps

- Daily use and skill invocation:
  [GUIDE-0002-using-the-workflow.md](GUIDE-0002-using-the-workflow.md)
- Repository layout:
  [GUIDE-0003-repo-layout.md](GUIDE-0003-repo-layout.md)
- Cursor load mechanics (rules vs skills vs hooks): `.cursor/README.md`
  (in this template repository: [skills/README.md](../../skills/README.md))
