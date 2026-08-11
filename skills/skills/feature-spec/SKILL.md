---
name: feature-spec
description: Creates and maintains one FEAT document per project feature with a unique ID under docs/features-and-tasks/, and keeps docs/skills-helpers/FEATURES.md as the feature registry. Use when defining a new feature, changing what an existing feature does, or registering features found during codebase analysis.
---

# Feature Specification

One feature, one ID, one document, one registry row. A `FEAT` document
describes what the system does from the outside and stays accurate for the
life of the feature — unlike a `PLAN`, which describes one build and goes
stale the moment it ships. Both live in `docs/features-and-tasks/`.

## Creating a feature document
1. Read `docs/skills-helpers/FEATURES.md`. If the capability is already registered,
   update that document instead of adding a second ID for the same thing.
   Overlapping features are the main way this registry stops being useful.
2. Take the next unused `FEAT` number from `docs/features-and-tasks/` —
   highest existing `FEAT-*` plus one, never guessed. Ignore `PLAN-*`
   files when counting.
3. Copy `.cursor/skills/doc-index/assets/FEAT-template.md` to
   `docs/features-and-tasks/FEAT-NNNN-<slug>.md` and fill it in, per
   **Filling a template** in
   `.cursor/skills/doc-index/references/conventions.md`: replace every
   `NNNN` in the H1 and in each section ID, and write `None` in a section
   that stays empty rather than deleting it.
4. Add a row to `docs/skills-helpers/FEATURES.md` and a row to
   `docs/skills-helpers/INDEX.md`, both per
   `.cursor/skills/doc-index/references/conventions.md` — category
   `features-and-tasks`, status `proposed`.
5. Present the document for approval before it is treated as agreed
   behavior. Set status `proposed` until then, `active` after.

## Content rules
- Describe behavior, not implementation. If a sentence names a class,
  library, or database table, it probably belongs in an `ARCH` document.
- Acceptance criteria are numbered and independently checkable. "Works
  correctly" is not a criterion; "returns 401 when the token is expired"
  is.
- Every edge case gets a defined behavior, or an explicit "undefined —
  needs a decision". Never invent an answer to fill the table.
- Split a feature when it has two independent sets of acceptance criteria
  that could ship separately. Merge two features when neither can ship
  without the other.

## Splitting one feature per file
Each feature is a separate file so a task can load exactly the feature it
touches instead of one large document covering everything. That only holds
if the `Dependencies` section is accurate, so keep it current — it is what
tells the next session which *other* files it also needs.

## Maintaining the registry
`docs/skills-helpers/FEATURES.md` is the entry point, so it must stay complete:
- Every `FEAT-*.md` file in `docs/features-and-tasks/` has exactly one row.
- Status changes go in the registry and in the document on the same turn,
  never one without the other.
- A deprecated feature keeps its row and its file, marked `deprecated`
  with a link to its replacement. Deleting it breaks existing citations.

## Linking to code
As a feature is implemented, record its modules in the `Implementation`
section, and tag each code file with the feature ID in its header comment
per rule 9 of the global rules. That gives a two-way link: registry to
code, and code back to its specification.
