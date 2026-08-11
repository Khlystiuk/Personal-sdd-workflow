# QA-NNNN — <Coverage Area or Suite>

**Status:** active | stale | deprecated
**Updated:** YYYY-MM-DD

QA documentation for this project: coverage notes, test strategy, suite
maps, and other quality artifacts. Executable tests still live in the
project's test directory — this file documents them; it does not replace
them. Do not put real customer data or secrets here.

## Purpose [QA-NNNN-S1]
What quality concern this document covers (e.g. auth flows, API regression,
coverage baseline for module X).

## Scope [QA-NNNN-S2]
**In scope:** features, modules, or environments this QA doc applies to.
**Out of scope:** what is intentionally not covered here.

## Strategy [QA-NNNN-S3]
How quality is checked: unit / integration / e2e / manual, tools, and the
bar for "enough" for this area.

## Coverage [QA-NNNN-S4]
What is covered today. Prefer tables or short lists. Link real test paths
in the repo; do not paste large generated coverage dumps — summarize and
point at the report or command that produces it.

| Area | Covered by | Notes |
|---|---|---|
| | `tests/…` or suite name | |

## How to run [QA-NNNN-S5]
Exact commands from real config or README. Note anything unverified.

```
<command>
```

## Gaps and risks [QA-NNNN-S6]
Known holes, flaky areas, missing environments. Observations only — no
invented fixes.

## Related [QA-NNNN-S7]
Features (`FEAT-NNNN`), plans (`PLAN-NNNN`), guides, APIs this QA doc
supports.
