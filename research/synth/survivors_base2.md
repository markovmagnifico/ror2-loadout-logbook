# Per-survivor item adjustments, batch 2: REX, Loader, Acrid, Captain, Railgunner, Void Fiend

Compiled 2026-12-06. Scope: only items whose value on the survivor differs from their general (baseline) value, plus each survivor's must-have core items. The general tier is built separately.
Grades: S = core / take on sight, A = strong, B = fine, C = weak, D = trap. Direction: **up** / **down** compared with the general value, or **core** (great on everyone, but this survivor's build depends on it).
Basis: "sourced" = a guide, thread or wiki note says it. "inferred" = my reasoning from kit mechanics (the mechanic is named in the row). Item names follow `research/synth/_item_names.txt`.

## Sources

| Id | Title | Channel / site | Date | URL / path |
|---|---|---|---|---|
| W-ALL | Guide to Playing ALL Survivors in Risk of Rain 2 (Void DLC) | Woolie | 2022-03-26 | https://www.youtube.com/watch?v=h28q6TCBla0 |
| W-RG | Railgunner Character Guide (Risk of Rain 2 Void DLC) **(new)** | Woolie | 2022-03-08 | https://www.youtube.com/watch?v=1Omuki6Si2M |
| W-VF | Void Fiend Character Guide (Risk of Rain 2 Void DLC) **(new)** | Woolie | 2022-03-12 | https://www.youtube.com/watch?v=jhpUWjec1B4 |
| W-CPT | Captain Character Guide (Risk of Rain 2) **(new)** | Woolie | 2020-08-14 | https://www.youtube.com/watch?v=ltwHLXyFtnA |
| W-ACR | Acrid Character Guide (Risk of Rain 2) **(new; 2019, pre-Blight; the transcript ends in stream chatter)** | Woolie | 2019-12-20 | https://www.youtube.com/watch?v=X2GIMmLxUPo |
| Q-LDR | How To Play Loader \| Risk of Rain 2 **(new)** | QuattroTheHuman | 2024-10-17 | https://www.youtube.com/watch?v=qhGFYnceeBg |
| Q-REX | How To Play Rex \| Risk of Rain 2 **(new)** | QuattroTheHuman | 2024-10-02 | https://www.youtube.com/watch?v=4TOJpJoefKA |
| W-TIER | Item & Equipment Tierlist - Seekers of the Storm DLC | Woolie | 2024-09-03 | https://www.youtube.com/watch?v=39QAsfHTBxQ |
| RT-TIER | The DEFINITIVE Item Tier List for the Seekers of the Storm DLC | rndThursday | 2024-10-10 | https://www.youtube.com/watch?v=lTrf5vVKAyU |
| SNH | (Finally) Ranking every item from the Seekers of the Storm DLC | SocksNeedsHelp | 2025-03-26 | https://www.youtube.com/watch?v=GM7iVpF6UzU |
| RT-HC | Best Loadouts for Hallowed Concepts | rndThursday | 2026-10-15 | https://www.youtube.com/watch?v=NqlnONCsIQw |
| WIKI | riskofrain2.wiki.gg survivor pages (summarised) | wiki.gg | fetched 2026-12-06 | research/wiki/base_part2.md, research/wiki/dlc1_and_base_part1.md |
| R-ACR | "An actual poison acrid tier list" | r/riskofrain | 2023-09-18 | research/reddit/_extracted_text.txt (l.98) |
| R-PB | "Poison or Blight for Acrid?" | r/riskofrain | 2021-08-17 | same file (l.1129) |
| R-ENF | "My Enforcer Tierlist" (Acrid Needletick/Tri-Tip sub-thread) | r/riskofrain | 2026-11-13 | same file (l.1018) |
| R-SEEK | "Seeker is both the strongest and coincidentally least popular survivor" (REX sub-thread) | r/riskofrain | 2026-10-27 | same file (l.1259) |
| R-PROL | "For those who've gotten this already what are your opinions?" (REX Proliferation) | r/riskofrain | 2026-10-15 | same file (l.423) |
| CJS | Site's current hand-written picks | src/content.js | n/a | src/content.js |

Caveats: W-CPT (2020) and W-ACR (2019) are old. Captain's numbers still match the wiki (8 pellets at 0.75 proc, Orbital Probe), but W-ACR predates Blight and Cloying Breath. QuattroTheHuman's videos are comedic "tips" videos with item rundowns, not rigorous tests. I found no rndThursday or Woolie item guide specific to Loader or REX. The yt-dlp run hit a 429 on the secondary "en" caption track. All six original-language tracks downloaded, so I stopped there.

---

## REX
REX spends HP on skills and heals by dealing damage. Inject is 0.5 proc ×3 and Drill 0.5 ×16, so he has lots of low-coefficient hits. Tangling Growth groups enemies and roots them. He is very slow, he wants amplified healing, and shields and "below X% HP" items fight his HP swings. On Eclipse, reduced healing (E5) and permanent damage (E8) make the HP-cost skills risky.

| Item | Grade on this survivor (S-D) | Direction vs general (up/down/core) | Why (<=20 words) | Basis (sourced/inferred) | Source ids |
|---|---|---|---|---|---|
| Rejuvenation Rack | S | up | Doubles Inject, Bramble and Tangling heals, which makes HP-cost skills nearly free. Also doubles N'kuhana's output. | sourced | Q-REX, CJS |
| N'kuhana's Opinion | S | up | His constant healing becomes homing skull damage. | sourced | Q-REX, WIKI |
| Aegis | A | up | Inject overheal becomes barrier, which buffers the next HP cost. | sourced | Q-REX, WIKI |
| Medkit | A | up | Triggers off his own skill self-damage, so every HP cost is partly refunded. | sourced | WIKI, Q-REX |
| Leeching Seed | A | up | Many hits per second (Drill ×16, Inject ×3). The heal scales with the 0.5 proc, so it is weaker than CJS's S. | inferred (proc-scaled heal × hit count) | CJS |
| Death Mark | A | up | Weaken (Inject) and root (Tangling) are two built-in debuffs, so he needs only two more for the mark. | sourced | Q-REX, R-SEEK |
| Lysate Cell | A | up | Extra Tangling Growth charges, his best grouping and heal tool. | sourced | Q-REX |
| Hopoo Feather | A | up | Fixes his poor mobility and gives a safety net for the self-knockback launches. | sourced | Q-REX |
| Luminous Shot | B | up | Short secondary cooldown builds stacks quickly. Bonus damage scales off base damage. | sourced | W-TIER, RT-TIER |
| Tougher Times | B | up | Can block self-damage from HP-cost skills. | sourced | WIKI, Q-REX |
| Genesis Loop / Old War Stealthkit | B | up | Self-damage reliably pushes him under the low-HP trigger. This is the "self-harm" playstyle only. | sourced | WIKI, Q-REX |
| Bolstering Lantern | B | up (Proliferation only) | Proliferation offshoot turrets count as allies for ally-buff items. Low confidence: one thread. | sourced (thin) | R-PROL |
| Transcendence | D | down | Self-damage drains shields, and his kit heals health, which Transcendence removes. Players call it "an instant win on anybody except REX". | sourced | WIKI, R-SEEK |
| Delicate Watch | D | down | HP-cost skills easily push him under 25%, which breaks the watches. | sourced | RT-TIER |
| Shaped Glass | D | down | Halved max HP makes %-HP skill costs and their chip much more dangerous. | sourced | CJS |
| Personal Shield Generator / Oddly-shaped Opal / Brittle Crown | C | down | Shield can't be healed by his loop, Opal is constantly broken, and Crown loses gold when hit. | sourced | R-SEEK, WIKI |
| Safer Spaces | C | down | Wasted blocking his own skill costs. Players say it "breaks too". | sourced | R-SEEK, WIKI |
| Corpsebloom | C | down | Turns his burst heals into heal-over-time, so he is slower to recover before the next HP spend. Lower confidence than CJS's D. | inferred (heal-over-time cap vs burst costs) | CJS |
| **Equipment:** Primordial Cube | A | up | Pulls enemies into Tangling Growth range, then Gasoline/AtG/Ukulele chain off the clump. | sourced | WIKI, Q-REX |
| **Equipment:** Super Massive Leech | B | up | Lifesteal offsets HP costs. Not mentioned in the new sources. | inferred | CJS |

Notes: Q-REX also lists Repulsion Armor Plate (flat reduction to self-damage), Planula and Razorwire as working off self-damage. I left them out of the table because I couldn't verify that Razorwire triggers without an attacker. Gasoline, Will-o'-the-wisp and Singularity Band get a bump from Tangling Growth's grouping (WIKI, Q-REX), but that is a small "up". Goat Hoof and Energy Drink matter more than usual because he is slow (Q-REX). Backup Magazine only helps the Drill/Tangling loadout and does nothing for Seed Barrage (WIKI).

## Loader
Loader deals big single hits (Charged Gauntlet 600-2700%, Thunderslam 1000%; all 1.0 proc except Pylon 0.5). She has huge momentum scaling, gains barrier on hit, takes no fall damage, and is very mobile. She wants on-hit-for-big-damage items, more movement speed, more charges, and close-range auras.

| Item | Grade on this survivor (S-D) | Direction vs general (up/down/core) | Why (<=20 words) | Basis (sourced/inferred) | Source ids |
|---|---|---|---|---|---|
| Kjaro's Band | S | up | Gauntlet and Thunderslam hits clear the 400% threshold every time. | sourced | Q-LDR, WIKI, CJS |
| Runald's Band | S | up | Same trigger as Kjaro's. The pair is a core burst combo. | sourced | Q-LDR, CJS |
| Crowbar | S | up | The opening punch on full-HP targets gets +75%. Very strong paired with the bands. | sourced | Q-LDR, CJS |
| Hardlight Afterburner | S | up | Two extra Charged Gauntlet charges, giving more burst and mobility. | sourced | Q-LDR, WIKI |
| Paul's Goat Hoof | A | up | Movement speed raises Charged Gauntlet's velocity damage. | sourced | Q-LDR |
| Energy Drink | A | up | Sprint speed feeds the momentum bonus. | sourced | Q-LDR, CJS |
| Backup Magazine | A | up | Extra grapple charge. Players say one mag makes skips trivial. | sourced | Q-LDR, CJS, R-SEEK |
| H3AD-5T v2 | A | up | Grapple height turns into 1000-10000% slams. Fall immunity itself is redundant for her. | sourced | Q-LDR, WIKI |
| Focus Crystal | A | up | Her whole kit lands within 13 m. | sourced | Q-LDR |
| Frost Relic / Unstable Tesla Coil | A | up | Close-range auras suit her melee range. Stacks with Focus Crystal. | sourced | Q-LDR |
| Lysate Cell / Brainstalks | A | up | More M551 Pylons, which work as grapple anchors and zappers. Pylon loadout only. | sourced | Q-LDR, WIKI |
| Aegis | B | up | Overheal becomes barrier, which stacks on her Scrap Barrier. | sourced | Q-LDR |
| Bustling Fungus | D | down | She's always grappling and almost never stands still. | inferred (standing-still requirement) | CJS |
| **Equipment:** Royal Capacitor | A | up | Another huge single hit, from range. Q-LDR calls it one of the most busted equipment. | sourced | Q-LDR, CJS |
| **Equipment:** Ocular HUD | A | up | Pop it before a charged punch for a guaranteed crit. | sourced | Q-LDR |
| **Equipment:** Primordial Cube | B | up | Lines enemies up for the piercing Charged Gauntlet. | sourced | Q-LDR |

Note: Armor-Piercing Rounds (A in CJS) is only general-value here, so it is not an adjustment. Thunder Gauntlet only applies the momentum bonus to the first target, so movement items favour Charged Gauntlet (Q-LDR).

## Acrid
Acrid's damage comes mostly from Poison (1%/s max-HP DoT, can't kill) or Blight (stacking, scales with his damage and attack speed). He plays hit-and-run around 2 s Neurotoxin and Epidemic spread (Epidemic bounces can proc). **The Poison vs Blight choice flips several items.**

