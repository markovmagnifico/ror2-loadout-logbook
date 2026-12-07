# RoR2 Loadout Logbook

**Live site: https://markovmagnifico.github.io/ror2-loadout-logbook/**

A fan-made guide to every Risk of Rain 2 survivor: each loadout slot's options graded S–D from community consensus, an item tier list re-graded for each kit, and a short game plan.

Risk of Rain 2 and all of its art and text belong to Hopoo Games and Gearbox. This is an unofficial fan project.

## How it fits together

The site is built with [Astro](https://astro.build) into plain static pages: one per survivor, one per item, plus the home, Items and About pages. Every push to `main` builds it and publishes it to GitHub Pages (`.github/workflows/deploy.yml`); there is no manual deploy step.

| Path | What it is |
|---|---|
| `src/data/survivors.js` | Skill grades and commentary |
| `src/data/content.js` | Per-survivor role tags and game plans |
| `src/data/items.json` | Item grades: a general grade per item plus per-survivor adjustments (one entry per line) |
| `src/data/game.json` | Facts from the game files: skill text, cooldowns, base stats, the item catalogue. Generated, don't edit |
| `src/data/sources_*.html` | Source lists shown on the home page |
| `src/lib/data.js` | Joins the grades with the game data; everything the pages render comes through here |
| `src/components/` | Page pieces (grade chip, icon, skills board, item tier board, …), each with its own scoped CSS |
| `src/pages/` | One file per kind of page; `[survivor].astro` and `items/[item].astro` generate a page per entry |
| `src/styles/global.css` | Design tokens (colours, fonts, spacing) and the few shared primitives |
| `public/icons/` | Icons resized for the site. Generated, don't edit |
| `scripts/` | Data check, browser smoke test, `items.json` formatter |
| `gamedata/`, `assets/` | Raw extraction from the game (JSON + full-size sprites) |
| `tools/` | Windows-only PowerShell: game extraction, research helpers, screenshots |
| `research/` | Local library of source material (gitignored); `research/SOURCES.md` lists everything used |

## Commands

```powershell
npm install          # once
npm run dev          # local site with live reload: http://localhost:4321/ror2-loadout-logbook/
npm run check        # data check only (also runs at the start of every build)
npm run build        # -> dist/
npm run preview      # serve dist/ locally
npm run smoke        # with preview running: clicks through every page in Edge/Chrome, fails on errors
```

## Editing grades

- **Skills:** `src/data/survivors.js`. Grades are `best`, `good`, `sit`, `weak`, `avoid` (S–D) or `only`; `f:["new"]` shows the New tag.
- **Game plans and tags:** `src/data/content.js`.
- **Items:** `src/data/items.json`.
  - `base[name] = [grade, why, rankings, contested 0|1]`
  - `surv[survivor] = [[item, grade, why, "s"|"i" (sourced/inferred), loadout note, "u"|"d"|"c"|"x" (better/worse/core/contested)], …]`
  - Names must match the in-game English name. The data check fails the build if they don't.
- **General item grades** are the median of independent rankings. `research/synth/rankings_extra.tsv` holds hand-read placements from tier-list videos (`tools/tier_by_chapter.ps1` and `tools/tier_calls.ps1` help read them off transcripts). Then run `tools/rank_matrix.ps1`, `tools/apply_medians.ps1` and `tools/reconcile_survivors.ps1`; both of the last two rewrite `items.json` and re-run the formatter.

Push to `main` and the site updates in a minute or two.

## After a game patch (Windows)

```powershell
.\check-patch.ps1                 # has the game been patched since the data was extracted?
.\update-from-game.ps1            # re-extract game data + full-size icons (needs the game and AssetRipper)
.\tools\export-site-data.ps1      # -> src\data\game.json and public\icons
npm run build; .\check-patch.ps1 -Record
```

`update-from-game.ps1` only reads the game files. Refresh the full item catalogue with `tools/catalog_run.ps1` (slow, ~10 min). Icons whose sprite has an unusual name (Heresy items, pages, etc.) are mapped by hand in `tools/named_icons.ps1`. To add an item with no icon yet, add its bundle id to `tools/item_bundles.txt`.

## Tools

| Script | Use |
|---|---|
| `tools/export-site-data.ps1` | Game data + icons → `src/data/game.json`, `public/icons/` |
| `tools/ar_scan.ps1`, `ar_icons.ps1`, `ar_items.ps1` | Called by `update-from-game.ps1`: skill data, skill/portrait icons, item icons |
| `tools/catalog_run.ps1` + `ar_catalog.ps1` | Full item/equipment catalogue (`gamedata/catalog.json`) |
| `tools/named_icons.ps1` | Hand-mapped icons whose sprite names don't follow the usual pattern |
| `tools/find_sprites.ps1`, `def_icons.ps1` | Diagnostics: which bundle holds a sprite; which sprite a def references |
| `tools/yt_to_text.ps1`, `item_mentions.ps1`, `tier_calls.ps1`, `tier_by_chapter.ps1` | Reading YouTube transcripts for research |
| `tools/extract_threads.ps1`, `synth_parse.ps1` | Text out of saved Reddit pages; parsing research write-ups |
| `tools/rank_matrix.ps1`, `apply_medians.ps1`, `reconcile_survivors.ps1` | Ranking pipeline for item grades |
| `tools/make_preview.ps1` + `preview.html` | Renders `public/preview.png`, the link-preview image |
| `tools/shot.ps1` | Headless Edge screenshot of a page from `npm run preview` (`-Path "engineer/"`, `-Phone`) |

The N'tormat has no rarity in the game files; the export lists it with the N'kuhana pages. Two untiered leftovers (Ominous Loan Note, Ocular Battery) are skipped; the Loan Note points at the placeholder `texNullIcon`.

## License

Code and commentary: MIT (see `LICENSE`). Risk of Rain 2 art, icons, names and in-game text belong to Hopoo Games and Gearbox Software and are not covered by the license.

Spotted a wrong grade or a bug? [Open an issue](https://github.com/markovmagnifico/ror2-loadout-logbook/issues/new/choose).
