# Using the workflow

**Status:** active  
**Category:** GUIDE

Day-to-day guide for working with the AI agent: what rules and skills do,
how to invoke each stage, and a full walkthrough.

## 1. The idea in one breath

Two mechanisms do the work here, and you only ever deal with one of them directly.

- **Rules** (`.cursor/rules/00-global.mdc`) are always on. You never call them.
  They are the floor every reply stands on: the agent asks instead of
  guessing, stops and reports at fixed checkpoints instead of running off
  with the task, stays inside what you approved, and writes a one-line
  reason for every non-obvious choice.
- **Skills** (`.cursor/skills/<name>/SKILL.md`) are on demand. You call one
  by name — "use planning", "use review" — and it runs one stage of work:
  gather context, write a plan, write code, check it, close the paperwork.

Together they turn "explain the whole project again, then hope the agent
does the right thing" into a short, repeatable sequence: each stage
produces one written artifact (a plan, a report, a findings list), you
approve it, the next stage starts from that artifact instead of from
scratch. Nothing is guessed, nothing is re-explained in the next chat, and
every decision has a paper trail you can point back to later.

Two more things this buys you:

- **Every document stays tracked, never junk.** Each plan, feature, guide,
  or upload gets one ID and one row in `docs/skills-helpers/INDEX.md`.
  There is no file sitting around with no explanation, no duplicate of
  the same content under a different name, no "what is this document
  for?" moment months later. Because that one-row description is enough
  to judge relevance, no skill has to open and read every document's
  full content to find the right one — it costs one small table to
  check, not a token-hungry search through the whole repo.
- **The skill set stays minimal on purpose.** Only four skills are needed
  to carry a coding task start to finish: `planning` → `code-gen` →
  `review` → `doc-sync` — plan, develop, review, update documentation.
  Everything else (`codebase-analysis`, `feature-spec`, `doc-index`,
  `workbench-intake`, `chat-summary`) is optional support you reach for
  only when its specific trigger applies, not an extra step every task
  has to pay for.

---

## 2. The flow, at a glance

Read each line as `skill name > what it produces`. Follow the arrows
top to bottom for one coding task — that sequence matters, skills further
down assume the ones above already ran.

```
MAIN FLOW — one coding task, top to bottom

codebase-analysis   >  ONBD doc: how the project works
                        (only the first time you touch an undocumented codebase)
        │
        ▼
feature-spec         >  FEAT doc: approved behavior + acceptance criteria
                        (only when product behavior is new or changing)
        │
        ▼
planning              >  PLAN doc: approved implementation plan
        │
        ▼
code-gen               >  code + chat report: what changed, how it was verified
        │
        ▼
review                  >  findings list: blocker / should-fix / note
        │
        ▼
doc-sync                 >  FEAT / PLAN / INDEX brought up to date

──────────────────────────────────────────────────────────────
SIDE SKILLS — called whenever they're needed, not part of the sequence above

doc-index            >  applied INSIDE the skills above, every time one
                         creates a document (picks the ID, template, INDEX row) —
                         you rarely call it yourself
workbench-intake      >  REF-* rows in INDEX.md for files you dropped in workbench/
chat-summary           >  a CHAT-* handoff note so a new chat can pick up where
                          this one left off
```

You approve after every arrow in the main flow: the plan, the code
report, the findings, and the doc changes are each a separate stop. The
agent does not move to the next line on its own.

### Cheat sheet

| Step | You say | Produces | You approve |
|---|---|---|---|
| 0 | `Use codebase-analysis` | ONBD doc | Entry point + doc |
| 1 | `Use feature-spec` | FEAT doc | Behavior spec |
| 2 | `Use planning for FEAT-0001` | PLAN doc | Plan |
| 3 | `Use code-gen, follow PLAN-0001` | Code + report | Code report |
| 4 | `Use review against PLAN-0001` | Findings list | Findings |
| 5 | `Use doc-sync for PLAN-0001` | Updated docs | Doc changes |

Skip steps that do not apply. Section 4 below walks through all six on a
toy feature.

---

## 3. Where things live

Repository layout, folder purposes, and the installed vs GitHub tree:
[GUIDE-0003-repo-layout.md](GUIDE-0003-repo-layout.md).

Protected registry files (`INDEX`, `FEATURES`, `CODING_CONVENTIONS`,
`CHANGE_CHECKLIST`) — what they are and how to maintain them:
[../skills-helpers/README.md](../skills-helpers/README.md).

