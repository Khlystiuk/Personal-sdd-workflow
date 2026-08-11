# Skills helpers (protected)

These four files are the workflow registries skills load on almost every
task. They live here — not next to everyday `FEAT` / `PLAN` docs — so they
are harder to delete by accident when creating or cleaning feature work.

| File | Role |
|---|---|
| `INDEX.md` | Lookup table for every numbered project document |
| `FEATURES.md` | Feature registry (`FEAT` rows only) |
| `CODING_CONVENTIONS.md` | Project coding style for `code-gen` and `review` |
| `CHANGE_CHECKLIST.md` | Companion finish checks for `code-gen` and `review` |

## Do not delete

- Do **not** delete, empty, rename, or move these files unless you
  explicitly intend to and say so in chat.
- Agents must refuse casual deletion and must not “clean up” this folder.
- If a file is missing, recreate it from
  `.cursor/skills/doc-index/assets/` (for conventions/checklist templates)
  or restore the scaffold text for `INDEX.md` / `FEATURES.md`, then report
  the restore — do not invent a new layout.

Numbered documents (`FEAT`, `PLAN`, `ONBD`, `GUIDE`, `ARCH`, `API`) do
**not** live here; they live under `docs/features-and-tasks/`,
`docs/guides/`, `docs/architecture/`, and `docs/api/`.

Conventions: `.cursor/skills/doc-index/references/conventions.md`.
