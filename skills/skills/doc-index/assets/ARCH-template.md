# ARCH-NNNN — <Component or System>

**Status:** active | stale | deprecated
**Updated:** YYYY-MM-DD

## Purpose [ARCH-NNNN-S1]
What this component is responsible for, and what it deliberately is not.

## Structure [ARCH-NNNN-S2]
The parts and their relationships. Name real modules and paths so a reader
can jump straight to the code.

## Data flow [ARCH-NNNN-S3]
How data enters, moves, and leaves. Follow one representative path end to
end rather than describing every possibility.

## Interfaces [ARCH-NNNN-S4]
What this exposes to callers, and what it depends on. Link `API-NNNN` for
detailed signatures instead of duplicating them here.

## Design decisions [ARCH-NNNN-S5]
Choices baked into this structure, each with one line of *why*. Point at
the `PLAN` that introduced a choice when useful. There is no separate ADR
category — lasting structure lives here; one-off task choices live in the
plan's Decisions section.

## Constraints [ARCH-NNNN-S6]
Limits a change must respect: performance budgets, ordering guarantees,
compatibility requirements, external contracts.

## Related [ARCH-NNNN-S7]
Features (`FEAT-NNNN`), APIs (`API-NNNN`), guides (`GUIDE-NNNN` /
`ONBD-NNNN`), QA notes (`QA-NNNN`), other components.