| Item | Grade on this survivor (S-D) | Direction vs general (up/down/core) | Why (<=20 words) | Basis (sourced/inferred) | Source ids |
|---|---|---|---|---|---|
| Gasoline | A | up | Poison leaves enemies at 1 HP. Any finisher, especially an AoE one, clears the pack. | sourced | W-ACR, R-ACR |
| Tri-Tip Dagger | A | up | A second DoT that can kill the 1-HP poisoned enemies. Players dispute it vs Needletick. | sourced | W-ACR, R-ENF, CJS |
| Old Guillotine | A | up | Poison drags high-HP elites below the execute threshold. Guillotine executes off any damage. | sourced | W-ACR |
| Voidsent Flame / Will-o'-the-wisp | A | up | On-kill and first-hit chains finish poisoned packs. Voidsent procs from Epidemic. | sourced | R-ACR, W-ACR |
| Visions of Heresy | B | up | Swaps a melee M1 he barely uses for a ranged one. | sourced | W-ACR, W-ALL |
| Red Whip | B | up | He spends most of his time out of combat while poison ticks. | sourced | R-ACR |
| Purity | A | up (Blight) | Neurotoxin and Bite drop to 0.5 s. One Purity "turns Acrid into a blight monster". | sourced | WIKI, R-PB |
| Backup Magazine | A | up (Blight) / core-ish (Poison) | Neurotoxin spam stacks Blight. With Poison it just adds poison uptime. | sourced | R-PB, CJS |
| Alien Head / Lysate Cell | B | up (Blight) | Offset Blight's soft cap with more casts. | sourced | WIKI |
| Focus Crystal | B | contested | Wiki: boosts Poison/Blight within 13 m. Ranged-poison players stay outside 13 m. | sourced | WIKI, R-ACR, CJS |
| Soldier's Syringe | B (Blight) / C (Poison) | down for Poison | Poison players stop using M1 after early stages, and sprint-cancel beats attack speed. | sourced | R-ACR, W-ACR |
| Spinel Tonic / Shaped Glass | C (Poison) | down for Poison | Don't raise Poison's %-max-HP damage. Both do buff Blight. | sourced | WIKI, R-PB |
| Kjaro's Band / Runald's Band | B | contested | CJS rates D. A Reddit reply says bands are good off AtG/wisp procs and Royal Capacitor. | sourced | R-ACR, CJS |
| **Equipment:** Gorag's Opus | B | up (Blight) | An attack-speed burst for Blight stacking and Cloying Breath uptime. | inferred (Blight scales with attack speed) | CJS, R-PB |
| **Equipment:** Royal Capacitor | B | up | A reliable band trigger and a big hit for a survivor with none. | sourced (thin) | R-ACR |

