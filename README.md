# RoR2 Loadout Logbook

**Live site: https://markovmagnifico.github.io/ror2-loadout-logbook/**

A fan-made, single-page guide to every Risk of Rain 2 survivor: each loadout slot's options graded S–D from community consensus, plus item picks and a short game plan.

The built page is one self-contained HTML file (all icons embedded) and works offline.

Risk of Rain 2 and all of its art and text belong to Hopoo Games and Gearbox. This is an unofficial fan project.

## Layout

| Path | What it is |
|---|---|
| `src/template.html` | Page markup, CSS tokens/components and render code |
| `src/data.js` | Skill grades and commentary (`DATA`) |
| `src/content.js` | Per-survivor role tags and game plans (`CONTENT`) |
| `src/items.js` | Item grades (`ITEMDATA`): a general grade per item plus per-survivor adjustments |
| `gamedata/catalog.json` | Every item and equipment from the game files (`tools/catalog_run.ps1`) |
| `src/sources_*.html` | Source lists shown on the home page |
| `gamedata/*.json` | Facts extracted from the game: names, descriptions, cooldowns, base stats, item rarities |
| `assets/` | Icons extracted from the game (skills, portraits, items) |
| `tools/` | Extraction helpers, a screenshot helper, research helpers and the item bundle list |
| `research/` | Local library of source material (gitignored); `research/SOURCES.md` lists everything used |

## Commands (PowerShell, from the repo root)

```powershell
.\build.ps1                 # -> dist\index.html
.\deploy.ps1                # build + publish to GitHub Pages (gh-pages branch)
.\check-patch.ps1          # has the game been patched since the site's data was extracted?
.\update-from-game.ps1      # after a game patch: re-extract game data + icons, then build
.\tools\shot.ps1 -Hash "#/huntress" -Name huntress   # headless screenshot for checking layout
```

If PowerShell blocks scripts, prefix with `powershell -ExecutionPolicy Bypass -File`.

## Editing

- Change a grade or comment: edit `src/data.js`. Grades are `best`, `good`, `sit`, `weak`, `avoid` (S–D) or `only`.
- Change game plans or tags: edit `src/content.js`.
- Change item grades: edit `src/items.js`. `base[name] = [grade, why, rankings, contested]`; `surv[survivor] = [[item, grade, why, "s"|"i" (sourced/inferred), loadout note, "u"|"d"|"c"|"x" (better/worse/core/contested)], ...]`. Names must match the in-game English name.
- General grades are the median of independent rankings: `research/synth/rankings_extra.tsv` holds hand-read placements from tier-list videos (add a line per item when you watch a new one; `tools/tier_by_chapter.ps1` and `tools/tier_calls.ps1` help read them off transcripts). Then run `tools/rank_matrix.ps1` (writes `research/synth/rankings.tsv`), `tools/apply_medians.ps1` (sets grades, ranking counts and contested flags in `src/items.js`) and `tools/reconcile_survivors.ps1` (keeps survivor adjustments consistent).
- `tools/synth_parse.ps1` + `tools/synth_to_items.ps1` generated `src/items.js` from the first research pass; re-running them overwrites hand edits.
- Refresh the full item catalogue after a patch: `tools/catalog_run.ps1` (slow, ~10 min), then `build.ps1`.
- Icons whose sprite has an unusual name (Heresy items, pages, etc.) are mapped by hand in `tools/named_icons.ps1`; add a line there and run it.
- Add an item that has no icon yet: add its bundle id to `tools/item_bundles.txt` and run `update-from-game.ps1`.

`update-from-game.ps1` needs a local install of the game and [AssetRipper](https://github.com/AssetRipper/AssetRipper) (paths are parameters). It only reads the game files.

## Tools

| Script | Use |
|---|---|
| `tools/ar_scan.ps1`, `ar_icons.ps1`, `ar_items.ps1` | Called by `update-from-game.ps1`: skill data, skill/portrait icons, item icons |
| `tools/catalog_run.ps1` + `ar_catalog.ps1` | Full item/equipment catalogue (`gamedata/catalog.json`) |
| `tools/named_icons.ps1` | Hand-mapped icons whose sprite names don't follow the usual pattern |
| `tools/find_sprites.ps1`, `def_icons.ps1` | Diagnostics: which bundle holds a sprite; which sprite a def references |
| `tools/yt_to_text.ps1`, `item_mentions.ps1`, `tier_calls.ps1`, `tier_by_chapter.ps1` | Reading YouTube transcripts for research |
| `tools/extract_threads.ps1` | Text out of saved Reddit pages |
| `tools/synth_parse.ps1`, `synth_to_items.ps1` | One-off generator for the first `items.js` (overwrites hand edits) |
| `tools/rank_matrix.ps1`, `apply_medians.ps1`, `reconcile_survivors.ps1` | Ranking pipeline for item grades |
| `tools/make_preview.ps1` + `preview.html` | Renders `assets/preview.png`, the link-preview image (deploy publishes it) |
| `tools/shot.ps1` | Headless Edge screenshot (`-Phone` for narrow) |

Two untiered leftovers in the game files (Ominous Loan Note, Ocular Battery) are skipped by the build; the Loan Note points at the placeholder `texNullIcon`. `tools/def_icons.ps1` shows which sprite a def references when an icon goes missing.

## License

Code and commentary: MIT (see `LICENSE`). Risk of Rain 2 art, icons, names and in-game text belong to Hopoo Games and Gearbox Software and are not covered by the license.

Spotted a wrong grade or a bug? [Open an issue](https://github.com/markovmagnifico/ror2-loadout-logbook/issues/new/choose).
