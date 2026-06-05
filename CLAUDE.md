# vibe-primer — Claude Code Project Context

## What this project is

**vibe-primer** is a Claude Code starter kit — portable skills and project scaffolding for
AI-assisted coding. Its audience is developers new to vibe coding who want proven conventions
without building them from scratch.

---

## Structure

| Path | Purpose |
|---|---|
| `commands/` | Drop-in skills for `~/.claude/commands/` — portable, `$HOME`-relative |
| `project-template/` | Starter scaffold for any new project |
| `install.sh` | Copies commands to `~/.claude/commands/` |
| `README.md` | User-facing guide |

---

## Rules for working on this project

### Portability is the #1 requirement

Skills in `commands/` must **never** hardcode an absolute home path like `/home/username/`.
Always use `~/.claude/` or describe the path as `$HOME/.claude/` so Claude resolves it at runtime.

### Keep skills language-agnostic

Skills and the project template must work for any stack — Python, Node, Rust, C++, whatever.
No language-specific tooling in the generic templates.

### project-template/ is minimal by design

The project template CLAUDE.md has placeholders, not content. The user fills it in.
Don't add Nutball-Labs-specific conventions there.

---

## Git workflow

- All work on `main` branch
- Commit format: `"Fix/Add/Update description — vibe-primer"`
- After committing: `git push origin main`
