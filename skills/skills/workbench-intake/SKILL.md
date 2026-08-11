---
name: workbench-intake
description: Catalogs user-uploaded files in workbench/data and workbench/notes — detects unindexed uploads, checks duplicates and conflicts, proposes REF renames with version and source name, then registers them in docs/skills-helpers/INDEX.md after approval. Use after the user drops business docs, specs, test fixtures, or other reference files into the workbench.
---

# Workbench Intake

Turns raw uploads in `workbench/` into catalogued `REF` attachments:
stable names, INDEX rows, versions, and preserved original filenames.
Files stay in `workbench/data/` or `workbench/notes/` — they are not
moved into `docs/`.

This is not `doc-sync`. `doc-sync` closes books after approved code.
This skill runs when the user has dropped files and wants them indexed.

## When to run
User says something like: “Use workbench-intake” / “catalog workbench
uploads” / “index the files I dropped in workbench”.

## Steps

### 1. Inventory
1. Read `docs/skills-helpers/INDEX.md`.
2. List files under `workbench/data/` and `workbench/notes/`, ignoring
   `.gitkeep`, `README.md`, and anything already named `REF-NNNN-*`.
3. Build the candidate set: files not yet listed in INDEX (match by
   current path, or by `Source` column equal to the current filename).

If there are no candidates, report that and stop.

`CHAT-NNNN-*` files are never candidates. They are agent output from
`chat-summary`, already named and numbered, and the user continues a
session by referencing that exact path — renaming one to `REF` would
break the reference. If the user asks for a handoff note to appear in
INDEX, add a row under its existing `CHAT` ID, category
`workbench-notes`, `Version` and `Source` `—`, and leave the file alone.

### 2. Conflict and duplicate check
For each candidate, check:

| Check | Action |
|---|---|
| Target `REF-NNNN-slug.ext` already exists on disk | Conflict — do not overwrite; ask |
| INDEX already has same `Source` (original name) | Propose next **Version** of that REF, or skip if user says duplicate |
| INDEX Description nearly identical to another REF | Report possible duplicate; do not auto-merge |
| Same bytes as an existing indexed file (when practical) | Report content duplicate; ask keep / skip / replace-as-new-version |
| Filename looks like credentials (`.env`, `*secret*`, `*password*`) | Do not index; warn and ask to remove |

Never invent file contents. Never commit real secrets into INDEX prose.

### 3. Propose intake plan (stop for approval)
Present a table, one row per candidate:

| Current path | Proposed ID | Proposed filename | Version | Source (original) | Description (≤15 words) | Notes |
|---|---|---|---|---|---|---|

Rules for the proposal:
- **ID:** next unused `REF` number across both `workbench/data/` and
  `workbench/notes/` (highest existing `REF-*` plus one). Numbers are
  never reused.
- **Filename:** `REF-NNNN-kebab-slug.<ext>` — keep the original
  extension; slug is 2–5 words from the content/topic, not the raw upload
  name unless that name already is a good slug.
- **Stay in the same folder** (`data/` or `notes/`) where the user put it.
- **Version:** use an explicit version from the filename if present
  (`v2`, `1.0`, …); otherwise `1.0`. For a new version of an existing
  Source, bump sensibly (`1.0` → `1.1` or `2.0` — state which and why).
- **Source:** exact original basename as uploaded (e.g.
  `Business Rules FINAL (2).pdf`).
- **Description:** ≤15 words, what the file contains.
- **Status:** `active`.

Stop and wait for explicit approval. Do not rename yet.

### 4. Apply (only after approval)
For each approved row:
1. Rename the file in place to the proposed filename.
2. Add an INDEX row (repo-root-relative `File` path), sorted by ID:

| ID | File | Category | Description | Status | Version | Source | Updated |
|---|---|---|---|---|---|---|---|

- `Category` is `workbench-data` or `workbench-notes`.
- `File` examples:
  `workbench/data/REF-0001-pricing-rules.pdf`,
  `workbench/notes/REF-0002-kickoff-notes.md`.
- `Updated` is today’s date `YYYY-MM-DD`.

If the user approved only some rows, apply only those.

### 5. Report
One line per file: old name → new path / ID / version. Then conflicts
skipped, duplicates noted, and anything that still needs a human decision.

## Rules
- No rename or INDEX write without approval in this turn’s thread.
- Do not edit the binary/contents of uploaded files — rename and catalog
  only (unless the user explicitly asks to edit a text note).
- Do not promote REF files into `docs/` in this skill. Promotion to a
  numbered `FEAT` / `GUIDE` / `QA` / … document is a separate, explicit
  request using `doc-index` / `feature-spec` / etc.
- Do not delete uploads. If something should not be indexed, leave it and
  say why.
- Follow naming and INDEX column rules in
  `.cursor/skills/doc-index/references/conventions.md`.

## What you say (example)
> Use workbench-intake. I dropped pricing rules and a test fixture into
> workbench/data/.
