# Document Conventions

Loaded on demand by the `doc-index` skill. Everything here is mechanical:
follow it exactly rather than improvising a variation.

## Categories and ID prefixes

| Prefix | Folder | Holds | Lifespan |
|---|---|---|---|
| `ONBD` | `docs/guides/` | Codebase analysis / project overview for onboarding | Long |
| `GUIDE` | `docs/guides/` | How-to and runbooks | Long |
| `ARCH` | `docs/architecture/` | System and component design | Long |
| `FEAT` | `docs/features-and-tasks/` | One feature: behavior and acceptance criteria | Long |
| `PLAN` | `docs/features-and-tasks/` | Implementation plan for one coding task | Short, retired when done |
| `API` | `docs/api/` | Endpoint and interface reference | Long |
| `QA` | `docs/qa/` | Test strategy, coverage notes, suite maps, QA artifacts | Long |
| `REF` | `workbench/data/` or `workbench/notes/` | Catalogued user uploads (attachments, specs, fixtures, notes) | Long |
| `CHAT` | `workbench/notes/` | Session handoff notes written by `chat-summary` | Short, superseded by the next handoff |

`FEAT` and `PLAN` share one folder on purpose: features and their coding
tasks live together. They keep separate ID prefixes because a feature
outlives many plans — one `FEAT` accumulates several `PLAN` documents
over its life.

`ONBD` and `GUIDE` share `docs/guides/`: onboarding overviews and how-tos
are both operational guidance. They keep separate prefixes so an overview
is not confused with a runbook.

`QA` documents describe how the project is tested and what is covered.
Executable tests stay in the project's test directory; `docs/qa/` holds
the durable write-ups (strategy, coverage summaries, suite inventories),
not the test code itself and not raw one-off coverage dumps.

`REF` attachments are user uploads catalogued by the `workbench-intake`
skill. They stay under `workbench/` after rename; they are not `docs/`
documents and have no section IDs. Raw uncatalogued uploads may exist
until intake runs.

`CHAT` notes are written by the `chat-summary` skill, not uploaded, so
they arrive already named and are never renamed to `REF`. Like `REF`
they live under `workbench/`, are not `docs/` documents, and have no
section IDs. An `INDEX.md` row is optional — the note works when
@-referenced by path — so a missing row is not a review finding.

There is no `ADR` / `docs/decisions/` category. Task-level decisions are
recorded in the `PLAN` document (Approach / Decisions). Lasting structural
choices that outlive one task belong in an `ARCH` document.

`PLAN` is separate from `FEAT` on purpose: a plan describes how something
will be built once and goes stale immediately after, while a feature
document describes what the system does and must stay accurate.

## File naming

```
PREFIX-NNNN-kebab-slug.md
```

Examples: `FEAT-0003-user-authentication.md`,
`PLAN-0012-add-rate-limiting.md`, `ONBD-0001-project-overview.md`,
`GUIDE-0002-local-setup.md`, `QA-0001-auth-coverage.md`,
`REF-0001-pricing-rules.pdf`, `CHAT-0001-rate-limit-handoff.md`.

- `NNNN` is a four-digit number, counted **per prefix**, starting at
  `0001`. Sharing a folder does not merge number sequences: the next
  `PLAN` is the highest `PLAN-*` in `features-and-tasks/` plus one, not
  the highest file of any type. For `REF`, count across both
  `workbench/data/` and `workbench/notes/`. For `CHAT`, count within
  `workbench/notes/` only.
- Numbers are never reused, even after a document is deleted or
  superseded, so an old citation can never point at different content.
- The slug is 2–5 words describing the actual topic, not a ticket name.
- To find the next number: list the folder(s) for that prefix and add one
  to the highest existing number. Never guess.
- `REF` files keep their original extension:
  `REF-NNNN-kebab-slug.<ext>`.

## Section IDs

Every heading below the H1 ends with its section ID in square brackets:

```markdown
# FEAT-0003 — User Authentication

## Purpose [FEAT-0003-S1]
## Behavior [FEAT-0003-S2]
### Sign-in flow [FEAT-0003-S3]
## Acceptance criteria [FEAT-0003-S4]
```

- The H1 needs no ID; the document ID identifies it.
- Numbering is sequential in document order at first write, and counts
  across all heading levels — one `S` sequence per document, not one per
  level.
- **Never renumber.** When inserting a heading later, give it the next
  unused number even though it appears out of order in the file. Stable
  IDs are the whole point: a citation written six months ago must still
  resolve to the same text.
