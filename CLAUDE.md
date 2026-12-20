# CLAUDE.md

This file holds only what the code cannot tell you. How the folders work is explained in `README.md`, `plan/README.md` and `.GCC/README.md`. Read those when you need them, not every session.

## Session rituals

Work happens in sessions, and the state between them lives in files, not in the chat.

- **Start with `/orient [ticket]`.** If the user starts working without it, run it yourself before the first change. It is the one reading order, so two agents never start from different pictures of the project.
- **Offer `/wrap` when the user signals the end.** Run it only on their yes, because it writes to their knowledge vault.
- **Run `/verify` before you call work done.** A Stop hook runs `scripts/check.sh` anyway and sends failures back to you. Fix the cause. Do not edit a check to make it pass, because the check is how the owner knows the work is real.
- If skills are not loaded (other tool, session started outside this folder), read `.claude/skills/<name>/SKILL.md` and follow it.

## Project setup

Filled in at kickoff. The rituals read this table.

| Key | Value |
|---|---|
| Project slug | <!-- e.g. acme-portal --> |
| Tracker | <!-- files, github or linear. files = plan/sprints + plan/tasks --> |
| Tracker reference | <!-- github: owner/repo. linear: project name. files: leave empty --> |
| Decision log | <!-- on or off. on = .GCC/log.md is kept. off = decisions live in the tracker and in commits --> |
| Vault path | <!-- absolute path to the knowledge vault, or "none" --> |

One tracker per project. If it is `github` or `linear`, ticket status lives there and `plan/sprints/` holds goals only.

## Project

**What it is:** <!-- one or two sentences -->
**Owner:** <!-- Name -->

Current status and focus are in `.GCC/main.md`, not here, so this file does not go stale.

## Commands

```bash
# Setup
# <!-- fill in -->

# Run
# <!-- fill in -->

# All checks (also run by the Stop hook)
bash scripts/check.sh
```

## What the code does not show

<!-- Only facts an agent cannot find by reading the repo. Give the reason with each one. Examples:
- The legacy billing service is still live but nothing in this repo references it. Do not remove its tables.
- Score column is `overall_score` (NOT `score`), because the old name is still used by an external report.
-->

## Where things go

| Audience | Where | Why |
|---|---|---|
| Private | `internal/` | Candid reads and raw transcripts. Never published, so nothing here is copied elsewhere. |
| Working | `plan/`, `notes.md`, `.GCC/` | Honest and shareable with collaborators. Specs and decisions live in `plan/`; if it is not there, it is not agreed. |
| Deliverable | Outside this folder | Polished artifacts for the client. |

## Hard limits

Enforced by deny rules in `.claude/settings.json`. Listed here too, so agents that do not read that file still know them.

- Do not read `.env` files. Variable names are in `.env.example`.
- Do not discard uncommitted work (`git reset --hard`, `git clean`, `git checkout --`, `git stash drop`). It cannot be taken back.
- Do not force push and do not merge pull requests. The owner merges after review.
