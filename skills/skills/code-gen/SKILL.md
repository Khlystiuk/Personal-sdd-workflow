---
name: code-gen
description: Writes or modifies code following an approved plan, docs/skills-helpers/CODING_CONVENTIONS.md, and docs/skills-helpers/CHANGE_CHECKLIST.md, checks current library APIs through context7 before calling them, adds the required file header comment, and reports what was verified. Use only after a plan is approved, never before.
---

# Code Generation

Implements an approved PLAN document or approved short inline plan. If
neither exists, stop rather than writing code from the task description.

## Project coding conventions
Read `docs/skills-helpers/CODING_CONVENTIONS.md` before writing or editing code. Follow
every rule that applies to the change. That file is the shared source for
project-specific naming, layout, error handling, testing, and other local
conventions — `review` checks the same list.

If the file is missing, empty, or a section that matters for this change
has no rules yet:
1. Match the nearest existing code in the files you touch.
2. Say so in the report under a `Conventions` line.
3. Do not invent a new house style and write it into the file unasked —
   propose additions during `doc-sync` or ask the user.

## Change checklist
Read `docs/skills-helpers/CHANGE_CHECKLIST.md` before reporting done. For every item
whose **When** matches this change, perform the companion update (or
confirm it is already done): env/example keys, `.gitignore`, dependency
manifests, tests, migrations, CI, and any project-specific rows.

Report each applicable item as `done` or `n/a (<reason>)`. If something
applicable could not be completed, say so explicitly — do not omit it.
`review` re-checks the same file.

If the checklist is missing or has no applicable rows, note that under a
`Change checklist` line. Do not invent project checks and write them into
the file unasked — propose additions during `doc-sync` or ask the user.

Never put real secrets into `.env` or any tracked file while satisfying
checklist items; use example/key-name updates only.

## Before calling an external library
Query context7 for that library's current documentation before writing the
call: `resolve-library-id` for the library name, then `query-docs` for the
specific API. Training data on library APIs goes stale, and a plausible
wrong signature costs more to debug than one lookup costs to run.

Use it for signatures, parameter names, and current recommended usage. Do
not use it for the standard library, for this project's own code, or for
general programming questions — read the code for those.

## Every file starts with a purpose comment
First line of every code file, per rule 9 of the global rules: one line
saying what the file does, plus its feature ID when one applies.

```python
"""Authenticates users and issues session tokens. [FEAT-0003]"""
```

Describe the file's responsibility, not its contents. "Authenticates users"
is useful; "contains the User class and helpers" is not — that is already
visible by scrolling.

Update this line when a file's responsibility changes. A stale header is
worse than none, because it gets trusted.

## While implementing
- Follow the plan's `Approach` step by step. If reality diverges enough to
  change the approach, stop and report. Do not improvise past it.
- Apply `docs/skills-helpers/CODING_CONVENTIONS.md`. Where it is silent, match the
  conventions already in the touched code — naming, layering, error
  handling, test style — even where you would do it differently.
- Rules 1, 4, and 5 of the global rules still apply: nothing unrequested,
  nothing out of scope, smallest version that satisfies the plan.
- Write the tests the plan's `Verification` section calls for as part of
  the step they verify, not afterwards.
- User-provided inputs and temporary non-code files belong in
  `workbench/data/`; free-form drafts and notes belong in
  `workbench/notes/`. Do not place shipped code or real tests there.

## Fixing review findings
Fixing findings from `review` needs no new plan when every fix stays
inside the approved plan's scope — that is the plan being satisfied, not
diverged from. Report the fixes the same way as any other change and
offer a re-review.

If a finding can only be fixed by going outside that scope, stop and say
so. It needs a plan update, or a new plan, before the code is written.
This is the one case where the plan's `Approach` is knowingly incomplete,
so it gets an explicit exception rather than being read as improvisation.

## Formatting and linting
An `afterFileEdit` hook runs `ruff format` and `ruff check --fix` on edited
Python files. It is intentionally silent and Cursor reads no output from
it, so it cannot be treated as proof of anything.

Before reporting done, run the check yourself and report the actual result:

```
ruff format --check . && ruff check .
```

If `ruff` is not installed, say "ruff not available, formatting
unverified". Never report clean lint you did not observe.

## Report format
Per file or logical unit: path, what changed, and one line of why where the
plan does not already make it obvious.

Then the definition-of-done check from rule 10: each item in the plan's
`Verification` section, and its actual result — command run, output, pass
or fail. Then the applicable `docs/skills-helpers/CHANGE_CHECKLIST.md` rows with
`done` / `n/a` / unmet. Anything you could not verify is listed as
unverified, not omitted.

Record any divergence from a PLAN document in its `Deviations` section
before reporting. For an inline plan, stop and get approval for the changed
approach before continuing.
