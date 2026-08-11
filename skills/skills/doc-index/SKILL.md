---
name: doc-index
description: Owns document naming, IDs, section IDs, folder layout, and the docs/skills-helpers/INDEX.md lookup table. Use whenever creating, renaming, searching for, or citing a project document — architecture notes, guides, onboarding overviews, plans, feature specs, API references, QA coverage docs, or REF workbench attachments (with workbench-intake for batch upload cataloguing).
---

# Doc Index

`docs/skills-helpers/INDEX.md` is the lookup table for every project document. It exists
so a session can find the right document by reading one small table
instead of opening or searching many files.

## Finding a document
1. Read `docs/skills-helpers/INDEX.md`. Match on the Description column.
2. If the topic is a product feature, check `docs/skills-helpers/FEATURES.md` too.
3. If the topic is project coding style (naming, layout, errors, tests),
   read `docs/skills-helpers/CODING_CONVENTIONS.md` — it is not an INDEX row.
4. If the topic is companion finish checks (env, ignore rules, dependency
   manifests, migrations, CI follow-ups), read `docs/skills-helpers/CHANGE_CHECKLIST.md`
   — it is not an INDEX row.
5. Only if none of those have it, search the repo — and report that the
   index was missing an entry.

Never search the repo for documentation before reading the index.

## Creating a document
1. Read `docs/skills-helpers/INDEX.md` first. If an existing document covers the topic,
   extend it instead of creating a near-duplicate.
2. Pick the category and the next unused number for it — see
   `references/conventions.md` for the prefix table and numbering rule.
   Number sequences are per prefix even when prefixes share a folder
   (`FEAT`/`PLAN` in `features-and-tasks/`, `ONBD`/`GUIDE` in `guides/`).
   `REF` numbers are counted across `workbench/data/` and
   `workbench/notes/` by the `workbench-intake` skill.
3. Copy the matching template from `assets/` rather than inventing a
   structure. (`REF` has no template — intake renames the upload in place;
   `CHAT` uses `.cursor/skills/chat-summary/assets/`.)
4. Fill it per **Filling a template** in `references/conventions.md`:
   replace every `NNNN` with the real number in the H1 and in each
   section ID, keep empty sections with `None`, and let repeatable
   sections stay last. Grep the finished file for `NNNN` before reporting
   it written. (`REF` and `CHAT` have no section IDs.)
5. Add one row to `docs/skills-helpers/INDEX.md`. This is mandatory: a document missing
   from the index is invisible to every future session. Use repo-root-relative
   `File` paths. Category is the docs folder name, or `workbench-data` /
   `workbench-notes` for `REF`. Fill `Version` and `Source` for `REF`;
   use `—` for other prefixes unless meaningful.

## Citing a document
Cite by ID, not by prose description: `FEAT-0003`, `PLAN-0012`,
`REF-0001`, or `ARCH-0002-S3` for one section of a docs document. Section
IDs are stable, so a citation stays valid as the document grows.

## Rules
- Document-worthy content goes in a tracked file, not only in chat.
- Descriptions in `docs/skills-helpers/INDEX.md` stay at 15 words or fewer. The table is
  read to decide what to open, so it has to stay cheap to read.
- If a document goes stale during a task, note it in your report and
  update it in the `doc-sync` step with approval — not silently mid-task.
- There is no ADR / decisions category. Task decisions go in the PLAN;
  lasting structure goes in ARCH.
- Never delete files under `docs/skills-helpers/` without an explicit user
  request. If `INDEX.md`, `FEATURES.md`, `CODING_CONVENTIONS.md`, or
  `CHANGE_CHECKLIST.md` is missing, recreate from `assets/` templates or
  the standard scaffold and report the restore (global rule 12).

## Reference
- `references/conventions.md` — ID prefixes, numbering, section IDs,
  folder layout, index and registry table formats,
  `docs/skills-helpers/` protection,
  `docs/skills-helpers/CODING_CONVENTIONS.md`,
  `docs/skills-helpers/CHANGE_CHECKLIST.md`, `workbench/` rules.
- `assets/` — templates for each document category, plus
  `CODING_CONVENTIONS-template.md` and `CHANGE_CHECKLIST-template.md`.
  Templates are not the live registries; live files live under
  `docs/skills-helpers/`.
