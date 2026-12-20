---
name: close-ticket
description: Close ritual for one ticket. Use when the user types /close-ticket, or says a ticket is done, parked or handed over. Optional argument is the ticket id. Logs what the code and the ticket do not already say, updates the focus, drafts the ticket comment and commits the planning files.
---

# /close-ticket: finish a ticket

Be terse. Answer in the user's language. The tracker and its reference are in the `## Project setup` table in `CLAUDE.md`.

## 1. Decide whether a log entry is warranted

Skip this step if the `Decision log` row in the Project setup table is `off`; the ticket comment in step 3 then carries the reasoning. Otherwise append to `.GCC/log.md` only if one of these is true:

- You found a non-obvious constraint
- You ruled out an approach
- You stop mid-investigation (name the next step)
- You learned something that is in neither the code, the ticket nor the PR

"Worked on the bug today" is worse than no entry. Over 50 entries, move the oldest to `.GCC/archive/log-YYYY.md`.

## 2. Update `.GCC/main.md` if the focus shifts

New ticket area or a milestone: update the active focus, add a milestone line. Otherwise leave it.

## 3. Close the ticket in its tracker

| Tracker | Action |
|---|---|
| `files` | Set the status in the sprint file. Move a finished `plan/tasks/task-*.md` to `plan/tasks/archive/`. |
| `github` | Draft a comment of two to four lines on what was done or where it stands. Draft a PR description if the open PR has none. Show both; post only when the user says so. |
| `linear` | Same drafts as for `github`; post and change the state only when the user says so. |

## 4. Commit the planning files

`git status --short`. If `.GCC/`, `plan/` or `notes.md` changed, commit with `ota: <topic>` or `docs(plan): <change>`. Never commit inside a nested client repository on the client's behalf.

## 5. Report

- Log entry: yes or no, with its header line
- `.GCC/main.md`: what changed
- Commit: hash, or "clean"
- The draft comment, if any
- One line: what comes next
