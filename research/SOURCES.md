# Research sources

Everything the guide's grades, item picks and game plans are based on. Only this file is committed; the
material itself lives next to it in `research/` (gitignored) so it can be re-read, but isn't republished.

| Folder | What's in it | How it got there |
|---|---|---|
| `reddit/` | 33 saved r/riskofrain threads (HTML) + `_extracted_text.txt` | Saved by hand from a browser (Reddit blocks automated access); text via `tools/extract_threads.ps1` |
| `youtube/` | Transcripts (`.txt`), raw captions (`.vtt`), metadata, `_items_*` digests | `yt-dlp --skip-download` (captions only), then `tools/yt_to_text.ps1` and `tools/item_mentions.ps1` |
| `wiki/` | Per-survivor proc coefficients and item notes | riskofrain2.wiki.gg, via a summarising web fetch (verify before quoting) |
| `steam/` | (empty) | Steam guide pages rate-limited the fetcher on 2026-12-06; retry later |

Game facts (names, descriptions, cooldowns, base stats, icons, rarities) come from the game files themselves via
`update-from-game.ps1`, not from any of these sources.

## How sources are weighed
- Skill grades: wiki + recent guides + Reddit threads; disagreement is noted in the slot note.
- Item picks: kit mechanics (wiki proc coefficients and interactions) first, then survivor guides (YouTube) and threads.
- Newer survivors (Operator, Drifter, Enforcer, Acolyte) have the thinnest coverage; prefer 2025-2026 material.