- IDs are on headings, not paragraphs. A heading is the smallest unit
  worth citing; per-paragraph IDs would add noise for citations nobody
  makes.

## Filling a template

Templates in `.cursor/skills/doc-index/assets/` use `NNNN` as a
placeholder. Three mechanical rules apply to every document created from
one; a half-filled template looks plausible and breaks citations
silently, which is why they are stated here rather than repeated in each
skill.

1. **Substitute every `NNNN`.** Replace it with the document's real
   four-digit number in the H1 *and* in every section ID. A `PLAN`
   document has ten of them. Search the finished file for `NNNN` before
   reporting the document written — any hit is a defect.
2. **Never delete a section.** An empty section keeps its heading and
   its ID, with `None` or `N/A` plus a one-line reason as its body.
   Deleting it turns every existing citation to that ID into a dangling
   reference — worse than the renumbering this file already forbids.
3. **Repeatable sections come last.** Where a template has a section
   meant to be repeated — one heading per API operation, per user flow —
   it sits at the end of the document, and further repetitions continue
   the `S` sequence from there. Nothing may sit below a repeatable
   section, because the second repetition would collide with it. Keep
   this in mind when writing a new template.

## docs/skills-helpers/

Fixed well-known registries used by skills. Kept in their own folder so
they are not mixed with everyday `FEAT` / `PLAN` documents and are harder
to delete by accident.

| File | Role |
|---|---|
| `INDEX.md` | Lookup table for every numbered document |
| `FEATURES.md` | Feature registry |
| `CODING_CONVENTIONS.md` | Project coding style |
| `CHANGE_CHECKLIST.md` | Companion finish checks |
| `README.md` | Explains the folder; do not delete |

**Protection:** never delete, empty, rename, or move these files without
an explicit user request for that action. If a file is missing, recreate
it from `assets/` templates when available, or restore the standard
scaffold for `INDEX.md` / `FEATURES.md`, and report the restore. Editing
contents (new rows, new rules) is normal and required by skills.

File paths in `INDEX.md` `File` column are relative to the **repository
root** (e.g. `docs/features-and-tasks/FEAT-0001-….md`,
`workbench/data/REF-0001-….pdf`), not relative to `skills-helpers/`.

## docs/skills-helpers/INDEX.md format

| ID | File | Category | Description | Status | Version | Source | Updated |
|---|---|---|---|---|---|---|---|
| `PLAN-0012` | `docs/features-and-tasks/PLAN-0012-add-rate-limiting.md` | features-and-tasks | Add rate limiting to login endpoint | done | — | — | 2026-07-30 |
| `ONBD-0001` | `docs/guides/ONBD-0001-project-overview.md` | guides | Stack, run commands, architecture sketch | active | — | — | 2026-07-30 |
| `REF-0001` | `workbench/data/REF-0001-pricing-rules.pdf` | workbench-data | Vendor pricing rules for checkout | active | 1.0 | `Pricing Rules FINAL.pdf` | 2026-07-30 |

- Description: 15 words maximum, states the content, not the fact that
  the document exists.
- Rows sorted by ID.
- `Updated` is `YYYY-MM-DD`, the date the content last changed.
- `Category` matches the docs folder name (`guides`, `architecture`,
  `features-and-tasks`, `api`, `qa`), or `workbench-data` /
  `workbench-notes` for `REF` attachments.
- `Version`: required for `REF` (e.g. `1.0`). For other prefixes use `—`
  unless a version is meaningful.
- `Source`: for `REF`, the exact original upload basename. For other
  prefixes use `—`.
- `File` is always repo-root-relative.

Status values by category:

| Category / prefix | Allowed status |
|---|---|
| `PLAN` | `draft` (written, not approved), `approved` (may be coded), `done`, `abandoned` (with a reason) |
| `FEAT` | `proposed` (not yet approved), `active` (agreed, in use or in progress), `done` (built and verified), `deprecated` |
| Others (`ONBD`, `GUIDE`, `ARCH`, `API`, `QA`, `REF`, `CHAT`) | `active`, `stale`, `deprecated` |

`deprecated` documents stay in place with a link to their replacement —
deleting them breaks existing citations.

## docs/skills-helpers/FEATURES.md format

The feature registry, maintained by the `feature-spec` skill. Plans are
not listed here; they appear only in `docs/skills-helpers/INDEX.md`.

