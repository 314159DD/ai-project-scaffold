# .GCC/ - AI decision memory

Committed to git. It lets a new agent pick up where the last one stopped without re-reading the whole project.

```
.GCC/
├── main.md          # Active focus, objectives, milestones, waiting on
├── log.md           # Decision trail (optional, max 50 entries)
├── archive/         # Older log entries, one file per year
└── branches/        # Experiment isolation (create only when spiking)
    └── <name>/
        ├── summary.md
        └── log.md
```

## main.md - always kept

`/orient` reads it first, `/wrap` refreshes it. Update it when:

- The focus shifts → Active Focus
- A sprint or release ships → one milestone line
- Something is blocked on someone else → add or remove a line under Waiting on
- An experiment branch starts or ends → Active Experiment Branches

## log.md - optional

The `Decision log` row in the Project setup table in `CLAUDE.md` switches it on or off.

Keep it **on** when decisions have no other home: a solo project, tracker `files`, or work where the reasoning would otherwise stay in a chat.

Turn it **off** when tickets, pull requests and commit messages already carry the reasoning. A second trail that repeats them goes stale. With the log off, `/orient` skips it and `/wrap` writes the next step into `main.md`.

When it is on, append an entry only for something the code, the ticket and the commit do not already say:

- Chose approach A over B, and why
- Hit a dead end and pivoted, and what that taught
- The session ends mid-investigation, and what comes next
- A constraint that is not obvious from the code

Format:

```
---
**[OTA-###]** YYYY-MM-DDTHH:MM:SSZ
- **Observation:** what you noticed
- **Thought:** your reasoning
- **Action:** what you did (or left for the next session)
```

Max 50 entries. Beyond that, move the oldest to `archive/log-YYYY.md`. Nothing is deleted; `/orient` just does not load the archive.

## Experiment branches

For a risky or parallel approach that should not pollute the main trail:

```bash
mkdir -p .GCC/branches/try-websockets
# Add an Active Experiment Branches entry in .GCC/main.md
# Log the experiment in .GCC/branches/try-websockets/log.md
# When done: write summary.md, merge findings into main.md, remove the entry
```
