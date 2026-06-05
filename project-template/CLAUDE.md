# [PROJECT_NAME] — Project Context

This file is read automatically by Claude Code at session startup.
Fill in the sections below. Be specific — this is the context Claude uses to give you
relevant help without asking you to re-explain your setup every session.

---

## Project Overview

**[PROJECT_NAME]** is [one sentence describing what it does and who it's for].

**Repo:** https://github.com/[USERNAME]/[REPO_NAME] — all work on `main` branch
**Current version:** 0.1.0
**Language / stack:** [e.g. Python 3.12, FastAPI, PostgreSQL]

---

## Developer Profile

[Tell Claude who you are so it calibrates explanations correctly. Examples:]
- Experienced [role] with [N] years in [domain]. New to [X].
- Strong Python background, learning Rust.
- Sysadmin by trade — don't over-explain shell basics; do explain language idioms.

---

## Source Files

*(Update this table as the project grows.)*

| File | Role |
|---|---|
| `[file]` | [what it does] |

---

## Architecture — Key Decisions

*(Document decisions here as they are made — the WHY, not just the what.
A well-maintained section here prevents Claude from suggesting approaches you've
already rejected, and stops you from re-litigating the same choices.)*

---

## Known Issues / Backlog

Use `/bullets` to view the backlog, `/todo <seed>` to add items, `/postit <idea>` for quick captures.

---

## Git Workflow

- All work on `main` branch
- Commit format: `"Fix/Add/Update description — [PROJECT_NAME] vX.Y.Z"`
- After committing: `git push origin main`
