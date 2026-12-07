# RoR2 Loadout Logbook

A fan-made, single-page guide to every Risk of Rain 2 survivor: each loadout slot's options graded S–D from community consensus, plus item picks and a short game plan.

The built page is one self-contained HTML file (all icons embedded) and works offline.

Risk of Rain 2 and all of its art and text belong to Hopoo Games and Gearbox. This is an unofficial fan project.

## Layout

| Path | What it is |
|---|---|
| `src/template.html` | Page markup, CSS tokens/components and render code |
| `src/data.js` | Skill grades and commentary (`DATA`) |
| `src/content.js` | Per-survivor items, equipment and game plans (`CONTENT`) |
| `src/sources_*.html` | Source lists shown on the home page |
| `gamedata/*.json` | Facts extracted from the game: names, descriptions, cooldowns, base stats, item rarities |
| `assets/` | Icons extracted from the game (skills, portraits, items) |
| `tools/` | Extraction helpers, a screenshot helper, research helpers and the item bundle list |
| `research/` | Local library of source material (gitignored); `research/SOURCES.md` lists everything used |

## Commands (PowerShell, from the repo root)

```powershell
.\build.ps1                 # -> dist\index.html
.\deploy.ps1                # build + publish to GitHub Pages (gh-pages branch)
.\update-from-game.ps1      # after a game patch: re-extract game data + icons, then build
.\tools\shot.ps1 -Hash "#/huntress" -Name huntress   # headless screenshot for checking layout
```

If PowerShell blocks scripts, prefix with `powershell -ExecutionPolicy Bypass -File`.

## Editing

- Change a grade or comment: edit `src/data.js`. Grades are `best`, `good`, `sit`, `weak`, `avoid` (S–D) or `only`.
- Change items or game plans: edit `src/content.js`. Item names must match the in-game English name.
- Add an item that has no icon yet: add its bundle id to `tools/item_bundles.txt` and run `update-from-game.ps1`.

`update-from-game.ps1` needs a local install of the game and [AssetRipper](https://github.com/AssetRipper/AssetRipper) (paths are parameters). It only reads the game files.
