# PLAN-NNNN — <Task>

**Status:** draft | approved | done | abandoned
**Feature:** FEAT-NNNN, or `none` with a reason
**Date:** YYYY-MM-DD

## Goal [PLAN-NNNN-S1]
One or two sentences: the outcome, not the mechanism.

## Scope [PLAN-NNNN-S2]
**In scope:** files, modules, behaviors this task changes.
**Out of scope:** what it deliberately does not touch. This list is what
prevents scope creep later, so it matters as much as the in-scope list.

## Context used [PLAN-NNNN-S3]
Documents and code read to write this plan, by ID or path. Lets a
reviewer judge whether the plan was written from evidence or from
assumption.

## Assumptions [PLAN-NNNN-S4]
Each unresolved thing this plan proceeds on. Every entry here is a
question you could answer instead.

## Decisions [PLAN-NNNN-S5]
Choices made for this task (library, pattern, tradeoff), each with one
line of *why*. There is no separate ADR document — record the decision
here. If a choice must outlive this plan as lasting architecture, also
propose or update an `ARCH` document at `doc-sync` time.

## Approach [PLAN-NNNN-S6]
Numbered steps. Each step: what changes, which files, and how it will be
verified. One line of *why this approach* wherever a real alternative
existed.

1. <change> — files: `path` — verify: <check>

## Risks [PLAN-NNNN-S7]
What could break, what is uncertain, what needs a human decision.

## Verification [PLAN-NNNN-S8]
How the finished work will be checked as a whole: tests to write or run,
manual checks, lint, and applicable `docs/skills-helpers/CHANGE_CHECKLIST.md` rows.
Decided before coding, not after.

## Open questions [PLAN-NNNN-S9]
Blocking questions. Raise these when presenting the plan, not after.

## Deviations [PLAN-NNNN-S10]
Filled in during implementation: where reality differed from this plan and
why. Empty at draft time.
