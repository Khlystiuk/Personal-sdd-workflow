# ONBD-NNNN — <Project or Subsystem> Overview

**Analyzed at commit:** <sha or date>
**Confidence:** what was read directly vs. inferred.

Stored under `docs/guides/` alongside how-to `GUIDE` documents. Use the
`ONBD` prefix so overviews stay distinct from runbooks.

## What this project does [ONBD-NNNN-S1]
Two or three sentences a new developer could repeat back. The problem it
solves and for whom.

## How to run it [ONBD-NNNN-S2]
Exact commands for install, run, and test, taken from real config files —
never invented. Note anything that could not be verified.

## Tech stack [ONBD-NNNN-S3]
| Layer | Choice | Version | Where declared |
|---|---|---|---|

Versions come from the dependency file, not from memory.

## Architecture [ONBD-NNNN-S4]
The main components and how a request or job flows through them. Name real
modules and paths.

## Directory map [ONBD-NNNN-S5]
| Path | Responsibility |
|---|---|

Top two levels only. Deeper detail belongs in an `ARCH` document.

## Main features [ONBD-NNNN-S6]
| Feature | Entry point | Notes |
|---|---|---|

Candidates for `FEAT` documents; registering them is a separate step.

## Data and state [ONBD-NNNN-S7]
Stores, schemas, migrations, caches, external state. Where the source of
truth for each lives.

## External dependencies [ONBD-NNNN-S8]
Third-party services, APIs, queues. How credentials reach the app — name
the mechanism, never the values.

## Conventions in use [ONBD-NNNN-S9]
Patterns the codebase already follows: naming, layering, error handling,
testing, formatting. New code matches these.

Lasting rules that should govern `code-gen` and `review` belong in
`docs/skills-helpers/CODING_CONVENTIONS.md` (mark them `observed` when promoted). Keep
this ONBD section as the analysis snapshot; do not treat it as the live
rule list.

## Risks and rough edges [ONBD-NNNN-S10]
Fragile areas, missing tests, dead code, unclear ownership. Observations
only — no fixes.

## Unanswered [ONBD-NNNN-S11]
What the code did not explain and needs a human answer. Listing a gap here
is correct; guessing at it is not.

## End-to-end user flows [ONBD-NNNN-S12]
How a real user should use the application, when the product has a
user-facing surface (UI, CLI, or public API used by people). For a
library, SDK, or internal package with no product UX, write `N/A` and a
one-line reason — do not delete the section.

Document a few representative journeys — not every edge path. Derive from
routes, screens, CLI help, README examples, or a traced session. Do not
invent a happy path the code does not support.

For each flow:
1. **Name** — short label (e.g. "Sign in and open dashboard").
2. **Actor** — who is doing this (role or persona).
3. **Goal** — what they want to achieve.
4. **Steps** — numbered actions the user takes (clicks, commands, inputs),
   in order, with the screen, command, or endpoint they use when known.
5. **Outcome** — what they should see or have when done.
6. **Entry points** — real modules, routes, or commands that implement it.

This is the repeatable section and it is last on purpose: each further
flow takes the next unused ID (`S14`, `S15`, …) and nothing below it has
to be renumbered.

### <Flow name> [ONBD-NNNN-S13]
**Actor:** …
**Goal:** …
1. …
2. …
**Outcome:** …
**Entry points:** `path` / route / command