| ID | Feature | Doc | Status | Depends on | Updated |
|---|---|---|---|---|---|
| `FEAT-0003` | User authentication | `docs/features-and-tasks/FEAT-0003-user-authentication.md` | active | `FEAT-0001` | 2026-07-30 |

## docs/skills-helpers/CODING_CONVENTIONS.md

Project-specific coding rules (naming, layout, errors, tests, and other
local house style). Not a numbered `GUIDE` or `ARCH` document: like
`FEATURES.md` and `INDEX.md`, it is a fixed well-known path so `code-gen`
and `review` can load the same list without an ID lookup.

- Create it at `docs/skills-helpers/CODING_CONVENTIONS.md` from
  `.cursor/skills/doc-index/assets/CODING_CONVENTIONS-template.md` if
  missing.
- It is not listed as a row in `docs/skills-helpers/INDEX.md` (same treatment as
  `FEATURES.md`).

Maintenance rules live here, not in the file itself, because the file is
read on every coding task and guidance for its human maintainer would be
paid for on each one:

- Maintained by developers and the assistant together. Prefer short,
  checkable rules over essays.
- Mark each rule `observed` (already dominant in the codebase) or
  `decided` (team choice, not yet universal).
- Add a rule when the team decides it, or when `codebase-analysis` or
  `doc-sync` proposes promoting an observed pattern that should stick.
  Both must ask before writing to the file.
- Remove or rewrite a rule when the codebase stops following it. A stale
  convention is worse than none.
- Where the file is silent, `code-gen` and `review` match the nearest
  existing code and say so — neither invents house style.
- Do not put document naming, IDs, or folder layout here — that stays in
  this file (`conventions.md`).
- Do not put one-off task instructions here — those belong in a `PLAN`.

## docs/skills-helpers/CHANGE_CHECKLIST.md

Project-specific companion checks for a finished change (env example keys,
`.gitignore`, dependency manifests, tests, migrations, CI, and similar
easy-to-miss follow-ups). Fixed well-known path so `code-gen` and
`review` load the same list.

- Create it at `docs/skills-helpers/CHANGE_CHECKLIST.md` from
  `.cursor/skills/doc-index/assets/CHANGE_CHECKLIST-template.md` if
  missing.
- It is not listed as a row in `docs/skills-helpers/INDEX.md`.

Applying it, for the same reason as above:

- Each row has a **When** condition. For every row whose **When** matches
  the change, do it or confirm it was already done. Rows that do not
  match are skipped, not padded into reports or findings.
- Report each applicable row as `done`, `n/a (<reason>)`, or `missing`.
- Never require real secrets in the checklist or in files updated for it.
  Env rows mean example files and key names only.

Maintenance rules:

- Maintained by developers and the assistant together. Prefer short,
  conditional checks over essays.
- Mark each check `observed` or `decided`.
- Add a check when the team keeps forgetting the same follow-up, or when
  `codebase-analysis` or `doc-sync` proposes promoting an observed habit.
  Both must ask before writing to the file.
- Name real paths for this repo (`requirements.txt`, `pyproject.toml`,
  `.env.example`) rather than leaving generic placeholders once known.
- Remove checks the project no longer needs. A stale checklist trains
  people to skip the whole file.
- Do not put coding style here — that stays in `CODING_CONVENTIONS.md`.
- Do not put plan-specific verification here — that stays in each `PLAN`.

## workbench/

User-provided inputs and free-form documents:

```
workbench/
  data/          attached files: datasets, exports, specs, media, samples
  notes/         free-form notes, drafts, meeting notes, ideas
```

Rules:
- Raw uploads need no ID until `workbench-intake` catalogues them as
  `REF-NNNN-…` and adds an INDEX row.
- Catalogued `REF` files stay in the same `data/` or `notes/` folder;
  they appear in `docs/skills-helpers/INDEX.md` with `Version` and
  `Source` (original filename).
- `CHAT-NNNN-…` handoff notes in `notes/` are agent output, not uploads.
  `workbench-intake` never renames them; it may add an INDEX row under
  their existing `CHAT` ID if the user asks.
- Nothing in `workbench/` may be imported by shipped code. Real tests
  belong in the project's test directory.
- Treat uploaded files as user-owned inputs; do not edit, move, or delete
  them without an explicit request. Renames happen only via approved
  `workbench-intake`.
- If a note becomes durable project documentation, promote it: rewrite it
  as a proper `docs/` document with an ID and index it — that is separate
  from REF intake.
