# Per-survivor item adjustments, set 1: Commando, Huntress, Bandit, MUL-T, Engineer, Artificer, Mercenary

Compiled 2026-12-06. This file only covers how an item's value on each survivor differs from the general baseline tier, which another agent is building. Grades run S to D and apply to that survivor only. Direction: **up** = better than its general value, **down** = worse, **core** = a must-have for this survivor even if it is good on everyone.
Basis: **sourced** = a guide, thread or wiki says it. **inferred** = my own reasoning from the survivor's kit; the mechanic is named in the row.

## Sources

| id | Title | Channel / origin | Date | URL / path |
|---|---|---|---|---|
| W22 | Guide to Playing ALL Survivors in Risk of Rain 2 (Void DLC) | Woolie | 2022-03-26 | https://www.youtube.com/watch?v=h28q6TCBla0 |
| WLOOT | How to determine GOOD LOOT on ANY survivor | Woolie | 2019-10-28 | https://www.youtube.com/watch?v=B1Ea0plwD1M (new) |
| WBAN | Bandit Character Guide | Woolie | 2021-03-29 | https://www.youtube.com/watch?v=IVytB3DWAls (new) |
| RTCOM | Commando Guide | rndThursday | 2020-10-16 | https://www.youtube.com/watch?v=7HAB3ItLj4w (new) |
| RTENG | Engineer Character Guide | rndThursday | 2019-11-27 | https://www.youtube.com/watch?v=PyTRdjPFlT0 (new) |
| ENMERC | How to Crush Monsoon, Fly, and Get Almost Invincible as The Mercenary | Enrin | 2022-02-20 | https://www.youtube.com/watch?v=6HMl1jerkuU (new; small channel, gameplay commentary, low weight) |
| RTHC | Best Loadouts for Hallowed Concepts | rndThursday | 2026-10-15 | https://www.youtube.com/watch?v=NqlnONCsIQw |
| RTSOTS | The DEFINITIVE Item Tier List for the Seekers of the Storm DLC | rndThursday | 2024-10-10 | https://www.youtube.com/watch?v=lTrf5vVKAyU |
| SNH | (Finally) Ranking every item from the Seekers of the Storm DLC | SocksNeedsHelp | 2025-03-26 | https://www.youtube.com/watch?v=GM7iVpF6UzU |
| ECHO | Ranking Every Red Item in Risk of Rain 2 (2026) | EchoTM | 2026-10-24 | https://www.youtube.com/watch?v=9F18I4XaZnc |
| WIKI | riskofrain2.wiki.gg survivor pages (proc coefficients, item notes) | wiki.gg | fetched 2026-12-06 | research/wiki/base_part2.md, research/wiki/dlc1_and_base_part1.md |
| R-E8 | "My Eclipse 8 survivor tier list after 1200 hours" + comments | r/riskofrain | 2026-06-12 | research/reddit/_extracted_text.txt |
| R-NEW | "How does everyone feel about the new skills devs gave to some of the older characters?" | r/riskofrain | 2026-10-12 | same |
| R-LOD | "Bandit: Lights Out vs. Desperado" (2022-09-19) and "lights out vs desperado (i cant draw revolvers help)" (2023-06-14) | r/riskofrain | 2022/2023 | same |
| R-CYC | "Struggling with Laser Cyclone..." | r/riskofrain | 2026-10-23 | same |
| R-TECT | "Artificer New Utility (Tectonic Blast) needs work" | r/riskofrain | 2026-10-13 | same |

Notes on sources:
- Older guides (2019-2022) predate the SotS item reworks and the Hallowed Concepts skill changes. They're used here only for kit interactions that still hold, such as Bungus on stationary turrets or Bandit's reload and attack speed.
- Downloads: 5 of 6 attempted caption downloads worked. One video (a Huntress guide) is private, and YouTube returned a 429 on one fallback subtitle track, so I stopped downloading after that batch. Survivor-specific guides for Huntress, MUL-T, Artificer and Mercenary from established channels were not fetched, so those sections lean more on the wiki and inference.

---

## Commando
High fire rate with 1.0 proc on every skill, so he wants on-hit items and attack speed. Double Tap loses damage with range, so he fights close. He has no burst outside his special, which makes band procs depend on the special loadout.

