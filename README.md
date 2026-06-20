# vibe-primer

A Claude Code starter kit for vibe coders — skills, memory conventions, and project scaffolding
to stay coherent across sessions without burning tokens re-establishing context.

Built from real-world patterns developed over several months of daily AI-assisted coding.

---

## What's included

| | |
|---|---|
| **Skills** (`commands/`) | `/todo`, `/bullets`, `/triage`, `/postit`, `/session` |
| **Project template** (`project-template/`) | Generic `CLAUDE.md` + `.claude/settings.json` |
| **Scripts** (`scripts/`) | Cross-platform build, package, and release templates |
| **Status line** (`statusline-command.sh`) | Live usage, context, and cost metrics in your prompt |

### Skills

| Skill | What it does |
|---|---|
| `/postit <idea>` | Capture a deferred thought without acting on it |
| `/todo <seed>` | Interactively create a tracked backlog item with full context |
| `/bullets` | One-liner view of all open todos + post-its |
| `/triage` | Promote a post-it to a full todo |
| `/session start\|end\|pause` | Session lifecycle — context handoff, Next-Session.md |

### Memory system

Claude Code persists project knowledge across sessions in `~/.claude/projects/<slug>/memory/`.
This kit uses typed memory files so future sessions load relevant context automatically:

| File pattern | Purpose |
|---|---|
| `MEMORY.md` | Index — one-liner per memory file; always loaded |
| `feedback_*.md` | How to work with you — corrections and confirmed approaches |
| `project_*.md` | Ongoing project decisions and context |
| `todo_*.md` | Full detail file per backlog item |
| `TodoList.md` | Backlog index — one-liner per item with type tag |
| `postit_notes.md` | Quick one-liner ideas captured via `/postit` |
| `Next-Session.md` | What to pick up next session — written by `/session end\|pause` |

---

## Install

```bash
git clone https://github.com/Nutball-Labs/vibe-primer.git
cd vibe-primer
chmod +x install.sh
./install.sh
```

The install script copies skills to `~/.claude/commands/`. It will not overwrite existing files
unless you pass `--force`.

---

## New project setup

1. Copy `project-template/CLAUDE.md` into your project root
2. Fill in the placeholders (`[PROJECT_NAME]`, `[REPO_NAME]`, etc.)
3. Copy `project-template/.claude/` into your project root
4. Start your first session: `/session start`

---

## Quick reference

```
/postit I should add retry logic here   → captured, not acted on
/todo retry logic for file watcher      → interactive creation flow
/bullets                                → see everything open
/triage                                 → pick a post-it and promote it
/session start                          → begin session, review Next-Session.md
/session end                            → wrap up, write Next-Session.md
/session pause                          → mid-session handoff
```

---

## Status line

`statusline-command.sh` is a custom status line script for Claude Code that shows live usage
and context metrics in your terminal prompt. It displays:

- **5-hour usage %** — rolling utilization against the 5-hour rate limit window
- **7-day usage %** — rolling utilization against the 7-day rate limit window
- **Context window %** — how full the current conversation context is
- **Session cost** — cumulative USD cost for the current session

Each metric is color-coded: green (<50%), yellow (50–79%), red (80%+).

### Setup

1. Copy the script to `~/.claude/`:
   ```bash
   cp statusline-command.sh ~/.claude/
   chmod +x ~/.claude/statusline-command.sh
   ```
2. Add to your Claude Code settings (`~/.claude/settings.json`):
   ```json
   {
     "statusline_command": "~/.claude/statusline-command.sh"
   }
   ```

The script caches API responses for 60 seconds to avoid excessive calls. Requires `jq`, `curl`,
and `bc` (standard on most Linux systems).

---

## Philosophy

- **Memory over re-derivation** — write down the WHY, not the WHAT. Code explains itself; decisions don't.
- **Capture without acting** — `/postit` is a guilt-free inbox. Triage later.
- **One session at a time** — `/session` keeps context sharp and prevents drift.
- **No token waste** — a well-written `CLAUDE.md` and `MEMORY.md` means Claude starts every session already knowing what matters.