Note: RT-HC (2026-10-15) says Cloying Breath (0.4 proc) "only exists to buff Blight". The low coefficient weakens on-hit items on that special, so treat proc items as Epidemic/Neurotoxin-driven. R-ACR also calls Benthic Bloom, Newly Hatched Zoea, Tentabauble, Lost Seer's Lenses and Needletick "bad for Acrid", but a reply disputes Needletick. Low confidence.

## Captain
Captain's Vulcan Shotgun fires 8 pellets at 0.75 proc each, so he gets lots of on-hit rolls per click. Orbital Probe is 3×1500% on an 11 s cooldown and is disabled in Hidden Realms. He has no mobility skill, Microbots shoot down projectiles and scale with drones, and his beacons give free interactables.

| Item | Grade on this survivor (S-D) | Direction vs general (up/down/core) | Why (<=20 words) | Basis (sourced/inferred) | Source ids |
|---|---|---|---|---|---|
| Tri-Tip Dagger | S | up | Eight 0.75-proc pellets per shot stack bleed fast. "A little bleed goes a long way". | sourced | WIKI, W-ALL, CJS |
| Ukulele | S | up | Each pellet rolls the chain separately. | sourced | W-CPT, CJS |
| Sticky Bomb / AtG Missile Mk. 1 | A | up | 8 rolls per click at 75% rate means near-constant procs. | sourced | W-CPT, CJS |
| Lens-Maker's Glasses | A | up | Per-pellet crit. Feeds Shatterspleen and Harvester's Scythe. | sourced | WIKI, CJS |
| Hardlight Afterburner | S | up | +2 Orbital Probe charges, so 9×1500% in under 30 s. | sourced | W-CPT |
| Kjaro's Band / Runald's Band | A | up | Every 1500% Probe shot triggers them. | sourced | W-CPT |
| Shatterspleen | A | up | Pellet crits apply bleed, and many deaths chain explosions. | sourced | WIKI |
| Shattering Justice | B | up | Pellet hit count shreds armor fast. | sourced | WIKI |
| Electric Boomerang | B | up | Called "proc heaven" on Commando, MUL-T and Captain. | sourced | SNH |
| Soldier's Syringe | B | up | Faster shotgun cycles. Microbots fire faster with attack speed. | sourced | W-ALL, W-CPT |
| Bandolier | B | up (Nuke only) | Ammo packs can reset DIABLO. | sourced | WIKI |
| Hopoo Feather / Wax Quail / Paul's Goat Hoof | A | up | He has no mobility skill, and Woolie lists these by name. | sourced | W-CPT |
| **Equipment:** Preon Accumulator | A | up (Resupply Beacon) | The Resupply Beacon refreshes equipment 3 times: "four Preon shots in under 10 seconds". | sourced | W-CPT |
| **Equipment:** Disposable Missile Launcher | B | up | Burst on top of pellet damage. Also pairs with Resupply. | sourced (CJS only) / inferred | CJS |
| **Equipment:** Primordial Cube | B | up | Groups targets so Orbital Probe and DIABLO land. | sourced | WIKI |