| Item | Grade on this survivor (S-D) | Direction vs general (up/down/core) | Why (<=20 words) | Basis (sourced/inferred) | Source ids |
|---|---|---|---|---|---|
| Shuriken | S | up | Reliable way to proc Kjaro's/Runald's off a primary that never reaches 400%; called a "godsend". | sourced | W22, R-E8 |
| Soldier's Syringe | S | core | Double Tap at 1.0 proc turns attack speed directly into item procs. | sourced | RTCOM, src/content.js |
| Tri-Tip Dagger | S | up | Fast 1.0-proc hits stack bleed quickly; RTCOM names Commando one of the best users. | sourced | RTCOM |
| Ukulele | S | core | High proc coefficient makes it better on him than on most; gives his single-target gun AoE. | sourced | RTCOM |
| Electric Boomerang | S | up | "Proc heaven" on rapid-fire survivors; Commando named specifically by both rankers. | sourced | SNH, ECHO |
| Runic Lens | A | up | Every Double Tap shot adds activation chance; Commando used as the example of fast ramping. | sourced | ECHO |
| Kjaro's Band | A | up (loadout) | Frag Grenade/Sabotage (400% per explosive) proc it; Suppressive Fire can't. Down to B with Suppressive Fire. | sourced | RTHC, WIKI, R-E8 |
| Runald's Band | A | up (loadout) | Same trigger as Kjaro's; Sabotage guarantees it. | sourced | RTHC, WIKI |
| Backup Magazine | A | up | Extra Phase Blast charges, his main burst. | sourced | RTCOM, src/content.js |
| Predatory Instincts | A | up | Attack speed on crit feeds his on-hit engine. | sourced | RTCOM |
| Focus Crystal | B | up | Double Tap has heavy falloff (up to ~50%) at medium range, so he already plays near 13m. | inferred (damage falloff, from W22/RTCOM) | W22, RTCOM |
| Gasoline | B | up | Covers his weak early AoE. | sourced | RTCOM |
| Purity | B | up (conditional) | Good when you have few on-hit items; it cuts proc chance, so skip it once you have proc stacks. | sourced | RTCOM |
| Light Flux Pauldron | D | down | Halves attack speed, his main scaling stat; cooldown cut barely matters. | inferred (attack-speed reliance); confirms content.js | src/content.js |
| Ocular HUD (equipment) | A | up | 8s of guaranteed crit on fast 1.0-proc hits; boss windows. | inferred (hit rate x crit items) | src/content.js |
| Gorag's Opus (equipment) | A | up | Attack-speed burst for a survivor that scales on attack speed. | inferred | src/content.js |

## Huntress
Auto-aim primary that fires while sprinting. Strafe is 1.0 proc. Flurry is 0.7 but doubles its arrows on crit. Lowest HP (90), always moving and ranged. Laser Glaive is her only AoE.

| Item | Grade on this survivor (S-D) | Direction vs general (up/down/core) | Why (<=20 words) | Basis (sourced/inferred) | Source ids |
|---|---|---|---|---|---|
| Lens-Maker's Glasses | S | up (Flurry) | Crit doubles Flurry's arrows; crit is the condition for switching to Flurry. A with Strafe. | sourced | WIKI, src/data.js, src/content.js |
| Predatory Instincts | A | up | Builds fast with Flurry's many hits. | sourced | WIKI |
| Backup Magazine | A | up | Repeated Glaives (her AoE). Mandatory for Laser Cyclone: each juggle consumes a charge. | sourced | WIKI, R-CYC, RTHC |
| Harvester's Scythe | A | up | Healing on crit matters on 90 HP; weaker with Flurry's 0.7 proc. | sourced | WIKI, src/content.js |
| Rose Buckler | A | up | Its armor applies while sprinting, and she shoots while sprinting, so it's always on. | sourced | WIKI |
| Energy Drink | A | up | She sprints during combat (agile primary), so sprint speed is effectively permanent. | inferred (fires while sprinting) | (mechanic) |
| Little Disciple | A | up | Fires while sprinting; she is one of the few who sprint while attacking. | inferred (RTENG names this property for Engineer) | RTENG |
| Ukulele | A | core | Chains off every arrow and Glaive bounce; slightly weaker with Flurry's 0.7. | sourced | src/content.js, WIKI |
| Brilliant Behemoth | B | down (Flurry) | Flurry's 0.7 proc shrinks blast radius. | sourced | WIKI |
| Sticky Bomb | C | down (Flurry) | Per-proc damage reduced by Flurry's 0.7. | sourced | WIKI |
| Focus Crystal | D | down | She kites at range; she rarely stays within 13m. | inferred (range profile) | (mechanic) |
| Bustling Fungus | D | down | She should never stand still. | inferred; confirms content.js | src/content.js |
| Red Whip | D | down | She is almost always shooting, so the out-of-combat speed rarely applies. | inferred (constant fire) | (mechanic) |
| Ocular HUD (equipment) | S | up | 8s of 100% crit doubles Flurry arrows and powers Ballista. | inferred; confirms content.js | src/content.js |

