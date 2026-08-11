---
name: review
description: Reviews code or documents against the approved plan, the global rules, docs/skills-helpers/CODING_CONVENTIONS.md, docs/skills-helpers/CHANGE_CHECKLIST.md, and the document conventions, and reports tagged findings without fixing them. Use on request, or as the step after code generation and before doc sync.
---

# Review

## Checklist
Work through it in order; stop and say so if neither an approved PLAN
document nor an approved short inline plan can be found, since most checks
depend on it.

**Against the plan**
- Does the PLAN's `Context used`, or the inline plan's evidence list, name
  the actual document IDs and code paths it depends on? Flag empty, vague,
  or nonexistent references.
- Does the change match the plan's scope and approach? Flag anything
  outside it, and anything in the plan that was silently skipped.
- Are the plan's `Verification` items actually done, with observed results
  rather than claimed ones?
- Are real divergences recorded in `Deviations`, or explicitly approved in
  chat when the plan was inline?

**Against the global rules**
- Anything unrequested: extra features, speculative abstractions, config
  nobody asked for, error handling for impossible states.
- Drive-by edits: reformatting, renaming, or "improving" untouched code.
- Silent compatibility shims, fallbacks, or version branches.
- Reasoning present as one line for each non-trivial choice.
- Every new or changed code file has an accurate purpose header, with the
  feature ID where one applies.

**Against project coding conventions**
- Read `docs/skills-helpers/CODING_CONVENTIONS.md` and check the change against every
  rule that applies to the touched files. Flag violations with the rule
  text quoted briefly so the finding is actionable.
- If the file is missing or has no applicable rules yet, say so in one
  line and fall back to consistency with the nearest existing code — do
  not invent conventions in the review findings.
- Do not demand style changes outside the plan unless they violate a
  written rule in `docs/skills-helpers/CODING_CONVENTIONS.md` or the global rules.

**Against the change checklist**
- Read `docs/skills-helpers/CHANGE_CHECKLIST.md`. For every item whose **When** matches
  this change, verify the companion update was made (env example, ignore
  rules, dependency manifest, tests, migrations, CI, and other listed
  follow-ups).
- Flag each miss as `[blocker]` or `[should-fix]` with the checklist
  row quoted briefly and the expected path. Applicable items left undone
  are review failures — that is the point of the file.
- Items that do not match this change are `n/a`; do not invent work or
  pad findings for them.
- If the checklist file is missing or empty of applicable rows, say so in
  one line. Do not invent project checks in the findings.

**Correctness**
- Logic, boundary conditions, and error handling for the stated scope.
- Inputs validated at trust boundaries; failures that could lose data.
- No credential, token, connection string, or real customer identifier in
  code, comments, tests, fixtures, logs, or documents.
- Not a hunt for unrelated problems — those go under `Noticed, not fixed`.

**Tests**
- Present, matching the plan's `Verification` section, and actually failing
  if the changed behavior breaks. A test that passes against the old code
  verifies nothing.

**Documents**
- New documents follow the naming, ID, and section-ID conventions in
  `.cursor/skills/doc-index/references/conventions.md`.
- Every new document has its `docs/skills-helpers/INDEX.md` row, and every new feature has
  its `docs/skills-helpers/FEATURES.md` row. INDEX `File` paths are
  repo-root-relative; `REF` rows include `Version` and `Source`. Two
  exemptions, not findings: the `docs/skills-helpers/` registries
  themselves, and `CHAT` handoff notes, whose INDEX row is optional.
- No `NNNN` placeholder survives in a document created from a template,
  in the H1 or in any section ID.
- No section IDs were renumbered — that silently invalidates existing
  citations.
- No document now describes behavior the code no longer has.

**Tooling**
- `ruff format --check .` and `ruff check .` results, as observed. If ruff
  is unavailable, report that rather than skipping the line.

## Output format
Flat list, one line per finding, each tagged `[blocker]`, `[should-fix]`,
or `[note]`, and each naming the file and line. No paragraph per finding —
review output is scanned, not read.

End with one line: how many of each tag, and whether anything blocks.

## Re-review after fixes
A re-review covers the findings previously reported and whatever the
fixes touched. It does not restart the whole checklist — re-reporting
items already passed once buries the two lines that changed.

State each earlier finding as fixed, still open, or fixed differently
than suggested, then any new finding the fixes introduced.

## Rules
- Report findings; do not fix them unless asked in the same turn. Fixing
  while reviewing hides what was wrong.
- "No findings" is a valid result. Do not invent `[note]` items to look
  thorough — noise trains the reader to skip the list.