Notes: The Hacking Beacon also triggers Bundle of Fireworks (and per WIKI works with Sale Star and Chance Doll). That is a small "up" for those items if you run Hacking (W-CPT recommends 2× Hacking). Lysate Cell only adds a charge to the first beacon, so it's a "down" (WIKI). Orbital skills are dead in Hidden Realms, so cooldown items for the utility lose value there.

## Railgunner
Railgunner's damage comes from a few huge 1.0-proc scoped shots, plus Supercharge at **3.0 proc** (Cryocharge 1.5). Weak points always crit, and all crit *chance* converts to crit *damage*. She fights from long range, is weak to close swarms, and Supercharge locks her other skills for 5 s.

| Item | Grade on this survivor (S-D) | Direction vs general (up/down/core) | Why (<=20 words) | Basis (sourced/inferred) | Source ids |
|---|---|---|---|---|---|
| Crowbar | S | up | Most enemies are either above 90% HP or dead. One or two crowbars one-shot non-bosses until stages 4-5. | sourced | W-RG, WIKI, CJS |
| Kjaro's Band / Runald's Band | S | up | Every scoped shot clears 400%. Woolie says get them early. | sourced | W-RG, WIKI, CJS |
| Delicate Watch | A | up | Flat damage on few huge hits. She can stay out of harm's way, which protects the watches. | sourced | W-ALL |
| Predatory Instincts | A | up | Weak points always crit, so the attack speed is always up. It eases Active Reload timing. | sourced | W-RG, WIKI |
| Harvester's Scythe | A | up | Guaranteed weak-point crits mean reliable healing. Best with HH44. | sourced | W-RG |
| AtG Missile Mk. 1 / Sticky Bomb | A | up (Supercharge) | The 3.0 proc nearly guarantees AtG. Seven Sticky Bombs guarantee a proc. | sourced | WIKI |
| Brilliant Behemoth | A | up (Supercharge) | Radius ×3 off the 3.0-proc shot. | sourced | WIKI |
| Luminous Shot | B | up | Uses the secondary she already spams. Bonus is base-damage only. | sourced | RT-TIER |
| Lens-Maker's Glasses | B | down vs CJS S | Converts only 1:1 into crit damage (+10% per stack on weak points), and adds no new crit triggers. | inferred (passive conversion, 1:1) | W-RG, CJS |
| Backup Magazine | D | down | Extra M99 shots skip the Active Reload bonus. Useless for HH44. Woolie: don't take it. | sourced | W-RG, WIKI |
| Shuriken | C | down | Fires on click, so it can steal band procs from the scoped shot. | sourced | W-RG |
| Lost Seer's Lenses | C | down | Replaces Lens-Maker's, removing crit-chance-to-crit-damage conversion. | sourced | W-RG |
| Focus Crystal | D | down | Only works within 13 m, and she fights from range. | inferred (range) | CJS |
| Bustling Fungus / Weeping Fungus | D | down | Firing interrupts them. About 10 Goat Hoofs fix Bustling. | sourced | WIKI |
| Razorwire / Unstable Tesla Coil / Frost Relic | B | up | Cover her close-range swarm weakness without aiming. | sourced | WIKI |
| **Equipment:** Ocular HUD | S | up | +100% crit becomes +100% weak-point crit damage, doubling her burst window. | sourced | WIKI, CJS |
| **Equipment:** Primordial Cube | A | up | Lines up a pack for a piercing Supercharge or Cryocharge. | sourced | WIKI |

