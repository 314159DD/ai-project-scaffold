---
name: wrap
description: Close ritual for a work session, and capture of anything worth keeping. Use when the user types /wrap, or signals the end of a session ("that's it", "thanks", "tomorrow", "new chat", "I'm done", "das war's", "morgen weiter"), or drops something mid-session that should outlive the chat. Proposes notes for the knowledge vault, writes them only after the user confirms, then brings .GCC and the open-task list up to date.
---

# /wrap: capture and close

Two modes, pick by context:

- **Mid-session drop:** one focused capture, then back to work.
- **End of session:** note proposals plus the housekeeping in step 5.

Nothing is written to the vault without the user's yes. An empty wrap beats a polluted vault. Answer in the user's language.

## 1. Scan

Go through the conversation since the session start or the last wrap.

## 2. Filter

Vault-worthy:

- **Reusable insight:** a pattern or lesson that holds in another project or session
- **Milestone:** something shipped that earns a line in `_spine.md`
- **Stakeholder document:** meeting prep, a communication artifact or a strategy frame that still has value in a week
- **Decision with rationale** that matters beyond this project

Not vault-worthy, and where it goes instead:

| What | Where |
|---|---|
| Routine ticket and PR work, bug-fix details | The ticket or PR |
| Which ticket comes next | The tracker, or `internal/open-tasks.md` |
| A local decision or dead end | `.GCC/log.md` if the decision log is on, otherwise the ticket or the commit message |
| What we wait on from someone else | `.GCC/main.md`, section "Waiting on" |
| Specs, architecture, research | `plan/` |
| Candid reads on people, raw transcripts | `internal/` |
| Status without a new insight, nice-to-know without reuse | Nowhere |

A point that an existing note already covers extends that note. If unsure, do not write.

## 3. Propose

List each proposed note as `YYYY-MM-DD-slug.md` with a one-line hook. If nothing qualifies, say "nothing vault-worthy" and go to step 5.

## 4. Write (after confirmation, per note)

The vault path and project slug are in the `## Project setup` table in `CLAUDE.md` and in `KNOWLEDGE.md`. Write to `<vault>/1-projects/<slug>/notes/`.

- Follow the frontmatter of the notes already there. In an empty folder use `id`, `created`, `updated`, `type: atom`, `project`, `tags`, `status`, `related`.
- Link related notes and `_spine` with `[[wikilinks]]`.
- Never copy `plan/` content into the vault. Link to it.
- For a milestone, add one line to `_spine.md` and refresh its "RESUME HERE" section.

If no vault is configured, say so and offer `notes.md` (shareable) or `internal/` (private) instead.

## 5. Housekeeping (end of session only)

1. `.GCC/log.md`, only if the `Decision log` row in the Project setup table is `on`: append an entry if the session held a non-trivial decision, a pivot, or stops mid-investigation (then name the next step). Over 50 entries, move the oldest to `.GCC/archive/log-YYYY.md`.
2. `.GCC/main.md`: refresh the date and active focus, add a milestone line if one shipped. With the decision log off, the next step for an unfinished investigation goes into Active Focus.
3. `internal/open-tasks.md` if it exists: add new hot items, remove items done more than seven days ago.
4. Commit the changes in `.GCC/`, `plan/` and `notes.md` with a message like `wrap: <topic>`. Push only if the user asked for it in this project.

## 6. Confirm

List what was written, with full paths, and one line on where the next session picks up.
