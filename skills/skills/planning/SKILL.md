---
name: planning
description: Gathers task-specific context and writes an evidence-based implementation plan in docs/features-and-tasks/. Use at the start of any non-trivial task, before code is written; it reads relevant project documents and code, records the context used, defines scope and verification, and stops for plan approval.
---

# Planning

One checkpoint, two phases: establish what is actually in the codebase,
then write the plan from that evidence. Record the evidence in the plan's
`Context used` section rather than only in chat.

## 1. Establish context
1. Restate the task in one sentence before reading anything.
2. Read `docs/skills-helpers/INDEX.md`. Read `docs/skills-helpers/FEATURES.md` if the task touches
   product behavior, then open only the documents whose descriptions match.
3. Read `docs/skills-helpers/CODING_CONVENTIONS.md` when the task will write or change
   code, so the plan can name any conventions that constrain the approach.
4. Read `docs/skills-helpers/CHANGE_CHECKLIST.md` when the task will write or change
   code, and fold applicable companion checks into `Verification` (env
   examples, ignore rules, dependency manifests, tests, and similar).
5. From the task and those documents, name the specific modules or paths
   the task plausibly touches, and search only those.
6. Record every document ID and code path used. These become the plan's
   `Context used`.

### Stop before writing the plan if
- A referenced file, document, dataset, or external specification is
  missing from the repository and not attached. Ask for it; never guess at
  its contents. For a large reference the task will keep needing, ask the
  user to place it in `workbench/data/`.
- Code contradicts a document. Report both and stop; which one is wrong is
  a decision for the user.
- The codebase is unfamiliar and undocumented. Propose `codebase-analysis`
  instead, because per-task discovery would repeat the same mapping work.
- The task implements or changes a product feature that has no `FEAT`
  document. Propose `feature-spec` first so behavior is agreed separately
  from implementation.

Otherwise continue to the plan in the same turn. Context gathering is not
a separate approval checkpoint.

### Context guardrails
- Do not scan the full repository when the index or task already narrows
  the search. If a full scan is necessary, say why first.
- Read a file once, fully, rather than grepping it repeatedly.
- For a genuinely trivial task — a typo or one-line fix in an obvious file
  — present a short inline plan instead of creating a `PLAN` document.
  Name the evidence read, exact change, out-of-scope boundary, and
  verification. It still requires approval before code is written.

## 2. Write the plan

### Output
Copy `.cursor/skills/doc-index/assets/PLAN-template.md` to
`docs/features-and-tasks/PLAN-NNNN-<slug>.md`, with the next unused `PLAN`
number taken from existing `PLAN-*` files in that folder (ignore `FEAT-*`
when counting). Fill in every section; delete none, and write `None` in
any that stays empty. Replace every `NNNN` placeholder with the real
number — the H1 and all ten section IDs — then grep the file for `NNNN`
to confirm none survived.

Register it in `docs/skills-helpers/INDEX.md` per
`.cursor/skills/doc-index/references/conventions.md` — category
`features-and-tasks`, status `draft` — and change the status to
`approved` when the user approves it. If the task implements or changes a feature, name the
`FEAT` ID in the header. A plan with no feature link needs a stated
reason.

### Content
- `Context used` names the real document IDs and code paths read and is
  never empty. Vague entries do not demonstrate that the plan is grounded.
- Keep each section short. A plan long enough to skim-read is a plan that
  will not be read.
- Every step in `Approach` names the files it touches and how it will be
  verified. Deciding verification before coding is what stops "done" from
  meaning "it ran once".
- One line of *why this approach* wherever a real alternative existed. No
  line needed where there was only one sensible option.
- Anything unresolved goes in `Assumptions` or `Open questions`, never
  buried in the approach. Prefer asking over assuming; every assumption is
  a question you chose not to ask.
- Name what is out of scope explicitly. That list is what prevents scope
  creep during implementation.
- Plan the smallest change that meets the goal, per rule 5 of the global
  rules. If a step exists to make a future change easier, delete it.

## Rules
- Do not write or edit code in this step, including "just scaffolding".
- Do not start `code-gen` until the user approves the plan or approves an
  edit to it.
- If reality diverges during implementation, update the plan file and
  record it in `Deviations` — never let the document and the actual work
  drift apart, because the plan is what the review checks against. For an
  inline plan, stop and get approval for the changed approach in chat.