---

## 4. "Hello world" walkthrough — every main-flow skill, in order

Scenario: you want a button that shows "Hello world" when clicked. The
feature itself doesn't need six skills — it's used here on purpose, to show
what each one does and in what order, even where it's more process than a
toy feature deserves. On a real task you'd skip the steps that don't apply
(see the "when" line at each step).

### Step 0 — Understand the codebase → `codebase-analysis`

**When:** first time working in an undocumented codebase. Skip on a
project you already know, or one with a current `ONBD` doc.

**You say:** `Use codebase-analysis, I'm starting on this project.`

**What it does:**
1. Checks `docs/skills-helpers/INDEX.md` for an existing `ONBD` — none found, so it proceeds.
2. Runs `scripts/survey.sh`, reads the dependency/build files, README, entry points. Reports the shape and stops for you to confirm the entry point is real.
3. Traces one real flow end to end (e.g. the page that will hold the button) and reports it.
4. Lists user-visible features it can see, as candidates for `feature-spec` — it does not create `FEAT` docs itself.
5. Writes `docs/guides/ONBD-0001-project-overview.md` and adds its `INDEX.md` row.
6. Proposes seeding `docs/skills-helpers/CODING_CONVENTIONS.md` and `CHANGE_CHECKLIST.md` from patterns it saw, and waits for your approval before filling either.

**Result:**

| Artifact | Example |
|---|---|
| Onboarding doc | `docs/guides/ONBD-0001-project-overview.md` |
| Index row | `ONBD-0001` in `docs/skills-helpers/INDEX.md` |
| Proposed seeds | draft rows for `CODING_CONVENTIONS.md` / `CHANGE_CHECKLIST.md` |

**You reply:** confirm the entry point/flow when asked, then `Approved` for the doc and any seed rows you want kept.

### Step 1 — Define the behavior → `feature-spec`

**When:** the task introduces or changes user-visible behavior. Skip if an existing `FEAT` already covers it.

**You say:** `Use feature-spec. New feature: a button that on click shows a "Hello world" message.`

**What it does:**
1. Reads `docs/skills-helpers/FEATURES.md` / `docs/features-and-tasks/` so it doesn't reuse an ID.
2. Takes the next ID, `FEAT-0001`.
3. Writes `docs/features-and-tasks/FEAT-0001-hello-world-button.md` from the template: purpose, scope, behavior, acceptance criteria, edge cases.
4. Adds rows to `docs/skills-helpers/FEATURES.md` and `docs/skills-helpers/INDEX.md`, status `proposed`.
5. Stops and asks you to approve.

**Result:**

| Artifact | Example |
|---|---|
| Feature doc | `docs/features-and-tasks/FEAT-0001-hello-world-button.md` |
| Registry row | `FEAT-0001` in `docs/skills-helpers/FEATURES.md` |
| Index row | same ID in `docs/skills-helpers/INDEX.md` |

**You reply:** `Approved` (or clarify: "use a toast, not an alert") → status becomes `active`.

### Step 2 — Plan → `planning`

**When:** the task (and any required `FEAT`) is approved; no code yet.

**You say:** `Use planning for FEAT-0001.`

**What it does:**
1. Reads `docs/skills-helpers/INDEX.md`, `FEATURES.md`, `FEAT-0001`, `CODING_CONVENTIONS.md`, `CHANGE_CHECKLIST.md`, and the relevant code paths.
2. Writes `docs/features-and-tasks/PLAN-0001-hello-world-button.md`, linked to `FEAT-0001`: scope, decisions with a one-line why, a numbered approach with files touched, verification steps, risks, and open questions.
3. Registers it in `docs/skills-helpers/INDEX.md` as `draft`.
4. Stops for approval. Writes no application code.

**Result:** in scope — button + click handler + message. Out of scope —
styling system, i18n, new dependencies. Decision — plain `alert` for v1,
simplest option that satisfies the acceptance criteria.

**You reply:** `Plan approved` → status `approved`. Only then does code-gen start.

### Step 3 — Build → `code-gen`

**When:** the plan is approved.

**You say:** `Use code-gen, follow PLAN-0001.`

