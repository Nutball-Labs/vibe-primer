---
description: Record an idea or deferred thought into the current project's memory and backlog without acting on it. A virtual Post-It note.
argument-hint: <idea text>
allowed-tools: [Read, Write, Edit]
---

# /postit — Record a Deferred Thought

Capture the idea in `$ARGUMENTS` as a Post-It note. Record it; do not act on it.

## Steps

### 1. Distill the idea

Distill `$ARGUMENTS` into a clear, concise one-line summary (10–20 words). Strip filler words,
restate ambiguities plainly, use present-tense imperative phrasing where possible
(e.g. "Add retry logic to file watcher" not "I was thinking maybe we could...").
This distilled summary is `<summary>` — use it everywhere below.

### 2. Identify the project memory directory

The memory directory is `~/.claude/projects/<slug>/memory/` where `<slug>` is the current
working directory path with every `/` replaced by `-` (leading `-` included).

Example: `/home/user/projects/myapp` → `~/.claude/projects/-home-user-projects-myapp/memory/`

### 3. Save to project memory

Check `postit_notes.md` in the memory directory. If it exists, append a new bullet:
```
- <summary>
```

If it does not exist, create it:
```markdown
---
name: postit-notes
description: Deferred ideas recorded via /postit — not yet acted on
metadata:
  type: project
---

- <summary>
```

### 4. Update MEMORY.md index

If `postit_notes.md` was just created, add a line to `MEMORY.md`:
```
- [Post-It notes](postit_notes.md) — deferred ideas recorded via /postit; not yet acted on
```
If the file already existed, no change to `MEMORY.md` is needed.

### 5. Confirm

Reply with exactly one line:
```
Post-It recorded: "<summary>"
```
Nothing else. Do not suggest follow-up actions or begin implementing the idea.
