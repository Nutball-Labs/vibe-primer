---
description: Start, end, or pause a work session — context handoff and Next-Session.md management.
argument-hint: start | end | pause
allowed-tools: [Read, Write, Edit, Bash, AskUserQuestion]
---

# /session — Session Lifecycle Manager

Manage the lifecycle of a work session: `start`, `end`, or `pause`.

The subcommand is `$ARGUMENTS`. If empty, use AskUserQuestion to ask which operation the user wants.

---

## Shared Setup

### Locate the project memory directory

Derive the slug from the current working directory: replace every `/` with `-` (leading `-` included).

Memory directory: `~/.claude/projects/<slug>/memory/`

Read `MEMORY.md` in that directory.

---

## Subcommand: `start`

### Step 1 — Next-Session.md check

Look for `Next-Session.md` in the memory directory.

If it **exists and has content**, use AskUserQuestion:

> **"Next-Session.md has pending tasks. Pick them up?"**
> - **Yes — work from Next-Session.md** — display the file contents, note it in the start record
> - **No — ignore it for now** — acknowledge and move on

If it **does not exist**: skip silently.

### Step 2 — Session start record

Update MEMORY.md. Append or insert a brief start note:
```
- Session started: YYYY-MM-DD [— picking up Next-Session.md]
```
Replace date from `date +%Y-%m-%d` (Bash).

### Step 3 — Report

```
Session started. [Picking up Next-Session.md. / Fresh session.]
```

---

## Subcommand: `end`

### Step 1 — Next-Session.md disposition

**If the user was working from Next-Session.md tasks**, use AskUserQuestion:

> **"How should Next-Session.md be handled?"**
> - **Purge it — everything is done** — delete the file; remove its MEMORY.md entry
> - **Update it — tasks remain** — rewrite with updated content
> - **Leave it unchanged**

**If there was no Next-Session.md**, use AskUserQuestion:

> **"Add tasks to Next-Session.md for next time?"**
> - **No — skip** — no action
> - **Yes — add taskings** — collect task list and write the file

### Step 2 — Update MEMORY.md

Add a session-end note:
```
- Session ended: YYYY-MM-DD — <one-line summary of what was accomplished>
```

### Step 3 — Report

```
Session ended. Next-Session.md: [purged | updated | created | unchanged | skipped]. Memory updated.
```

---

## Subcommand: `pause`

### Step 1 — Pause note

Use AskUserQuestion:

> **"Brief note about where you're pausing? (optional)"**
> - **Skip — no note needed**
> - **Enter note** — "Other" option provides free text

### Step 2 — Update MEMORY.md

```
- Session paused: YYYY-MM-DD HH:MM [— <note>]
```
Get current time via `date +%H:%M` (Bash).

### Step 3 — Next-Session.md

Use AskUserQuestion:

> **"Update Next-Session.md to reflect current progress?"**
> - **Yes — update it**
> - **No — leave it unchanged**

If "Yes": collect what's in progress and what remains, then write `Next-Session.md`.

### Step 4 — Report

```
Session paused. Notes saved. [Next-Session.md updated.]
```

---

## Next-Session.md format

```markdown
---
name: next-session
description: Tasks and context to pick up at the start of the next session
metadata:
  type: project
---

# Next Session Tasks

*Last updated: YYYY-MM-DD*

## In Progress
- <task mid-flight at pause — enough context to resume cold>

## Queued
- <task for next session>

## Context / Notes
<state, half-done work, or gotchas needed to pick up cleanly>
```

Omit "In Progress" if nothing was mid-flight. Omit "Context / Notes" if nothing worth recording.

After writing or updating `Next-Session.md`, update the MEMORY.md index:
- New file: add `- [Next session tasks](Next-Session.md) — work to pick up next session; updated YYYY-MM-DD`
- Existing: update the date
- Purged: remove the entry
