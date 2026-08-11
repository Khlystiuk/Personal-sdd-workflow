---
name: doc-sync
description: Brings project documents back in line with finished work — updates plan status and deviations, feature status in docs/skills-helpers/FEATURES.md, docs/skills-helpers/INDEX.md rows, and flags documents the change invalidated. Use explicitly after work is reviewed and approved; never runs automatically after code generation.
---

# Doc Sync

The final checkpoint. Kept as a separate, user-invoked step so document
updates are deliberate and reviewable, instead of sprawling silently across
unrelated files during implementation.

## Steps
1. **Plan.** Set the `PLAN` document status to `done` (or `abandoned`, with
   the reason). Confirm `Deviations` records what actually differed. Update
   its `docs/skills-helpers/INDEX.md` row and date. Plans live under
   `docs/features-and-tasks/`.

   If the task ran on a short inline plan, there is no document to close
   and no INDEX row to update — say so in one line and continue with the
   steps below. Do not create a `PLAN` document retroactively just to
   have something to mark `done`; a plan written after the work records
   nothing that was actually decided in advance.
2. **Feature.** If the work implemented or changed a feature, update the
   `FEAT` document — behavior, acceptance criteria, and the
   `Implementation` section naming the modules that now hold it. Update the
   status and date in both the document and `docs/skills-helpers/FEATURES.md`, in the same
   turn.
3. **Invalidated documents.** For each `ARCH`, `API`, `GUIDE`, `ONBD`, or
   `QA` document the change contradicts, either correct it or mark it
   `stale` in `docs/skills-helpers/INDEX.md`. Marking it stale is
   acceptable; leaving it silently wrong is not.
4. **Newly undocumented things.** If the work introduced a component,
   interface, or test area with no document, propose which category it
   belongs in (`ARCH`, `API`, `GUIDE`, `QA`) and what it would be named.
   Do not create it without confirming — a document created on a guess
   about category is harder to find than no document.
5. **Lasting design.** If a decision in the plan's Decisions section must
   outlive this task as lasting structure, propose or update an `ARCH`
   document. Do not create a separate decision-record category — task
   decisions stay in the plan; durable structure stays in `ARCH`.
6. **Coding conventions.** If the work established or changed a lasting
   coding pattern (naming, layout, error handling, tests), propose adding
   or updating a rule in `docs/skills-helpers/CODING_CONVENTIONS.md`. Do not edit that
   file without confirmation — `code-gen` and `review` both trust it.
7. **Change checklist.** If the work revealed a companion step that is
   easy to forget next time (new env key pattern, ignore rule, manifest
   update, CI hook), propose adding or updating a row in
   `docs/skills-helpers/CHANGE_CHECKLIST.md`. Do not edit it without confirmation.
8. **Workbench.** If uncatalogued uploads remain in `workbench/`, remind
   the user to run `workbench-intake`. Do not rename or delete uploads
   here. Name any catalogued note that should be *promoted* into a real
   `docs/` document (separate from REF intake).

## Rules
- Editing a document means editing its content, not renumbering its section
  IDs. New sections take the next unused number even when inserted in the
  middle.
- Every touched document gets its `Updated` date set, in both the document
  and its index row.

## Report
One line per document: ID, what changed, and why. Then one line for
anything proposed but not created, so the user can decide.
