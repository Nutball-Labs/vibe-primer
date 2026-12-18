---
description: Promote a Post-It note to a full todo item. Displays open post-its numbered, user picks one, runs the /todo creation flow, then strikes through the postit.
allowed-tools: [Read, Write, Edit]
---

# /triage — Promote Post-It to Todo

**Memory dir:** `~/.claude/projects/<slug>/memory/` where `<slug>` is the working directory
path with every `/` replaced by `-` (leading `-` included).

## Steps

### 1. Read postit_notes.md

Read `postit_notes.md` from the memory dir. Collect all open (non-strikethrough) bullets.

If there are no open post-its, output: "No open post-its to triage." and stop.

### 2. Display the list

Numbered list, no preamble:
```
1. <postit one-liner>
2. <postit one-liner>
...
```
End with this as its own last line, below the list:

"Pick a number to promote to a todo, or 0 to cancel."

### 3. Wait for selection

If the user picks 0 or cancels, stop.

### 4. Run the /todo creation flow

Use the selected post-it text as the seed. Follow all steps from the `/todo` skill:
- Distill title and slug
- Ask the 5 clarifying questions, with the "ok" prompt as the last line (see `/todo` Step 2)
- Write `todo_<slug>.md`
- Append to `TodoList.md`
- Confirm: `Todo created: "<Title>" → todo_<slug>.md`

### 5. Strike through the postit

Edit `postit_notes.md`: find the selected bullet and wrap it in `~~...~~`.
Change `- <text>` to `- ~~<text>~~`.
