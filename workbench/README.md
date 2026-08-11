# Workbench

Working files that are not shipped code. Catalogued attachments appear in
`docs/skills-helpers/INDEX.md` as `REF` rows after `workbench-intake`.

| Folder | For |
|---|---|
| `data/` | Files the user attaches: datasets, exports, specs, images, PDFs, samples, fixtures |
| `notes/` | Free-form documents the user uploads or creates: working notes, drafts, meeting notes |

## Intake
1. Drop files into `data/` or `notes/`.
2. Say: `Use workbench-intake`.
3. Approve the proposed `REF` renames (version + original name preserved as
   `Source` in INDEX).
4. Files stay in the same folder, renamed to `REF-NNNN-kebab-slug.ext`.

## Rules
- Shipped code never imports from `workbench/`. Real tests belong in the
  project's test directory.
- No credentials, tokens, or real customer data, here or anywhere else.
- Treat uploaded files as user-owned inputs: do not edit, move, or delete
  them without an explicit request. Renames happen only via approved
  `workbench-intake`.
- If a note becomes durable project documentation under `docs/`, promote
  it with the appropriate skill (`feature-spec`, `doc-index`, …) — that is
  separate from REF intake.