Loadout note: if a player insists on Laser Cyclone (rated "avoid" by RTHC and R-CYC), its 1.0-proc 5-hits/s damage favours bleed, Needletick and Electric Boomerang, and Backup Magazine goes to S (R-CYC detailed tip post).

## Bandit
Backstabs always crit, so crit chance is redundant early and on-crit items are free. Burst is 5x0.5 proc. Attack speed shortens reloads. He needs to get behind enemies, so movement speed is worth more. Kill-based specials (Lights Out resets, Desperado stacks).

| Item | Grade on this survivor (S-D) | Direction vs general (up/down/core) | Why (<=20 words) | Basis (sourced/inferred) | Source ids |
|---|---|---|---|---|---|
| Harvester's Scythe | S | up | Backstab crits mean "practically immortal" for four stages from one Scythe. | sourced | WBAN, WIKI |
| Predatory Instincts | S | up | Guaranteed backstab crits act like capped crit from the first stack. | sourced | WBAN, WIKI |
| Soldier's Syringe | A | core | Fire rate is click-bound; attack speed cuts reload time. | sourced | WBAN, WIKI |
| Paul's Goat Hoof | A | up | Speed makes backstab positioning reliable; Woolie stresses it on Bandit specifically. | sourced | WBAN |
| Energy Drink | A | up | Same reason; also stacks with Smoke Bomb's stealth speed. | sourced | WBAN |
| Wax Quail | A | up | Named alongside the speed items for getting behind targets. | sourced | WBAN |
| Hardlight Afterburner | A | up | Near-constant invisibility from Smoke Bomb charges. | sourced | WIKI |
| Shatterspleen | A | up | Crit-triggered; backstabs feed it for free. | sourced | WIKI, src/content.js |
| Brilliant Behemoth | A | up | Explosion kills still count, so Desperado stacks about twice as fast. | sourced | ECHO, WIKI |
| Growth Nectar | A | up | He already holds three buffs (Desperado, stealth, stealth speed), so it's easy to activate. | sourced | RTSOTS |
| Purity | A | up (Desperado) | Spammable Desperado becomes main ad-clear; called game-breaking. | sourced | R-LOD |
| Backup Magazine | B | down vs content.js | Woolie: Hemorrhage "simply isn't worth it", secondary least relevant. Rises to A with Lights Out resets. | sourced (conflicting) | WBAN, R-LOD |
| Lens-Maker's Glasses | B | down | Backstab already crits; mostly helps frontal hits and Hemorrhage. | inferred (Backstab passive) | WBAN |
| Bandolier | B | up (Desperado) | Ammo packs replace the cooldown reset Desperado lacks. | sourced | WIKI |
| Ocular HUD (equipment) | B | down | Redundant when backstabbing; still lets frontal Dagger/Shiv crits apply Hemorrhage. | inferred (Backstab passive) | src/content.js |

## MUL-T
200 HP and armor; Power Mode adds +100 armor. Rebar Puncher is 1.0 proc and Auto-Nailgun 0.6. Retool gives two equipment slots, so equipment items count double. He moves slowly.