## YouTube (captions fetched 2026-12-06)
| Uploaded | Channel | Video | Views | Captions |
|---|---|---|---|---|
| 2022-03-26 | Woolie | [Guide to Playing ALL Survivors in Risk of Rain 2 (Void DLC)](https://www.youtube.com/watch?v=h28q6TCBla0) | 1,042,481 | yes |
| 2024-09-01 | Woolie | [How to play the Seeker - Complete Survivor Guide (Risk of Rain 2 Seekers DLC)](https://www.youtube.com/watch?v=nP3fyNe9kSQ) | 222,728 | yes |
| 2024-09-02 | Donut7745 | [THE FALSE SON CHARACTER GUIDE / Risk of Rain 2](https://www.youtube.com/watch?v=735E3OkzYMw) | 3,763 | yes |
| 2024-09-03 | Woolie | [Item & Equipment Tierlist - Seekers of the Storm DLC (Risk of Rain 2)](https://www.youtube.com/watch?v=39QAsfHTBxQ) | 272,838 | yes |
| 2024-09-14 | Woolie | [How to play Chef - Complete Survivor Guide (Risk of Rain 2 Seekers DLC)](https://www.youtube.com/watch?v=BcqjIhuzLgg) | 133,718 | yes |
| 2024-10-10 | rndThursday | [The DEFINITIVE Item Tier List for the Seekers of the Storm DLC](https://www.youtube.com/watch?v=lTrf5vVKAyU) | 64,780 | yes |
| 2025-03-26 | SocksNeedsHelp | [(Finally) Ranking every item from the Seekers of the Storm DLC / Risk of Rain 2](https://www.youtube.com/watch?v=GM7iVpF6UzU) | 2,924 | yes |
| 2025-06-02 | rndThursday | [Best Loadouts for the Seekers of the Storm Survivors](https://www.youtube.com/watch?v=2gmZeq4tMO4) | 139,535 | yes |
| 2025-06-26 | Mishic | [The ULTIMATE False Son Character Guide (Unlock ALL Abilities + Growth Explained)](https://www.youtube.com/watch?v=9pCbAerbOzI) | 52,188 | yes |
| 2025-09-06 | Deltsong | [This Feels Like the Best False Son Loadout / Eclipse 8 Gameplay / Risk of Rain 2](https://www.youtube.com/watch?v=z8nyQqU1dZ8) | 7,116 | yes |
| 2025-11-20 | MoonGaming | [Most Broken Drifter Build: Risk of Rain 2 Alloyed Collective](https://www.youtube.com/watch?v=Phc5KPr3ugw) | 1,435 | yes |
| 2025-11-24 | rndThursday | [How Drifter Breaks the Game - Drifter Guide](https://www.youtube.com/watch?v=YYWdZfZpPp8) | 403,978 | yes |
| 2025-11-25 | Pixela7e | [DRIFTER GUIDE / Risk of Rain 2 Alloyed Collective](https://www.youtube.com/watch?v=GKbharkc71E) | 1,345 | yes |
| 2025-11-25 | Woolie | [Operator Character Guide (Risk of Rain 2 Alloyed Collective)](https://www.youtube.com/watch?v=TFx5YMvdem4) | 101,798 | yes |
| 2025-11-29 | Woolie | [Drifter Character Guide (Risk of Rain 2 Alloyed Collective)](https://www.youtube.com/watch?v=HyuoX5j-1e4) | 56,018 | yes |
| 2026-02-09 | rndThursday | [How Operator Breaks the Game - Operator Guide](https://www.youtube.com/watch?v=S651l-KxtXc) | 219,179 | yes |
| 2026-03-29 | rndThursday | [Best Operator & Drifter Loadouts / Risk of Rain 2](https://www.youtube.com/watch?v=PHL3V1ZgLVg) | 38,366 | yes |
| 2026-08-27 | DeathMan 2  | [Is Operator's Drone Build Actually Broken on MONSOON ?? / Risk Of Rain 2](https://www.youtube.com/watch?v=JHjw_W0teMU) | 171 | no captions |
| 2026-09-28 | TrentoMento | [I've Played Acolyte & Enforcer: Here's What You Need To Know!](https://www.youtube.com/watch?v=0QjODDZsodw) | 160,132 | yes |
| 2026-10-15 | rndThursday | [Best Loadouts for Hallowed Concepts - Risk of Rain 2](https://www.youtube.com/watch?v=NqlnONCsIQw) | 256,880 | yes |
| 2026-10-23 | RedRoc | [OPERATOR GUIDE - Risk of Rain 2](https://www.youtube.com/watch?v=M8sF3k0UYIo) | 424 | yes |
| 2026-10-27 | cinika1 | [ACOLYTE Character Guide for Noobs (Hallowed Concepts DLC) - Risk of Rain 2](https://www.youtube.com/watch?v=MYUsHU9deUE) | 25,859 | yes |

## Reddit threads (saved 2026)
- [Am I missing something with False Son_](https://www.reddit.com/r/riskofrain/comments/1x3p9dk/am_i_missing_something_with_false_son/)
- [An actual poison acrid tier list](https://www.reddit.com/r/riskofrain/comments/16m8bvr/an_actual_poison_acrid_tier_list/)
- [An actual PSA about Enforcer's Alt Utility (illustration about my personal revelation included)](https://www.reddit.com/r/riskofrain/comments/1x793dh/an_actual_psa_about_enforcers_alt_utility/)
- [Any tips for operator_ not so different_](https://www.reddit.com/r/riskofrain/comments/1p1fwoj/any_tips_for_operator_not_so_different/)
- [Anyone want to convince me that Enforcers alternate M2 and utility aren't complete ass_](https://www.reddit.com/r/riskofrain/comments/1x1gu7u/anyone_want_to_convince_me_that_enforcers/)
- [Artificer New Utility (Tectonic Blast) needs work(lack of range)](https://www.reddit.com/r/riskofrain/comments/1x5442g/artificer_new_utility_tectonic_blast_needs/)
- [Bandit_ Lights Out vs. Desperado](https://www.reddit.com/r/riskofrain/comments/xi65xi/bandit_lights_out_vs_desperado/)
- [Best survivor is Seeker.](https://www.reddit.com/r/riskofrain/comments/1twvcg1/best_survivor_is_seeker/)
- [Drifter Loadouts](https://www.reddit.com/r/riskofrain/comments/1p1bidy/drifter_loadouts/)
- [For those who've gotten this already what are your opinions_](https://www.reddit.com/r/riskofrain/comments/1x6fq79/for_those_whove_gotten_this_already_what_are_your/)
- [Hear me out on operator.](https://www.reddit.com/r/riskofrain/comments/1ww57tj/hear_me_out_on_operator/)
- [How does everyone feel about the new skills devs gave to some of the older characters_](https://www.reddit.com/r/riskofrain/comments/1x46ilx/how_does_everyone_feel_about_the_new_skills_devs/)
- [How to actually play Acolyte (and not suck as her)](https://www.reddit.com/r/riskofrain/comments/1x3tw1o/how_to_actually_play_acolyte_and_not_suck_as_her/)
- [Is there any reason to not run the secondary laser on false son_](https://www.reddit.com/r/riskofrain/comments/1l7yntc/is_there_any_reason_to_not_run_the_secondary/)
- [Isn't Operator just a powercreep of Engineer_](https://www.reddit.com/r/riskofrain/comments/1nczh31/isnt_operator_just_a_powercreep_of_engineer/)
- [Item tier list for False Son](https://www.reddit.com/r/riskofrain/comments/1fzdpeo/item_tier_list_for_false_son/)
- [I've played some other classes but everything feels weak compared to Operator...](https://www.reddit.com/r/riskofrain/comments/1uavqso/ive_played_some_other_classes_but_everything/)
- [lights out vs desperado (i cant draw revolvers help)](https://www.reddit.com/r/riskofrain/comments/149671u/lights_out_vs_desperado_i_cant_draw_revolvers_help/)
- [Love using operator, but he feels so frail _( any tips_](https://www.reddit.com/r/riskofrain/comments/1wn1hp7/love_using_operator_but_he_feels_so_frail_any_tips/)
- [My attempt at an in-depth Acolyte Guide](https://www.reddit.com/r/riskofrain/comments/1xj5o9u/my_attempt_at_an_indepth_acolyte_guide/)
- [My Eclipse 8 survivor tier list after 1200 hours of consistent play (details in post)](https://www.reddit.com/r/riskofrain/comments/1u3sywu/my_eclipse_8_survivor_tier_list_after_1200_hours/)
- [My Enforcer Tierlist](https://www.reddit.com/r/riskofrain/comments/1xvm46o/my_enforcer_tierlist/)
- [my improved tier list of items on drifter after more testing and getting good sleep (eclipse 8 no loop and no lunars _ food items so it's less confusing)](https://www.reddit.com/r/riskofrain/comments/1wv4rsu/my_improved_tier_list_of_items_on_drifter_after/)
- [New Engineer primary (Laser Cutter) heals MUL-T](https://www.reddit.com/r/riskofrain/comments/1xp1phb/new_engineer_primary_laser_cutter_heals_mult/)
- [Objectively the best Enforcer build](https://www.reddit.com/r/riskofrain/comments/1x23g1r/objectively_the_best_enforcer_build/)
- [Poison or Blight for Acrid_](https://www.reddit.com/r/riskofrain/comments/p63xgs/poison_or_blight_for_acrid/)
- [REX gets a bit more utility out of Goobo Jr with Proliferation](https://www.reddit.com/r/riskofrain/comments/1y2fgzo/rex_gets_a_bit_more_utility_out_of_goobo_jr_with/)
- [ROR2 - early Acolyte items tier list after 20ish hours on the character (no lunars). Thoughts_](https://www.reddit.com/r/riskofrain/comments/1x4xazn/ror2_early_acolyte_items_tier_list_after_20ish/)
- [Seeker is both the strongest and coincidentally least popular survivor in the game](https://www.reddit.com/r/riskofrain/comments/1xgxdfb/seeker_is_both_the_strongest_and_coincidentally/)
- [Seeker item tier list from the lens of a new player (under 100 hours)](https://www.reddit.com/r/riskofrain/comments/1qw2ge7/seeker_item_tier_list_from_the_lens_of_a_new/)
- [Struggling with Laser Cyclone and trying to use in runs, any tips_](https://www.reddit.com/r/riskofrain/comments/1xdff4n/struggling_with_laser_cyclone_and_trying_to_use/)
- [What are the best items for operator](https://www.reddit.com/r/riskofrain/comments/1p2g1ye/what_are_the_best_items_for_operator/)
- [What is the best loadout for Seeker and False son_](https://www.reddit.com/r/riskofrain/comments/1m53lj7/what_is_the_best_loadout_for_seeker_and_false_son/)

## Wiki (riskofrain2.wiki.gg, fetched 2026-12-06)
Survivor pages: Acolyte, Enforcer, Operator, Drifter, Seeker, False Son, CHEF, Railgunner, Void Fiend, Engineer, REX,
Captain, Artificer, Commando, Huntress, Bandit, MUL-T, Mercenary, Loader, Acrid. Notes in `wiki/*.md`.

## Web guides
- [games.gg build guide](https://games.gg/risk-of-rain-2/guides/risk-of-rain-2-build-guide-best-items-and-combinations/) (updated 2026-11-05): agrees with the Enforcer, Acolyte and MUL-T picks.
- Fextralife build pages: templated and low-confidence; used as one input only in the first pass.
- Gamebrief / GamerBlurb survivor builds: fetch blocked (403); not used.

## Steam guides (to retry)
- [Item Builds](https://steamcommunity.com/sharedfiles/filedetails/?id=2494553860)
- [In-Depth Items Guide](https://steamcommunity.com/sharedfiles/filedetails/?id=1706313270)
- [Artificer: Items Tier List](https://steamcommunity.com/sharedfiles/filedetails/?id=2964000208)
- [Item guide for void fiend](https://steamcommunity.com/sharedfiles/filedetails/?id=2775783244)
## Item research pass (2026-12-06)
Four research agents wrote the item tables in `research/synth/` (`baseline.md`, `survivors_base1.md`, `survivors_base2.md`, `survivors_dlc.md`); each file's header lists the exact sources per row id. `tools/synth_parse.ps1` + `tools/synth_to_items.ps1` turned them into `src/items.js`, which is now edited by hand. Videos added in this pass:

| Date | Title | Channel | URL |
|---|---|---|---|

## Skill-grade pass (2026-12-06)

Checked skill grades for the newer survivors and the October 2026 skills against the most recent loadout videos. Main sources:
- brianbrian121, Ranking Every Change in the Latest Hallowed Concepts DLC (2026-11-03): https://www.youtube.com/watch?v=SVDlkfn9_Y4
- rndThursday, Best Loadouts for Hallowed Concepts (2026-10-15): https://www.youtube.com/watch?v=NqlnONCsIQw
- rndThursday, Best Operator & Drifter Loadouts (2026-03-29): https://www.youtube.com/watch?v=PHL3V1ZgLVg
- rndThursday, Best Loadouts for the Seekers of the Storm Survivors (2025-06-02): https://www.youtube.com/watch?v=2gmZeq4tMO4
- Cross-checks: Woolie and RedRoc Operator guides, rndThursday Operator guide, cinika1 and MySpaceGuide Acolyte/Enforcer guides.

Changes: Sojourn, Ice Box, Amp Core, Cleanup, Shield Tackle and Dark Summons up to S; FIREWALL, Surge Protection and Anima Echo down to C; Acolyte's passives now contested (Grace safer, Favor higher ceiling). Laser Cutter stays contested (sources split hard).

Lunar items got a second ranking: rndThursday, Ranking every lunar item (2022-08-04), https://www.youtube.com/watch?v=AeTmURbEJEE (source id RT22 in rankings_extra.tsv). 12 lunar grades moved to the median of the two rankings.

Boss items got another ranking: TrentoMento, Perfectly Ranking The Best BOSS Items (2024-12-09), https://www.youtube.com/watch?v=1BvzCUlxlSU (source id TM24). Mired Urn and Queen's Gland moved C to B.
