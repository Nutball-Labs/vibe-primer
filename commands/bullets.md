---
description: Display a one-liner bullet list of all todo items and postit notes in the current project.
allowed-tools: [Read]
---

# /bullets — Show Todo + Post-It One-Liners

## Steps

### 1. Locate the project memory directory

`~/.claude/projects/<slug>/memory/` where `<slug>` is the working directory path with every
`/` replaced by `-` (leading `-` included).

### 2. Read TodoList.md

Read `TodoList.md` from the memory dir. Extract all open (non-strikethrough) items from the
`## Active` section. A strikethrough line starts with `- ~~` — skip it entirely.
Strip markdown link syntax — show plain text label and description only.

If `TodoList.md` does not exist, skip this section.

### 3. Read postit_notes.md

Read `postit_notes.md` from the memory dir. Extract all open (non-strikethrough) bullets.
Collapse multi-line items to the first line only.

If `postit_notes.md` does not exist, skip this section.

### 4. Output

Two sections, no preamble, no commentary:

```
**Todos**
- [task] <title> — <one-liner>
- [idea] <title> — <one-liner>
...

**Post-Its**
- <one-liner>
...
```

Each bullet on one line. Strip markdown links, `see memory/...` references, and backticks.
Omit a section entirely if it has no open items.
If both are empty, output: "Nothing open."