| Item | Grade on this survivor (S-D) | Direction vs general (up/down/core) | Why (<=20 words) | Basis (sourced/inferred) | Source ids |
|---|---|---|---|---|---|
| Soldier's Syringe | S | core | Rebar plus Retool swap cycling scales directly with attack speed. | sourced | WIKI, src/content.js |
| Crowbar | A | up (Rebar) | Rebar's 600% opening hits on fresh targets. | sourced | WIKI |
| Electric Boomerang | S | up | Named for MUL-T by both rankers; rapid fire plus stun. | sourced | SNH, ECHO |
| Fuel Cell | A | up (Retool) | Two equipment slots means extra charges and cooldown on both. | inferred (Retool dual equipment) | src/content.js |
| War Horn | A | up (Retool) | Twice the equipment activations means more triggers. | inferred (Retool) | src/content.js |
| Luminous Shot | A | up (Power Mode) | Power Mode fires primaries constantly; Power-Saw plus Luminous Shot melts bosses. | sourced | RTSOTS, src/data.js (Reddit) |
| Brilliant Behemoth | A | up (Scrap Launcher) | "Very strong" with Scrap Launcher rockets. | sourced | WIKI |
| Purity | B | up (Scrap Launcher) | Takes Scrap Launcher down to a 0.5s cooldown. | sourced | WIKI |
| Backup Magazine | B | up (Power Mode) | With Power Mode it recharges canisters, extra mass stuns. | sourced | WIKI |
| Ukulele | A | core | Fine on Rebar; weaker on Nailgun's 0.6 proc. | sourced/inferred (proc 0.6) | WIKI, src/content.js |
| Harvester's Scythe | C | down (Nailgun) | Nailgun's 0.6 proc cuts healing per crit. | inferred (proc coefficient) | WIKI |
| Bustling Fungus | D | down (Nailgun) | Nailgun's final-burst recoil cancels Fungus; anti-synergy. | sourced | WIKI |
| Essence of Heresy | D | down | Replaces the special and breaks Retool (loses second equipment slot). | sourced | WIKI |
| Preon Accumulator (equipment) | A | up | Big burst carried alongside a utility equipment via Retool. | inferred; confirms content.js | src/content.js |
| Disposable Missile Launcher (equipment) | A | up | Easy second-slot burst; pairs with Fuel Cell. | inferred | src/content.js |

## Engineer
Turrets inherit most items, so many items count three times. Exceptions: Queen's Gland, Empathy Cores, Focused Convergence, Lepton Daisy, Halcyon Seed and Warbanner. TR12 turrets are stationary and 1.0 proc. Laser Cutter is 0.7 and heals turrets. Engineer has no mobility skill and no fall-damage cancel.

| Item | Grade on this survivor (S-D) | Direction vs general (up/down/core) | Why (<=20 words) | Basis (sourced/inferred) | Source ids |
|---|---|---|---|---|---|
| Bustling Fungus | S | up (TR12) | Stationary turrets proc it permanently with overlapping heals; drops to B with TR58 or Laser Cutter healing. | sourced | RTENG, WLOOT, WIKI, RTHC |
| N'kuhana's Opinion | S | up | "Iconic" Bungus combo: turret healing fires constant skulls. | sourced | WLOOT, RTENG, ECHO |
| Rejuvenation Rack | A | up | Doubles Bungus healing and therefore N'kuhana output. | sourced | RTENG, WIKI |
| Soldier's Syringe | S | core | Inherited by both turrets. | inferred (inheritance); confirms content.js | WIKI, src/content.js |
| Spare Drone Parts | A | up | Greatly buffs turrets (they count as drones). | sourced | WIKI |
| Lysate Cell | A | up | Third turret. | sourced | WIKI |
| Brainstalks | A | up | Skips his very long turret cooldown. | sourced | ECHO |
| Shuriken | A | up | Lets turret shots trigger bands. | sourced | WIKI |
| Hardlight Afterburner | A | up (Bubble Shield) | Near-permanent Bubble Shield (100% uptime). | sourced | WIKI, ECHO, RTENG |
| Pocket I.C.B.M. | B | up (Harpoons) | Also boosts Thermal Harpoons, which count as missiles. | sourced | ECHO |
| Hopoo Feather | A | up | Only verticality he gets; a late jump cancels fall damage (Eclipse 3 killer). | sourced | RTENG, R-E8 |
| Wax Quail | B | up | Lets an immobile survivor dodge Stone Titan lasers. | sourced | RTENG |
| Corpsebloom | D | down | Healing cap throttles N'kuhana and Bungus; "avoid at all costs". | sourced | RTENG |
| Weeping Fungus | C | down | Advised against alongside Bungus turrets. | sourced | WIKI |
| Transcendence | D | down | Advised against with the Bungus turret plan. | sourced | WIKI |
| Warbanner / Queen's Gland / Empathy Cores / Lepton Daisy | C | down | Not inherited by turrets, so worth relatively less on him. | sourced | WIKI |
| Paul's Goat Hoof | C | down | Stationary turrets gain nothing; content.js D is too harsh because Engineer himself still benefits. | inferred | src/content.js |

