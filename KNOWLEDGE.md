# Knowledge Vault Bridge

This repo is the **machine layer**. The human-readable narrative lives in the central
PARA vault, not in this repo.

| Layer | Lives in | Contains |
|---|---|---|
| Machine (source of truth) | this repo, `plan/` | specs, roadmap, sprints, decisions, research |
| Human (narrative + resume) | vault: `knowledge/1-projects/<project-name>/` | project dossier, `_spine.md` resume pointer, cross-project links |

## Project dossier

**Vault path:** `knowledge/1-projects/<project-name>/` <!-- fill in on kickoff, same value as in the Project setup table in CLAUDE.md -->

The vault is written by the `/wrap` ritual (`.claude/skills/wrap/SKILL.md`) and only after the owner confirms each note. Atomic notes go to `notes/` inside the project dossier.

Minimum contents:

- `_spine.md` - the resume pointer. Starts with a "RESUME HERE" section, links back to
  this repo's `plan/roadmap.md` and active sprint. Updated at every `/wrap`.
- Optional narrative notes (context, stakeholder story, why this project exists) that
  don't fit the plan/ format. Link across projects with `[[wikilinks]]`.

## Rules

1. **Never duplicate.** If it's a spec, roadmap item, decision, or research finding, it
   lives in `plan/` and the vault *links* to it. The vault holds narrative and
   cross-project connections only.
2. **One vault, many projects.** No per-repo Obsidian vaults. The vault is its own git
   repo, so the project dossier is versioned and portable independently of this repo.
3. **Handoff exception:** when handing this repo to an external party, export a one-time
   snapshot of the project dossier into `plan/archive/dossier-snapshot-YYYY-MM-DD.md`.
   That's a copy at the exit, not a second maintained version.
