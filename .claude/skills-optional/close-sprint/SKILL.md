---
name: close-sprint
description: Close ritual for a sprint. Use when the user types /close-sprint or says the sprint is done or shipped. Holds the sprint close checklist, so status, roadmap, archive and decision memory stay in step.
---

# /close-sprint: finish a sprint

This file is the single home of the Sprint Close Checklist. Run the steps in order. Stop and ask if an acceptance criterion in the sprint file is unmet. Answer in the user's language.

1. `bash scripts/check.sh` is green. A sprint with red checks is not done.
2. Sprint file: every task is `completed`, or moved to the next sprint with a reason.
3. `plan/roadmap.md`: mark the sprint done with the date, update the phase summary.
4. Move the sprint file from `plan/sprints/` to `plan/sprints/archive/`.
5. Move resolved tickets from `plan/tasks/` to `plan/tasks/archive/`.
6. `.GCC/main.md`: add a milestone line, set the next active sprint.
7. Run the wrap ritual (`.claude/skills/wrap/SKILL.md`) so the milestone reaches `_spine.md` in the vault.
8. Commit. The owner merges the sprint branch to `main`; do not merge it yourself.

Report each step in one line and name the next sprint.
