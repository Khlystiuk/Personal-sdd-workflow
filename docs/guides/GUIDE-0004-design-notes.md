# Design notes

**Status:** active  
**Category:** GUIDE

Why this workflow is shaped the way it is, and where the ideas came from.

## Influences

Synthesized from three public projects rather than copied:

- [karpathy-guidelines](https://github.com/multica-ai/andrej-karpathy-skills) —
  state assumptions, surgical changes, verifiable success criteria
- [ponytail](https://github.com/DietrichGebert/ponytail) — the
  stop-at-the-first-rung minimalism ladder
- [caveman](https://github.com/JuliusBrussee/caveman) — cut filler, keep
  technical precision

## Writing style

Caveman's compression was deliberately taken at low intensity: filler,
hedging, self-narration, and decorative formatting are cut, but full
grammatical sentences stay, because these documents are read by a human as
well as an agent. Caveman's own guidance is followed on one specific point —
invented abbreviations like `cfg` or `impl` are banned, since the tokenizer
splits them the same as the full word, saving nothing while costing the
reader clarity.

## Rules vs skills vs references

An `alwaysApply` rule costs tokens on every single request, so it holds
only the behavioral floor. Procedure lives in skills, which Cursor loads
only when their `description` matches the request. Long reference material
sits one level deeper again, in `skills/doc-index/references/` and
`skills/doc-index/assets/`, so it costs nothing until a document is
actually being written.

See also: `.cursor/README.md` (in this template repository:
[skills/README.md](../../skills/README.md)) for the load table.
