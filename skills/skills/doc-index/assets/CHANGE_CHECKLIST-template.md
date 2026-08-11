# Change Checklist

Project-specific "did we finish the change?" checks. When feature code is
written, easy-to-miss companion updates often get skipped: env keys,
ignore rules, dependency manifests, migrations, tests, docs, CI config.

Template — copy to `docs/skills-helpers/CHANGE_CHECKLIST.md`, then delete
this line.

`code-gen` performs every row whose **When** matches the change before
reporting done; `review` re-checks the same rows and flags misses. Rows
that do not match are skipped, not padded into reports.

Protected file — see `README.md` in this folder. How to apply and
maintain it are in
`.cursor/skills/doc-index/references/conventions.md` — kept there because
this file is read on every coding task.

**Updated:** YYYY-MM-DD — set when content changes.

## Config and secrets
| When | Check | Where | Source |
|---|---|---|---|
| New or changed config key / secret name | Document the key name in the example env or config template; do not write real values | `.env.example` or project equivalent | decided |
| New runtime setting | Wire it through the project's config mechanism | | |

## Dependencies
| When | Check | Where | Source |
|---|---|---|---|
| New third-party package | Add it to the dependency manifest with the agreed version policy | `requirements.txt` / `pyproject.toml` / `package.json` / lockfile | decided |
| Removed package | Remove it from the manifest and lockfile | | |

## Repository hygiene
| When | Check | Where | Source |
|---|---|---|---|
| New generated, local, or secret file pattern | Ignore it (or stop ignoring it if it must be tracked) | `.gitignore` | decided |
| New tracked asset that was previously ignored | Ensure it is not ignored | `.gitignore` | |

## Tests
| When | Check | Where | Source |
|---|---|---|---|
| Behavior change covered by the plan's Verification | Add or update tests as the plan requires | project test directory | decided |
| Bug fix | Add a regression test when the project expects one | | |

## Data and schema
| When | Check | Where | Source |
|---|---|---|---|
| Schema or data-model change | Add/update migration or equivalent | | |
| New fixture or sample data needed for local run | Add it without real customer data | | |

## Docs and registries
| When | Check | Where | Source |
|---|---|---|---|
| User-visible behavior change | FEAT / GUIDE / API / QA docs still accurate, or flagged for `doc-sync` | `docs/` | decided |
| New or changed automated tests / coverage bar | Update or propose a `QA` doc under `docs/qa/` when the suite map or coverage story changed | `docs/qa/` | |
| New public interface | Document it or propose the doc category | | |

## Tooling and CI
| When | Check | Where | Source |
|---|---|---|---|
| New lint/format/test command required locally or in CI | Update scripts or workflow files | `Makefile` / CI config / package scripts | |
| Hook or editor config must change for the new file type | Update it | | |

## Project-specific
<!-- Checks unique to this codebase. Keep When + Check + Where filled. -->

| When | Check | Where | Source |
|---|---|---|---|
| | | | |

## Open questions
Follow-ups the team has not turned into checks yet.

- 