Equipment: Disposable Missile Launcher is A, inferred, confirming content.js: burst the turrets can't provide. Volcanic Egg is B and up, inferred: it covers his lack of a movement skill. Gesture of the Drowned does nothing extra, because turrets can't use equipment (WIKI).

## Artificer
Burst caster: Nano-Bomb/Spear and Ion Surge hit over 400%, so the bands trigger. Low acceleration and 110 HP, and she hovers. Damage sits on cooldowns. Flamethrower and Flame Bolt want burn items.

| Item | Grade on this survivor (S-D) | Direction vs general (up/down/core) | Why (<=20 words) | Basis (sourced/inferred) | Source ids |
|---|---|---|---|---|---|
| Kjaro's Band | S | up | Charged Nano-Bomb/Spear and Ion Surge clear 400% every cast. | sourced | WIKI, src/content.js |
| Runald's Band | S | up | Same trigger, plus slow. | sourced | WIKI |
| Alien Head | S | up | Damage is cooldown-gated (Nano-Bomb, Snapfreeze, Ion Surge). | inferred; confirms content.js | src/content.js |
| Backup Magazine | A | up | Extra Nano-Bombs; with Nano-Spear, repeated Mithrix freezes. | sourced | WIKI |
| Ignition Tank | A | up (Flame Bolt / Flamethrower) | Turns Flame Bolt burn from wisp-killer into everything-but-bosses. | sourced | W22, WIKI |
| Death Mark | B | up (Tectonic Blast) | Oil, burn and freeze debuffs stack quickly for Death Mark. | sourced | R-TECT |
| Energy Drink | B | up (Ion Surge) | Boosts Ion Surge travel. | sourced | WIKI |
| Gasoline | B | up | Answers flyers her slow bolts miss. | sourced | WIKI |
| Will-o'-the-wisp | A | up | Same anti-flyer AoE. | sourced | WIKI |
| Tri-Tip Dagger | B | up (Flamethrower) | Flamethrower's 22+ ticks at 1.0 proc stack bleed. | sourced | WIKI |
| Hopoo Feather | B | up | Extra jumps help her poor acceleration. | inferred (low acceleration) | R-E8, src/content.js |
| Bustling Fungus | D | down | Hovering and constant kiting; rarely still. | inferred (playstyle) | (mechanic) |
| Shaped Glass | D | down | Halving 110 HP on a low-acceleration survivor. | inferred; confirms content.js | src/content.js |
| Preon Accumulator (equipment) | A | up | Fits burst rotation and is another 400%+ band trigger. | inferred | src/content.js |
| Milky Chrysalis (equipment) | D | down | She already flies with ENV Suit and Ion Surge. | inferred (kit overlap) | (mechanic) |

## Mercenary
Melee with i-frames. Every skill is 1.0 proc. Expose drives his damage and resets cooldowns. Cooldown reduction beats attack speed for him: attack speed disrupts the M1 tech and lengthens Whirlwind travel. Close range all the time.

