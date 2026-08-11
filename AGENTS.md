# Agent Instructions

Before doing anything on any task, read `.cursor/rules/00-global.mdc`.
It holds the always-on operating rules — deterministic behavior, approval
gates, scope discipline, output economy, definition of done — and applies
to every task regardless of type.

The rules live in one file rather than being copied here, so there is
only ever one version to keep current.

## Procedure per stage

Each workflow stage has its own instruction file under `.cursor/skills/`.
Read the one matching the current stage; do not read them all.

| Stage | File |
|---|---|
| Understand an unfamiliar codebase | `.cursor/skills/codebase-analysis/SKILL.md` |
| Write a feature specification | `.cursor/skills/feature-spec/SKILL.md` |
| Gather task context and write an implementation plan | `.cursor/skills/planning/SKILL.md` |
| Write or modify code | `.cursor/skills/code-gen/SKILL.md` |
| Review code or documents | `.cursor/skills/review/SKILL.md` |
| Update documents after work lands | `.cursor/skills/doc-sync/SKILL.md` |
| Create, name, or find a document | `.cursor/skills/doc-index/SKILL.md` |
| Catalog workbench uploads as REF attachments | `.cursor/skills/workbench-intake/SKILL.md` |
| Hand a long chat over to a fresh session | `.cursor/skills/chat-summary/SKILL.md` |

Default order for a non-trivial task: planning → code-gen → review →
doc-sync, stopping for approval between each. `feature-spec` runs first
when product behavior is new or changing; `codebase-analysis` runs first
when an unfamiliar codebase is undocumented.

## References

- Document lookup — read `docs/skills-helpers/INDEX.md` before searching
  the repo; never delete files in `docs/skills-helpers/` without an
  explicit ask (global rule 12).
- Naming and folder rules — `.cursor/skills/doc-index/references/conventions.md`
- Repository layout — `docs/guides/GUIDE-0003-repo-layout.md`
- Human setup guide — `docs/guides/GUIDE-0001-getting-started.md`
