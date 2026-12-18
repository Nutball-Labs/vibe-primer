---
description: "Create a new todo item in the project backlog. Usage: /todo <seed text>"
allowed-tools: [Read, Write, Edit]
---

# /todo — Create a Todo Item

**Memory dir:** `~/.claude/projects/<slug>/memory/` where `<slug>` is the working directory
path with every `/` replaced by `-` (leading `-` included).

If `$ARGUMENTS` is empty, ask: "What's the todo? Give me a title or a few words to start."
Then use the user's response as the seed.

---

## Step 1 — Distill the seed

From `$ARGUMENTS` (or the user's response), extract:
- A short **title** (≤8 words)
- A **slug** (`lowercase-kebab-case`, ≤5 words)

Check that `todo_<slug>.md` does not already exist in the memory dir.

## Step 2 — Ask clarifying questions

Ask these in one message:

1. **Type:** `task` (actionable, has concrete steps) or `idea` (deferred, needs more thought)?
2. **Problem:** What problem or need does this address?
3. **Scope:** Which files, components, or subsystems are involved?
4. **Constraints:** Known blockers, dependencies, or things to avoid?
5. **Open questions:** What needs to be figured out before implementation?

If the seed or conversation already answers some of these, fill them in as proposed answers.

End the message with the prompt as its own last line, after the list, never above it:

> Answer "ok" to save it as is, or correct any of the numbers above. Nothing is saved until you answer.

Wait for answers.

## Step 3 — Write the todo file

Write `todo_<slug>.md` in the memory dir:

```markdown
---
name: <slug>
description: <one-liner summary>
metadata:
  type: project
---

# <Title>

<2–3 sentence summary of the problem/goal.>

**Why:** <motivation>

**Scope:** <files, components, subsystems>

**Constraints / known blockers:**
- <item>

**Open questions:**
- <item>

**How to apply:** <when this becomes relevant to suggest or implement>
```

## Step 4 — Append to TodoList.md

Read `TodoList.md` from the memory dir. Append under `## Active` (before `## Done`):
```
- [<type>] [<Title>](<filename>) — <one-liner>
```

If `TodoList.md` does not exist yet, create it:
```markdown
---
name: todo-list
description: Master index of all open and completed todo items
metadata:
  type: project
---

# Todo List

`[task]` = actionable, has steps. `[idea]` = deferred, needs more thought.
Completed items struck through in place — not deleted.

## Active


## Done

```
Then add the MEMORY.md index entry:
```
- [Todo list](TodoList.md) — backlog index; /bullets to view, /todo <seed> to add
```

## Step 5 — Confirm

Output exactly:
```
Todo created: "<Title>" → todo_<slug>.md
```
