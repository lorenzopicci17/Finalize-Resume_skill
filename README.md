# finalize-resume — Claude Code Skill

A Claude Code skill that automatically maintains a structured work history for every project. It creates per-session resume files and a cumulative `Macro_Resume.md` with architectural decisions — keeping the AI agent fully contextualised across separate sessions and team members.

---

## What it does

- **Session resume** — at the end of every session, creates or updates a dated file summarising what was done, what changed, and which structural decisions were made
- **Macro resume** — maintains a single `Macro_Resume.md` with all important architectural decisions across the life of the project, each entry linking back to the full session file
- **Session start context** — when opening a project that has resume history, the agent reads it automatically and catches up on any team changes via `git log`
- **Pre-push gate** — a git hook reminds you to run the skill before every push, so the history is never left behind
- **Team-aware** — if a teammate pushes without the skill installed, the agent detects the gap via git and notes the changes

---

## Requirements

- [Claude Code](https://claude.ai/code) installed and configured

---

## Installation

### 1. Clone the repo

```bash
git clone https://github.com/lorenzopicciofficial/Finalize-Resume_skill.git
```

### 2. Symlink into Claude's skills folder

```bash
ln -s "$(pwd)/Finalize-Resume_skill" ~/.claude/skills/finalize-resume
```

That's it. Claude Code picks up the skill automatically on the next session.

---

## Usage

### On demand
Type `/finalize-resume` in Claude Code at any point to create or update the session resume.

### Before every push
Run the one-time hook setup from your **project root** (not the skill folder):

```bash
bash ~/.claude/skills/finalize-resume/scripts/setup-hooks.sh
```

From that point on, every `git push` will pause and ask you to confirm the resume is up to date.

### Session start (automatic)
No action needed. If the project has a `docs/resumes/` folder, the agent reads `Macro_Resume.md` and the latest session file automatically and gives you a 2-3 sentence context summary before starting work.

---

## Output structure

```
your-project/
└── docs/
    └── resumes/          ← gitignored automatically
        ├── Macro_Resume.md
        ├── resume_001_2026-05-15.md
        ├── resume_002_2026-05-17.md
        └── ...
```

### Session file format

```markdown
# Session Resume — 001 | 2026-05-15

## Session Focus
What the session was centred on.

## Changes Made
Concrete changes: features, fixes, refactors.

## Macro-structural Decisions
Architecture choices, patterns adopted, significant technical decisions.
```

### Macro_Resume.md format

```markdown
## 2026-05-15 (→ resume_001_2026-05-15.md)
- Chose hexagonal architecture with ports & adapters
- MongoDB as primary database

## 2026-05-17 (→ resume_002_2026-05-17.md)
- Added Redis caching layer
- Switched auth strategy from JWT to sessions
```

---

## Security

`docs/resumes/` is **always added to `.gitignore` automatically** before any file is written. Session logs never leave your machine unless you explicitly remove the gitignore rule.

---

## First run on an existing project

If you install the skill on a project that already has git history, the agent will reconstruct the initial `Macro_Resume.md` from the full `git log` on the first `/finalize-resume` call. New projects with no history start from zero.
