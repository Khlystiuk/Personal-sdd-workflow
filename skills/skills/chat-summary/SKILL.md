---
name: chat-summary
description: Distills a long AI assistant chat into a compact handoff markdown file in workbench/notes/ so the user can continue the same task in a new chat without re-explaining context. Use when the user asks to summarize the chat, create a context handoff, save chat context, switch to a new chat, or continue work elsewhere with prior context preserved.
---

# Chat Summary

Turns a long feature-development chat into a **handoff note** the next
session can load in one read. Keeps decisions, status, artifacts, and next
steps; drops exploration noise, repeated explanations, and raw tool output.

Output lives in `workbench/notes/` — not in `docs/`. It is working context,
not shipped documentation. Promote durable facts into `FEAT` / `PLAN` /
`ARCH` with the appropriate skill when they belong there.

## When to run
User says something like:
- “Use chat-summary”
- “Summarize this chat for handoff”
- “I need to switch chats — save context”
- “Create a context file so I can continue in a new chat”

Optional: user may name the task, slug, or related `FEAT` / `PLAN` ID.

## Steps

### 1. Gather from the current thread
Read the full conversation (and any files the user @-mentioned in it).
Extract only what the **next** session needs:

| Include | Omit |
|---|---|
| Task goal and success criteria | Long code dumps already saved to files |
| Current phase (planning / code-gen / review / …) | Step-by-step tool logs |
| Approved decisions and their one-line why | Exploratory paths that were rejected without reason |
| Created or changed doc IDs and code paths | Repeated Q&A already captured in a PLAN or FEAT |
| Open questions and blockers | Generic programming advice |
| Explicit next steps (ordered) | Credentials, tokens, PII, real customer data |
| Confirmed out-of-scope boundaries | Verbose reasoning when the conclusion fits one line |

If the thread references project docs, read those files to align status
and IDs — do not contradict an approved PLAN or FEAT.

### 2. Choose filename
1. List existing `CHAT-*` files in `workbench/notes/`.
2. Next ID = highest `CHAT-NNNN` plus one (start at `0001`). Never reuse.
3. Slug = 2–5 kebab words from the task topic.
4. Path: `workbench/notes/CHAT-NNNN-<slug>.md`

### 3. Write the summary
Copy `.cursor/skills/chat-summary/assets/CHAT-SUMMARY-template.md` to the
chosen path. Fill every section; delete none. Keep the whole file
skim-readable — aim for **≤120 lines**. If content already lives in an
approved `PLAN` or `FEAT`, cite the ID and one line; do not duplicate the
full document.

**Quality bar**
- A reader with no chat history knows **what to do next** after 60 seconds.
- Every item under **Key decisions** and **Next steps** is actionable or
  explicitly marked as blocked.
- **Rejected or deferred** is non-empty when the chat explored alternatives.
- No invented facts — if something is uncertain, put it under **Open
  questions**.

### 4. Present for approval
Show:
- Full path to the new file
- 3–5 bullet executive summary (goal, status, top next step)
- Ask: “Approve this handoff?” or note edits the user wants

Do not treat the file as the source of truth for product behavior — that
stays in `FEAT` / registry docs. This file is a **session bridge**.

### 5. After approval — how to continue in a new chat
Tell the user to start the next chat with something like:

> Read `workbench/notes/CHAT-NNNN-<slug>.md` and continue from **Next
> steps**. Use `<skill-name>` for the current phase.

An INDEX row is optional — @-referencing the path is enough. If the user
wants one anyway, `workbench-intake` adds it under the existing `CHAT`
ID. The file is never renamed to `REF`; that would break the path the
next session was told to open.

## Rules
- Write the summary file in this turn; do not only describe what you would
  write.
- Do not start new implementation work while summarizing.
- Do not move or rename existing workbench uploads except the new `CHAT`
  file you create.
- If the chat has no meaningful progress yet, say so and offer a minimal
  handoff (goal + open questions only) or ask whether to wait.
- When a `PLAN` is approved and current, **Next steps** should align with
  the plan's approach — not introduce new scope.

## What you say (example)
> Use chat-summary. We're mid code-gen on PLAN-0003; I need to switch chats.
