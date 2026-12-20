> **PRIVATE - DO NOT SHARE**
> Nothing in this folder leaves the local machine. Not committed to a public repo, not pasted into shared docs, not handed to clients or collaborators.

# Internal

Private workspace for things that need to be written down but should never be shared - not in `plan/`, not in deliverables, not in chat with anyone but you.

## What goes here

- Candid stakeholder reads - communication style, blind spots, political dynamics
- Risks you've spotted but haven't surfaced yet
- Raw transcripts before redaction
- Half-baked ideas, gut reactions, "X said Y but means Z" notes
- Strategic notes you wouldn't want a future cofounder/employee/client to read at the wrong moment
- "What I'd do differently" reflections
- `open-tasks.md`: your own running list of what is hot, if you keep one. `/wrap` tidies it at the end of a session.

## What does NOT go here

- Specs, decisions, architecture → `../plan/`
- Project scratchpad (safe-to-share running notes) → `../notes.md`
- AI session decision trail → `../.GCC/log.md`

## Conventions

- Every file starts with the PRIVATE banner above. The banner travels with the file if it's ever copied, so the warning can't be lost.
- This folder is committed by default (it's in *your* git, not a public mirror). If you push to a public remote, **either gitignore `internal/` or use a private repo**.
- If the project repo will eventually go public, gitignore `internal/` *before* the first push.
