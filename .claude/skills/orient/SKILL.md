---
name: orient
description: Open ritual for a work session in this project. Use when the user types /orient, starts a fresh chat, says "bring yourself up to speed", "where were we" or names a ticket to start on. Optional argument is a ticket id (for example /orient 31). Reads the decision memory and the task tracker, logs the session start and gives a short briefing.
---

# /orient: open a session

Goal: the user is productive within 30 seconds. Read, do not rediscover. Answer in the user's language.

## 1. Read the project setup

Read the `## Project setup` table in `CLAUDE.md`. It tells you the tracker (`files`, `github` or `linear`), the tracker reference, whether the decision log is `on` or `off`, and the vault path. If the table still holds placeholders, say so in one line, treat the tracker as `files` and the decision log as `on`.

## 2. Always read (in parallel)

1. `.GCC/main.md`: objectives, active focus, milestones, active experiment branches.
2. If the decision log is on: the last 10 entries of `.GCC/log.md`, for what the previous sessions decided or left open. If it is off: `git log --oneline -15` instead.
3. `plan/roadmap.md`: current phase.
4. `MEMORY.md` if it exists.

Do not read `internal/` unless the user asks. Do not read `plan/archive/`, `plan/sprints/archive/` or `.GCC/archive/`.

## 3. Read the task surface

| Tracker | With a ticket id | Without |
|---|---|---|
| `files` | The matching `plan/tasks/task-<id>-*.md` and the sprint file that links it | The active sprint file in `plan/sprints/` and every open file in `plan/tasks/` |
| `github` | `gh issue view <id> --repo <ref> --comments` and `gh pr list --repo <ref> --search "<id>"` | `gh issue list --repo <ref> --state open --limit 20` and `gh pr list --repo <ref> --state open` |
| `linear` | The issue with its comments through the Linear tools | Issues of the project in progress, in review and unblocked todo |

The tracker named in the setup table is the only source for task status. If it is `github` or `linear`, the sprint files describe goals, not status.

## 4. Log the start

Only if the decision log is on and the session starts on a named ticket or a new line of work. Skip it for a general session; a start entry without content is noise. Append one entry to `.GCC/log.md` with the next free number:

```
---
**[OTA-###]** YYYY-MM-DDTHH:MM:SSZ
- **Observation:** Starting <ticket id and one-line summary, or "general session">
- **Thought:** <first read on what is involved or unknown>
- **Action:** Beginning. Will log on pivot or completion.
```

## 5. Brief the user

Bullets, no prose:

- Active focus (from `.GCC/main.md`)
- The two or three most recent log observations or commits, one line each
- With a ticket: title, status, constraints from the comments, your first step
- Without: the top open items, what is blocked, what waits on someone else
- One line: the first thing you will do now

Then start on it unless the user redirects.
