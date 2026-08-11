---
name: codebase-analysis
description: Analyzes an unfamiliar or existing codebase in staged passes and writes an ONBD onboarding document into docs/guides/ — tech stack, architecture, main features, end-to-end user flows when applicable, how to run it, conventions, and risks. Use when starting work on a codebase not yet documented, or when the user asks how a project works.
---

# Codebase Analysis

Produces one durable artifact: an `ONBD` document that answers "how does
this project work" for a human, and serves as the context source for every
later session so the analysis is paid for once.

## Step 0 — Check whether this is already done
Read `docs/skills-helpers/INDEX.md`. If an `ONBD` document exists, read it, then report
what is missing or out of date and ask whether to refresh it or write a new
one. Do not re-analyze a documented codebase from scratch.

## Step 1 — Shape, before any code
Run `scripts/survey.sh` from the repo root for the mechanical inventory
(size, languages, dependency files, entry points), then read only:
- the dependency and build files it found, in full — this is where the real
  tech stack and versions live
- `README`, `Makefile`, `Dockerfile`, `docker-compose.yml`, CI workflow
- the entry points it identified

Report the shape and stop. Confirm the entry points are the real ones
before spending tokens on tracing — a wrong entry point wastes the whole
next pass.

## Step 2 — Trace one real flow
Follow a single representative path end to end — one request, one command,
one job — from entry point through to its side effect or response. Read
only the files on that path.

Tracing one path teaches the actual layering, error handling, and
conventions. Reading every file in directory order costs far more and
teaches less.

Report the flow, then ask which additional flows are worth tracing.

## Step 3 — Inventory features and user flows
From routes, CLI commands, public interfaces, and test names, list the
user-visible capabilities: name, entry point, and where its code lives.

This is a list, not a set of documents. Do not create `FEAT` documents
here — propose them, and let the user decide which ones to register via the
`feature-spec` skill.

When the product has a user-facing surface, also sketch a few end-to-end
user journeys (actor, goal, steps, outcome, entry points) from what was
actually traced or documented. For libraries or packages with no product
UX, mark the template section `N/A` with a one-line reason.

## Step 4 — Write the document
Copy `.cursor/skills/doc-index/assets/ONBD-template.md`, fill it from what
you actually read, and save as `docs/guides/ONBD-NNNN-<slug>.md` — the
highest existing `ONBD-*` in `docs/guides/` plus one, ignoring `GUIDE-*`.
Fill it per **Filling a template** in
`.cursor/skills/doc-index/references/conventions.md`: replace every
`NNNN` in the H1 and in each section ID, and write `N/A` with a reason in
a section that does not apply rather than deleting it. `End-to-end user
flows` is last and repeatable — one heading per flow, continuing the `S`
sequence; do not invent journeys the code does not support.

Then add the `docs/skills-helpers/INDEX.md` row per
`references/conventions.md`, category `guides`, status `active`.

After the ONBD is written, propose seeding or updating
`docs/skills-helpers/CODING_CONVENTIONS.md` from patterns that are clearly dominant in
the code (mark them `observed`). Do not invent house style. Create the
file from
`.cursor/skills/doc-index/assets/CODING_CONVENTIONS-template.md` if it
is missing, and wait for approval before filling rules.

Also propose seeding or updating `docs/skills-helpers/CHANGE_CHECKLIST.md` with this
repo's real companion paths (dependency manifest name, env example file,
ignore file, test layout, migration tool). Create it from
`.cursor/skills/doc-index/assets/CHANGE_CHECKLIST-template.md` if
missing, and wait for approval before filling checks.

## Evidence rules
These exist because a confidently wrong onboarding document is worse than
none — it gets trusted and propagated.

- Versions and dependency names come from the dependency file. Never from
  memory.
- Commands come from a real config file, script, or README. If no verified
  run command exists, write "not documented in repo" instead of a plausible
  guess.
- Mark every inference as an inference. "Appears to use X, inferred from
  `path`" is useful; stating it as fact is not.
- Unanswered questions go in the `Unanswered` section. A listed gap is a
  correct result.
- Never copy a credential, token, connection string, or real customer
  identifier into the document. Name the mechanism and the config key.

## Token discipline
Report and stop between passes; each pass is an approval gate. Do not read
generated code, lock files, vendored dependencies, migrations, or test
fixtures unless a specific question requires it. Prefer reading one file
fully over grepping the same file five times.