Note: W-RG prefers Cryocharge for mobility (no 5 s lockout). The 3.0-proc "ups" above apply to Supercharge only. Under Cryocharge (1.5) they are smaller but still positive.

## Void Fiend
Void Fiend has a fixed kit. Drown is 1.0 proc, Corrupted Drown 0.625 at a high tick rate, and Flood 600-1100% at 1.0. Corruption rises when he takes damage or crits, falls with healing, and each void item adds +2% to the floor. Woolie's advice is to stay uncorrupted by tapping Suppress and transform only for big fights.

| Item | Grade on this survivor (S-D) | Direction vs general (up/down/core) | Why (<=20 words) | Basis (sourced/inferred) | Source ids |
|---|---|---|---|---|---|
| Backup Magazine | S | up | More Flood charges for burst and mobility. | sourced | WIKI, CJS |
| Kjaro's Band / Runald's Band | A | up | Flood (600-1100%) triggers the bands. | sourced | WIKI, CJS |
| Singularity Band | A | up | Also triggers off Flood, and it groups targets for Corrupted Drown. | sourced | WIKI |
| Rejuvenation Rack | A | up | Doubles Suppress's heal, so it also clears more corruption per cast. | sourced | WIKI |
| Lens-Maker's Glasses | A | up (mixed) | Crits fill the meter. More corrupted uptime, but it fights Woolie's stay-controlled style. Not S. | sourced | WIKI, W-VF, CJS |
| Predatory Instincts / Ocular HUD crit sources | B | up (mixed) | Same crit-to-corruption effect. Speeds Corrupted Drown's damage. | sourced | WIKI |
| Lysate Cell | B | up | Adds Corrupted Suppress charges. | sourced | WIKI |
| Safer Spaces | B | up | Extends corrupted form. As a void item it also raises the floor by +2%. | sourced | WIKI |
| Tougher Times | A | up | Blocked hits add no corruption and no HP loss. He has limited healing. | inferred (damage-taken corruption) | CJS |
| Void items in bulk (any) | n/a | down past ~30 | Each void item adds +2% to the corruption floor. Woolie advises stopping near 60% (30 void items). | sourced | W-VF |
| Weeping Fungus | C | down | Heavy healing drains corruption fast. Not an auto-avoid, but cap it at 1-2 early. | sourced | W-VF, WIKI |
| Corpsebloom | D | down | Makes corruption "very hard" to build. | sourced | WIKI |
| Cautious Slug / regen items | C | neutral-down | Regen doesn't move the meter, so these are only plain sustain for him. | sourced | W-VF |
| **Equipment:** Primordial Cube | A | up | Groups enemies for a charged Flood or Corrupted Drown. | sourced (CJS) / inferred | CJS |