| Item | Grade on this survivor (S-D) | Direction vs general (up/down/core) | Why (<=20 words) | Basis (sourced/inferred) | Source ids |
|---|---|---|---|---|---|
| Focus Crystal | A | up | Melee survivor always within 13m; Woolie's example of a melee-specific item. | sourced | WLOOT, ENMERC |
| Harvester's Scythe | S | core | Fast 1.0-proc hits; key sustain in melee. | inferred; confirms content.js | src/content.js |
| Brainstalks | A | up | Lets him chain Slicing Winds; a ranker's favourite example. | sourced | ECHO, WIKI |
| Brilliant Behemoth | A | up | Can double-apply Expose. | sourced | WIKI, ECHO |
| Purity | A | up | Cooldown reduction lets him "fly across the stage" with dashes; loops with 57 Leaf Clover. | sourced | ENMERC, WIKI |
| Light Flux Pauldron | A | up | Halves cooldowns; the attack speed loss matters little to him. | sourced | WIKI |
| Hardlight Afterburner | A | up | More dashes means more i-frames. | inferred; confirms content.js | src/content.js |
| Wax Quail | A | up | Movement for a melee diver. | sourced | WIKI |
| Hopoo Feather | A | up | Air time for dodging and Whirlwind. | sourced | WIKI |
| Bandolier | B | up (Slicing Winds) | Ammo packs refresh Slicing Winds. | sourced | WIKI |
| Shatterspleen | A | up | Crit bleed and chain explosions in crowds he's standing in. | inferred; confirms content.js | src/content.js |
| Soldier's Syringe | B | down vs content.js | Attack speed rushes Laser Sword combo and Expose tech; ~4 stacks needed for Eviscerate value. S with Eviscerate. | sourced | R-E8, src/data.js, WIKI |
| Bustling Fungus | D | down | Never stands still. | inferred; confirms content.js | src/content.js |
| Helfire Tincture (equipment) | B | up | Area-around-you effect suits an always-close survivor. | sourced (one comment) | R-E8 |
| Gorag's Opus (equipment) | C | down vs content.js | Mostly attack speed, which Merc values least; fine only with Eviscerate. | inferred (same reason as Syringe) | src/content.js |

---

## Disagreements and open questions for src/content.js
1. **Bandit, Backup Magazine at S.** Woolie's Bandit guide (WBAN) calls the secondary "easily the least relevant part of his kit" and says Hemorrhage "simply isn't worth it". Reddit (R-LOD) has fans who stack Backup Magazines with Lights Out. Suggest A with Lights Out and B otherwise.
2. **Bandit, Lens-Maker's Glasses at A.** Backstabs already crit (WBAN), so its value is mostly frontal hits. Suggest B. content.js misses the stronger Bandit-specific picks: Predatory Instincts, Brilliant Behemoth, Hardlight Afterburner and movement speed.
3. **Mercenary, Soldier's Syringe at S.** src/data.js and the E8 thread (R-E8) both say attack speed hurts his M1/Expose tech. Suggest B, or S only with Eviscerate. Light Flux Pauldron and Purity are missing and should be ups. Gorag's Opus has the same problem as the Syringe.
4. **Engineer, Paul's Goat Hoof at D.** Too harsh, because Engineer himself moves and fall damage is his weak point; C is fairer. Bungus at S depends on the loadout: Laser Cutter heals turrets and TR58 turrets move (RTHC). The Bungus partners N'kuhana's Opinion and Rejuvenation Rack and the trap Corpsebloom are missing.
5. **Commando.** Shuriken, Commando's most-cited item (W22, R-E8), is missing. Band items depend on the loadout: Frag Grenade and Sabotage trigger them, Suppressive Fire doesn't (RTHC).
6. **MUL-T.** The Bustling Fungus and Nailgun anti-synergy and the Essence of Heresy/Retool trap are not listed. Fuel Cell and War Horn are reasonable (Retool) but unsourced.
7. Low-confidence or unsourced claims kept out of the tables:
   - Dio's Best Friend reviving turrets without being consumed (one search snippet and one Reddit comment).
   - Wicked Ring's exact current effect: its wiki page returned 404, so it isn't graded. It is a likely up for Bandit and Huntress if it still reduces cooldowns on crit.
   - Arrow Rain's proc coefficient: the wiki notes say 0.7 and src/data.js says 0.5 after Hallowed Concepts.