**What it does:**
1. Implements the plan's steps only.
2. Follows `docs/skills-helpers/CODING_CONVENTIONS.md` and performs the applicable rows of `docs/skills-helpers/CHANGE_CHECKLIST.md`.
3. Checks any library API it needs through context7 before calling it.
4. Adds the one-line purpose header to new/changed files, e.g. `"""Renders the hello-world demo button. [FEAT-0001]"""`.
5. Reports what changed, how it was verified, and checklist rows as `done` / `n/a`.
6. Stops — no review, no doc-sync unless you ask for it.

**Result:**

| Artifact | Example |
|---|---|
| Code | `src/components/HelloButton.tsx` (+ tests if the plan asked for them) |
| Chat report | files touched, verification run, checklist status |

**You reply:** `Proceed to review`, or ask for a small fix still inside the plan.

### Step 4 — Review → `review`

**When:** after the code-gen report, before calling it done.

**You say:** `Use review against PLAN-0001.`

**What it does:** checks plan conformance, the global rules,
`CODING_CONVENTIONS.md`, and `CHANGE_CHECKLIST.md`. Outputs a flat tagged
list — it does not fix anything itself.

**Result:**
```
[blocker] HelloButton.tsx:12 — message is "Hello World" (capital W), FEAT says "Hello world"
[note] App.tsx unused import left by change — pre-existing? (should-fix if yours)
```
or `No findings. 0 blocker / 0 should-fix / 0 note.`

**You reply:** `Fix blockers` (code-gen fixes, then review again if you want), or `Approved, doc-sync`.

### Step 5 — Close the docs → `doc-sync`

**When:** you explicitly accept the work. Never runs on its own.

**You say:** `Use doc-sync for PLAN-0001 / FEAT-0001.`

**What it does:**
1. Marks the plan `done` and updates its `INDEX.md` row.
2. Points the feature doc's implementation section at the real files; updates `FEATURES.md` status.
3. Flags any other doc the change made stale (`ARCH`, `API`, `GUIDE`, `QA` — usually none for a feature this small).
4. Proposes updates to `CODING_CONVENTIONS.md` or `CHANGE_CHECKLIST.md` only if the task revealed a lasting pattern — never edits them without your OK.
5. Reports one line per document changed.

**Result:**

| Artifact | Change |
|---|---|
| `PLAN-0001-….md` | status → `done` |
| `FEAT-0001-….md` | implementation paths filled in |
| `docs/skills-helpers/FEATURES.md` / `INDEX.md` | status + dates updated |

That closes the loop: understand → specify → plan → build → check → sync,
with your approval at every stage boundary.

---

## 5. The rest of the skills

These three sit outside the plan → build → review → sync sequence in
section 4. You call them when their trigger happens, not on a fixed step.

### `doc-index` — name, find, or file a document

**When:** you need to find an existing document, or you're creating one
directly rather than through another skill (an `ARCH` note, for
instance). Most of the time you don't call it — it runs automatically
inside `feature-spec`, `planning`, `codebase-analysis`, and `doc-sync`
whenever they write a document.

**How to use it:**
> Use doc-index to find the plan about rate limiting.

> Use doc-index to create an ARCH doc for the new caching layer.

It reads `docs/skills-helpers/INDEX.md` first (never searches the repo
before that), then either returns the matching row or picks the next ID,
copies the right template from `.cursor/skills/doc-index/assets/`, fills
it, and adds the `INDEX.md` row.

### `workbench-intake` — catalog files you dropped in `workbench/`

**When:** you've put business docs, specs, fixtures, or notes into
`workbench/data/` or `workbench/notes/` and want them renamed and
searchable.

**How to use it:**
> Use workbench-intake.

It lists uncatalogued files, checks for duplicates, and proposes
`REF-NNNN-kebab-slug.ext` renames with the original filename kept as
`Source` — then stops for your approval. After you approve, it renames
the files in place and adds their `INDEX.md` rows.

### `chat-summary` — hand a long chat to a fresh one

**When:** the current chat has grown long and you need to continue the
same task in a new chat without re-explaining it. Works mid-plan, mid
code-gen, mid review — any phase.

**How to use it:**
> Use chat-summary. We're mid code-gen on PLAN-0003; I need to switch chats.

It writes `workbench/notes/CHAT-NNNN-<slug>.md` with the goal, current
phase, key decisions, and ordered next steps, then asks you to approve
the handoff. In the new chat:
> Read `workbench/notes/CHAT-0001-rate-limit-handoff.md` and continue from Next steps. Use code-gen for PLAN-0003.