Notes: W-VF's item section says that "there actually aren't any" must-have items for him and that you shouldn't worry about the corruption effects of items. So these adjustments are milder than for the other five survivors. The wiki says Essence of Heresy speeds Corrupted Drown stacking. I left it out because it would also replace Suppress (inferred conflict, unverified).

---

### Biggest disagreements with src/content.js
- **Railgunner, Lens-Maker's Glasses (CJS S):** Her passive converts crit chance 1:1 into weak-point crit damage, so a stack is about +10% damage on weak points with no extra crit triggers. B, not S. Backup Magazine is a trap per Woolie; CJS doesn't list it, but the page should warn against it. CJS misses Predatory Instincts, Harvester's Scythe and Delicate Watch, plus the Supercharge 3.0-proc ups.
- **Acrid, Soldier's Syringe (CJS S):** Only true for Blight or melee play. Poison players and an r/riskofrain tier list rate it near-useless after stage 1, and Woolie says to stop meleeing. Kjaro's Band (CJS D) is disputed. CJS misses the 1-HP finishers (Gasoline, Old Guillotine, Voidsent Flame) and Blight's Purity.
- **Captain:** CJS misses Hardlight Afterburner (+2 Orbital Probe charges), bands on Orbital Probe, and Preon Accumulator with the Resupply Beacon, all from Woolie.
- **REX:** CJS misses Transcendence (the classic trap), Delicate Watch, N'kuhana's Opinion and Medkit. Leeching Seed S is probably too high given the 0.5 proc. Corpsebloom D is plausible but unsourced.
- **Void Fiend:** Lens-Maker's S is overstated (crit fills the meter, which is mixed). Weeping Fungus and Corpsebloom are the real downs.
- **Loader:** CJS broadly agrees. Add Hardlight Afterburner, H3AD-5T v2 and the movement-speed items.
