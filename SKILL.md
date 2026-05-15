---
name: finalize-resume
description: Create and maintain per-session work summaries in docs/resumes/ and a cumulative Macro_Resume.md with structural decisions. Runs before every git push, at session start for context loading, and on demand. Use when invoked as /finalize-resume, before pushing code, or when starting a session in a project that already has resume history.
---

# Finalize Resume

## File Structure

```
docs/resumes/
├── Macro_Resume.md              ← cumulative structural decisions, updated every session
├── resume_001_2026-05-15.md
├── resume_002_2026-05-17.md
└── ...
```

Session file naming: `resume_NNN_YYYY-MM-DD.md` — NNN is a zero-padded global counter (001, 002, ...) across all files in the folder, never reset.

---

## On Demand / Pre-push

### Step 1 — Gitignore (mandatory, always first)
Check `.gitignore` for `docs/resumes/`. If the line is missing, add it:
```
docs/resumes/
```
This step is non-negotiable and must happen before writing any file.

### Step 2 — Create folders silently
If `docs/` or `docs/resumes/` do not exist, create them without asking.

### Step 3 — Determine session file
List `docs/resumes/resume_*.md` sorted by number. Find the highest NNN.
- If the latest file was created today → update it
- Otherwise → create `resume_NNN_YYYY-MM-DD.md` with next number

New projects with no git history are exempt from reconstruction — start from zero.

### Step 4 — Gather data
- **Primary source**: current conversation — what was discussed, built, decided
- **If uncertain about any detail**: verify with `git log --oneline` and `git diff`
- **First run on existing project** (no resume files, but has git history): run full `git log` to reconstruct context and build the initial `Macro_Resume.md`

### Step 5 — Write session file

```markdown
# Session Resume — NNN | YYYY-MM-DD

## Session Focus
[What the session was centred on]

## Changes Made
[Concrete changes: features, fixes, refactors — with dates if reconstructed from git]

## Macro-structural Decisions
[Architecture choices, patterns adopted, significant technical decisions made this session]
```

### Step 6 — Update Macro_Resume.md
Add or extend the entry for today. Each entry links back to its session file so the agent can trace details:

```markdown
## YYYY-MM-DD (→ [resume_NNN_YYYY-MM-DD.md](resume_NNN_YYYY-MM-DD.md))
- [Structural decision]
- [Structural decision]
```

If a date entry already exists, append to it — never duplicate.

---

## Session Start

When starting a session in a project that has `docs/resumes/`:

1. Check `git log` for commits since the last resume date — if other team members pushed without this skill, note what changed
2. Read `Macro_Resume.md` for the structural overview
3. Read the latest `resume_NNN_*.md` for recent session detail
4. Summarize context to the user in 2-3 sentences before proceeding

---

## Pre-push Git Hook Setup

When the user sets up a new project or explicitly requests it, install the hook by running:

```bash
scripts/setup-hooks.sh
```

This copies the pre-push hook into the project's `.git/hooks/` and makes it executable.
