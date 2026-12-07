export const DATA = [
{ name:"Commando", dlc:"Base game", conf:"established",
  summary:"Simple, reliable gunslinger. His alternates are widely considered upgrades over his defaults.",
  build:"Double Tap · Phase Blast · Tactical Slide or Dive · Frag Grenade or Sabotage",
  slots:[
  { slot:"Primary", opts:[
    { n:"Double Tap", v:"only", s:"100% per shot, ~6 shots/s, proc 1.0", t:"His only primary. High fire rate with full proc coefficient makes it great for on-hit items. Its attack-speed cap bug was fixed in Oct 2026." } ]},
  { slot:"Secondary", opts:[
    { n:"Phase Blast", v:"best", s:"8×200% close-range blasts, 3s CD, proc 0.5×8", t:"Broad consensus pick. Far more damage up close than Phase Round, and the 8 pellets spread item procs." },
    { n:"Phase Round", v:"sit", s:"300% piercing, +40% per enemy pierced, 3s CD", t:"Better only at long range or against lines of enemies. Its 300% single-target hit is lower than a landed Phase Blast." } ]},
  { slot:"Utility", opts:[
    { n:"Tactical Slide", v:"good", s:"Slide, can fire while sliding, 4s CD", t:"Commonly recommended because you keep shooting while you reposition. Pure preference against Dive." },
    { n:"Tactical Dive", v:"good", s:"Roll, usable while sprinting, 4s CD", t:"Slightly snappier dodge. Both prevent fall damage. Either is fine." } ]},
  { slot:"Special", note:"Three real options; no single winner.", opts:[
    { n:"Frag Grenade", v:"good", s:"700% in 11m, 2 charges, 5s CD", t:"The E8 crowd's pick for band builds. Downsides: falloff outside 5.5m, unpredictable bounces on slopes, and late-game enemies move too much for it." },
    { n:"Sabotage", v:"good", f:["new","contested"], s:"3 sticky explosives, ~1200% total, 1.0 proc each, 7s CD", t:"Reddit's most detailed take calls it \"a better frag grenade\": no falloff, a bigger radius, and any damage (ATG, Uke, Gasoline) sets it off. One guide disagrees unless all three stick." },
    { n:"Suppressive Fire", v:"sit", f:["contested"], s:"Stun + 6+ shots of 100%, scales with attack speed, 9s CD", t:"Guides like its stun since SotS, but Reddit calls it \"truly underpowered\" next to Frag/Sabotage. Cancel its end lag with your secondary." } ]}
  ]},

{ name:"Huntress", dlc:"Base game", conf:"established",
  summary:"Fastest, most mobile survivor and the lowest raw damage. Shoots while sprinting.",
  build:"Strafe (Flurry if you find crit) · Laser Glaive · Phase Blink · Ballista",
  slots:[
  { slot:"Primary", opts:[
    { n:"Strafe", v:"good", s:"150% seeking arrow, ~2/s, proc 1.0", t:"Steadier at low crit and better for on-hit procs and air crowds early. Consistency-focused E8 players prefer it." },
    { n:"Flurry", v:"sit", s:"3×100% (6 on crit), proc 0.7", t:"About 22% lower DPS than Strafe at base crit, even at ~16% crit, and ~54% ahead at 100% crit. Reddit calls it \"win-more\": great once you have crit, rough until then." } ]},
  { slot:"Secondary", opts:[
    { n:"Laser Glaive", v:"best", s:"250% bouncing ×6 (+10%/bounce), 7s CD", t:"The established pick and her main AoE. Great with Backup Magazine." },
    { n:"Laser Cyclone", v:"avoid", f:["new"], s:"600%/s spinning glaive, 3 charges, 3s CD", t:"Reddit is near-unanimous: \"probably the worst ability in the game\". Juggles spend charges, it gives up her only AoE, and it needs constant attention. A few skilled players make it work with Backup Mags." } ]},
  { slot:"Utility", opts:[
    { n:"Phase Blink", v:"best", s:"Short blink, 3 charges, 2s each, usable while sprinting", t:"The clear pick. Multiple charges keep Strafe/Flurry uptime high, and players compare the movement to Neo." },
    { n:"Blink", v:"weak", s:"Long teleport toward camera, 7s CD", t:"Better vertical/long-distance escape, but Reddit says a long-cooldown dash doesn't suit a character built around constant movement." } ]},
  { slot:"Special", opts:[
    { n:"Ballista", v:"best", s:"Up to 3×900%, 12s CD", t:"Her best boss and single-target damage. The wiki and players both strongly favor it." },
    { n:"Arrow Rain", v:"weak", s:"~2090% total over 6s in an area, slows", t:"Its proc coefficient was buffed to 0.5 in Oct 2026, but players still call the damage \"pathetic\" next to Ballista. Niche use: Simulacrum crowds." } ]}
  ]},

{ name:"Bandit", dlc:"Base game", conf:"established",
  summary:"Hit-and-run crit/bleed assassin. Backstabs always crit, and kill resets are his core loop.",
  build:"Burst · Serrated Dagger or Shiv · Smoke Bomb · Lights Out or Desperado",
  slots:[
  { slot:"Passive", opts:[
    { n:"Backstab", v:"only", s:"Attacks from behind always crit", t:"Smoke Bomb is your main tool for getting behind enemies." } ]},
  { slot:"Primary", opts:[
    { n:"Burst", v:"best", s:"5×100% shotgun, 4 shells, proc 0.5×5", t:"Consensus pick. More total damage and five pellets to spread bleed and on-hit items." },
    { n:"Blast", v:"weak", s:"330% rifle shot, 4 rounds, no falloff", t:"Only better at very long range. Players regularly point out it does noticeably less damage and procs fewer items than Burst." } ]},
  { slot:"Secondary", opts:[
    { n:"Serrated Dagger", v:"good", s:"360% lunge, crits apply Hemorrhage, 4s CD", t:"More damage, and the lunge doubles as movement. Pairs naturally with backstab crits." },
    { n:"Serrated Shiv", v:"good", s:"240% thrown, crits apply Hemorrhage, 4s CD", t:"Safer ranged Hemorrhage. Several current guides prefer it. Preference." } ]},
  { slot:"Utility", opts:[
    { n:"Smoke Bomb", v:"only", s:"Stun + 200%, invisibility, 6s CD", t:"His only utility. Hardlight Afterburner makes it near-permanent." } ]},
  { slot:"Special", note:"The classic Bandit debate.", opts:[
    { n:"Desperado", v:"good", f:["contested"], s:"600% × (1 + 10% per kill), stacks reset each stage", t:"Reddit leans Desperado for raw power: stacks multiply its damage and can one-shot bosses. An E8 tier list pairs it with Burst. It's a chore to stack after looping." },
    { n:"Lights Out", v:"good", f:["contested"], s:"600% (up to 3× on low HP), kill resets all cooldowns", t:"The fun, fluid pick: chained resets and near-permanent invisibility. Players call it \"more fun, less damage.\" Harder in multiplayer, where teammates steal your kills." } ]}
  ]},

{ name:"MUL-T", dlc:"Base game", conf:"established",
  summary:"Tanky robot (200 HP) with two primaries you swap between, plus two equipment slots via Retool.",
  build:"Double Rebar + Retool (strongest) or Double Nailgun + Power Mode (E8 favorite) · Blast Canister · Transport Mode",
  slots:[
  { slot:"Primary (×2 slots)", note:"MUL-T equips two primaries and swaps between them.", opts:[
    { n:"Rebar Puncher", v:"best", s:"600% piercing, proc 1.0", t:"Most recommended. Huge hits that pair with Crowbar, and with attack speed + Retool swaps it fires very fast." },
    { n:"Auto-Nailgun", v:"good", s:"70% × 12/s (840% DPS), proc 0.6", t:"Strong sustained DPS. Its low proc coefficient needs more on-hit items, and nails vanish past 40m." },
    { n:"Power-Saw", v:"sit", s:"1000% DPS melee, proc 1.0", t:"Highest DPS, but you must be in melee. Guides call it riskier and situational, though it's great in Power Mode." },
    { n:"Scrap Launcher", v:"sit", s:"360% rockets in 7m, 4 charges", t:"Decent AoE that's excellent with Brilliant Behemoth. Otherwise outclassed by Rebar." } ]},
  { slot:"Secondary", opts:[
    { n:"Blast Canister", v:"only", s:"220% + stun bomblets, 6s CD", t:"Mass stun." } ]},
  { slot:"Utility", opts:[
    { n:"Transport Mode", v:"only", s:"Ram 250%, +200 armor, 6s CD", t:"The armor also reduces fall damage." } ]},
  { slot:"Special", opts:[
    { n:"Retool", v:"good", s:"Swap primaries; carry two equipment", t:"Double Rebar + Retool is called his strongest (if \"lame\") setup, and two equipment slots is a huge perk." },
    { n:"Power Mode", v:"good", s:"Both primaries at once, +100 armor, −60% move speed", t:"More popular on Reddit than guides suggest. Double Nailgun Power Mode is an E8 favorite, the armor blunts E8 curse damage, and Power-Saw + Luminous Shot spam is a known boss-melting combo." } ]}
  ]},

{ name:"Engineer", dlc:"Base game", conf:"established",
  summary:"Turret builder. Turrets inherit your items, so every item counts twice.",
  build:"Laser Cutter or Bouncing Grenades · Spider Mines · Thermal Harpoons · TR12 Gauss Turrets",
  slots:[
  { slot:"Primary", note:"Players split hard on this one.", opts:[
    { n:"Laser Cutter", v:"good", f:["new","contested"], s:"270–630%/s laser, heals turrets/drones, proc 0.7", t:"Players are genuinely split. Fans say it outclasses grenades: steady damage, and it heals your turrets, drones and robot teammates (MUL-T, REX, CHEF). Critics find it clunky, because it slows you while firing and the ramp-up feels laggy." },
    { n:"Bouncing Grenades", v:"good", f:["contested"], s:"Charge up to 8×100%, proc 1.0", t:"Defenders point out you can charge it while sprinting, which keeps you mobile. The laser roots you and needs ramp-up time." } ]},
  { slot:"Secondary", opts:[
    { n:"Spider Mines", v:"best", s:"600% seeking mine, 4 charges, 8s CD", t:"Widely preferred. They seek enemies instantly, reach flyers, and can be placed on allies. Guides say they \"vastly outperform\" Pressure Mines." },
    { n:"Pressure Mines", v:"weak", s:"300% / 900% armed, 4 max, 8s CD", t:"Needs careful placement and arming time. Rarely chosen over Spider Mines." } ]},
  { slot:"Utility", opts:[
    { n:"Thermal Harpoons", v:"best", s:"Lock on up to 4 × 500%, 2.5s CD", t:"Reddit's clear favorite: fast-recharging homing damage and Engi's only reliable answer to flyers. With Purity it's nearly spammable." },
    { n:"Bubble Shield", v:"weak", s:"15s impenetrable dome, 25s CD", t:"Players point out enemies can walk right in, and it blocks your own shots. Since Oct 2026 it does block outside explosions (e.g. Voidling), and it pairs with Laser Cutter for a defensive style." } ]},
  { slot:"Special", opts:[
    { n:"TR12 Gauss Auto-Turret", v:"best", s:"Stationary, ~200% DPS, proc 1.0, 2 max", t:"The consensus pick: ~10% more DPS per the wiki, higher proc coefficient and longer range. Stationary turrets also get the most from Bungus." },
    { n:"TR58 Carbonizer Turret", v:"weak", s:"Mobile, ~200% DPS, slows, proc 0.6", t:"Reddit calls the mobile turrets \"objectively worse.\" They're slow to follow you and have a lower proc. Some still prefer the playstyle." } ]}
  ]},

{ name:"Artificer", dlc:"Base game", conf:"established",
  summary:"Glass-cannon mage. Most of her damage is in her secondary and special, and she has no horizontal movement skill.",
  build:"Flame Bolt or Plasma Bolt · Charged Nano-Bomb · Snapfreeze · Ion Surge",
  slots:[
  { slot:"Passive", opts:[ { n:"ENV Suit", v:"only", s:"Hold jump to hover", t:"Can be toggled in settings." } ]},
  { slot:"Primary", opts:[
    { n:"Flame Bolt", v:"good", s:"280% + ignite, 4 charges", t:"Better single-target damage, and burns synergize with Death Mark/Ignition Tank." },
    { n:"Plasma Bolt", v:"good", s:"280% in a 6m explosion", t:"More forgiving aim and better AoE. Pure preference." } ]},
  { slot:"Secondary", opts:[
    { n:"Charged Nano-Bomb", v:"good", s:"400–2000% stun, 14m radius, 5s CD", t:"Generally the stronger, more forgiving damage option with big AoE." },
    { n:"Cast Nano-Spear", v:"sit", s:"400–1200% piercing freeze; executes frozen <30%", t:"Better against Mithrix, and freezing gives you executes. Several recent guides prefer it for those reasons. Can't freeze most bosses." } ]},
  { slot:"Utility", opts:[
    { n:"Snapfreeze", v:"good", s:"Freezing pillars, 12×100%, 12s CD", t:"The standard pick. Strong crowd control and still good damage on bosses that can't be frozen." },
    { n:"Tectonic Blast", v:"sit", f:["new","contested"], s:"8×100% oil shards (short range), 2 charges, 7s CD", t:"Split opinions. Some call it \"almost always superior to ice wall\" for close-range burst and movement. Others say the range is too short, the pushback is awkward, and oil stops mattering after stage 3. The devs said it's meant to push closer-range play." } ]},
  { slot:"Special", note:"The classic damage-vs-mobility trade.", opts:[
    { n:"Ion Surge", v:"best", s:"Launch up + 800% stun blast, 8s CD", t:"Reddit strongly prefers it. Her sluggish acceleration makes ground play dangerous, and players say flying is \"far too powerful\" to give up." },
    { n:"Flamethrower", v:"weak", s:"~2000% over 3s, 20m, 5s CD", t:"The most raw damage on paper, but players call it \"one of Arti's worst abilities\": short range, you can't sprint, and it costs you Ion Surge's mobility." } ]}
  ]},

{ name:"Mercenary", dlc:"Base game", conf:"established",
  summary:"High-skill melee who chains i-frames. Exposing enemies is central to his damage.",
  build:"Laser Sword · Whirlwind · Blinding or Focused Assault · Eviscerate or Slicing Winds",
  slots:[
  { slot:"Passive", opts:[ { n:"Cybernetic Enhancements", v:"only", s:"Double jump", t:"" } ]},
  { slot:"Primary", opts:[ { n:"Laser Sword", v:"only", s:"3-hit combo, 130% each, 3rd hit Exposes", t:"Extra attack speed can actually hurt his movement windows." } ]},
  { slot:"Secondary", opts:[
    { n:"Whirlwind", v:"good", s:"2×200%, 2.5s CD", t:"Smoother and easier to combo with. The common default." },
    { n:"Rising Thunder", v:"good", s:"550% uppercut + launch, 2.5s CD", t:"More damage plus vertical movement for dodging. Preference." } ]},
  { slot:"Utility", opts:[
    { n:"Blinding Assault", v:"good", s:"Up to 3 dashes × 300%, stuns, 8s CD", t:"Three dashes give more mobility and safety." },
    { n:"Focused Assault", v:"good", s:"700% dash, Exposes after 1s, 8s CD", t:"Higher damage through Expose. Damage-focused guides prefer it." } ]},
  { slot:"Special", opts:[
    { n:"Slicing Winds", v:"good", f:["contested"], s:"8×100% wave hitting up to 3, last hit Exposes", t:"More damage (~1150% vs ~770%), multi-target, anti-air, and you can keep attacking while it flies. A 1200-hour E8 player \"cannot recommend\" Eviscerate over it." },
    { n:"Eviscerate", v:"good", f:["contested"], s:"Invulnerable flurry of 110% hits, 6s CD", t:"It has a loyal following: invulnerability dodges big attacks (Vagrant, Halcyonite), and it outscales Winds with heavy attack speed. It can lock onto your own drones, though." } ]}
  ]},

{ name:"REX", dlc:"Base game", conf:"established",
  summary:"Plant robot that spends HP on skills and heals by dealing damage. Loadout depends heavily on difficulty.",
  build:"Normal runs: Drill · Bramble Volley · Tangling Growth. Eclipse 8: avoid self-damaging skills.",
  slots:[
  { slot:"Passive", opts:[ { n:"Natural Toxins", v:"only", s:"Weaken: −40% speed/damage, −30 armor", t:"" } ]},
  { slot:"Primary", opts:[ { n:"DIRECTIVE: Inject", v:"only", s:"3×80% syringes, last one heals 60% of damage", t:"Its healing scales with damage items." } ]},
  { slot:"Secondary", opts:[
    { n:"Seed Barrage", v:"good", s:"450% mortar, 0.5s CD, costs HP", t:"Spammable AoE, limited by its HP cost rather than cooldown. Cancels Inject's end lag." },
    { n:"DIRECTIVE: Drill", v:"good", s:"16×90% (1440%) over 3.2s, 6s CD, no HP cost", t:"No self-damage, so it's safer on Eclipse. Great with Backup Magazine." } ]},
  { slot:"Utility", opts:[
    { n:"Bramble Volley", v:"good", f:["contested"], s:"550%, heals 10% max HP per target hit, costs 20% HP", t:"The established pick: its healing usually exceeds its cost, and it shoves away anything surrounding you." },
    { n:"Proliferation", v:"good", f:["new","contested"], s:"Flower turrets; teleport to one to heal 20% max HP; costs 20% HP", t:"Divisive. Fans call it REX's \"best in slot\" for mobility, decoys and a \"health bank.\" Critics note the turrets don't inherit items or scale, so its damage is negligible after stage 2." },
    { n:"DIRECTIVE: Disperse", v:"sit", s:"Push + Weaken, no damage, no HP cost", t:"Use when health is the priority or on Eclipse 8." } ]},
  { slot:"Special", opts:[
    { n:"Tangling Growth", v:"good", s:"Roots in 10m for 8s, heals per target, costs 25% HP", t:"Groups enemies for your AoE, and slamming flyers into terrain does big damage. Use sparingly on Eclipse." },
    { n:"DIRECTIVE: Harvest", v:"sit", s:"330% bolt; kills drop healing fruit, no HP cost", t:"The safer, sustain-focused option. Locks you out of skills for 1s." } ]}
  ]},

{ name:"Loader", dlc:"Base game", conf:"established",
  summary:"Near-unanimous top tier: tanky, extremely mobile, and devastating burst. Gets barrier on every hit.",
  build:"Grapple Fist · Charged or Thunder Gauntlet · M551 Pylon or Thunderslam",
  slots:[
  { slot:"Passive", opts:[ { n:"Scrap Barrier", v:"only", s:"Fall-damage immune; barrier on hit", t:"" } ]},
  { slot:"Primary", opts:[ { n:"Knuckleboom", v:"only", s:"320%, proc 1.0", t:"At high attack speed it knocks small enemies out of reach." } ]},
  { slot:"Secondary", opts:[
    { n:"Grapple Fist", v:"good", s:"Pull yourself, 80m, no damage", t:"The safer default: pure mobility that doesn't need a target." },
    { n:"Spiked Fist", v:"good", s:"320% + stun; pulls light enemies to you", t:"Adds damage and control. Some players prefer it once comfortable." } ]},
  { slot:"Utility", opts:[
    { n:"Charged Gauntlet", v:"good", s:"600–2700% piercing, +30% per m/s of speed", t:"Overtakes Thunder late game because it pierces at full damage. Scales with speed and attack-speed items." },
    { n:"Thunder Gauntlet", v:"good", s:"2100% + 900% lightning cone, fast charge", t:"Stronger early and easier to land. Combos with Thunderslam." } ]},
  { slot:"Special", opts:[
    { n:"M551 Pylon", v:"good", s:"14 zaps × 100% on up to 6 targets, 20s CD", t:"Great passive AoE and proc spreading. Stackable with cooldown reduction." },
    { n:"Thunderslam", v:"good", s:"2000% slam, 10m, stun, 8s CD", t:"Big burst on a short cooldown, and the aggressive-build favorite." } ]}
  ]},

{ name:"Acrid", dlc:"Base game", conf:"established",
  summary:"Poison/DoT melee beast with strong regen. The Poison-vs-Blight passive choice defines the build.",
  build:"Poison (or Blight + attack speed) · Neurotoxin · Caustic or Frenzied Leap · Epidemic",
  slots:[
  { slot:"Passive", note:"The main Acrid debate.", opts:[
    { n:"Poison", v:"good", f:["contested"], s:"1% max HP/s for 10s, can't kill", t:"Reddit and the wiki agree it's slightly better overall: it scales with enemy HP (great on bosses) and suits fire-and-forget play. But it's \"not the one-sided pick people think.\"" },
    { n:"Blight", v:"good", f:["contested"], s:"Stacking 60%/s per stack, can kill", t:"Scales with your damage and attack speed instead. It's better for focused aggression, Backup Mag/Purity spam, and clearing weak swarms. Cloying Breath makes it more viable." } ]},
  { slot:"Primary", opts:[ { n:"Vicious Wounds", v:"only", s:"200%, 3rd hit 400% + Regenerate", t:"" } ]},
  { slot:"Secondary", opts:[
    { n:"Neurotoxin", v:"good", s:"240% ranged, 2s CD, sprint-usable", t:"Reliable ranged poison that also reaches flyers. The common default." },
    { n:"Ravenous Bite", v:"good", s:"320%, up to 3× on low HP, Regenerate", t:"Better finisher with extra sustain, but melee range only." } ]},
  { slot:"Utility", opts:[
    { n:"Caustic Leap", v:"good", s:"320% + acid pool, 2 charges, 6s CD", t:"Shorter base cooldown and an acid pool for spreading poison." },
    { n:"Frenzied Leap", v:"good", s:"550%, −2s CD per enemy hit, 10s CD", t:"Hits harder, and in crowds the cooldown refunds keep it up constantly. Preference." } ]},
  { slot:"Special", opts:[
    { n:"Epidemic", v:"good", s:"Spreads to up to 20 targets, 10s CD", t:"The standard pick: strong early AoE, and it still spreads procs late." },
    { n:"Cloying Breath", v:"sit", f:["new"], s:"240%/s cloud for 6.5s, applies Poison/Blight, proc 0.4", t:"Built for Blight: with Blight selected it out-damages Epidemic on single targets. With Poison, Epidemic's range and spread win. The short range also pulls Acrid into melee." } ]}
  ]},

{ name:"Captain", dlc:"Base game", conf:"established",
  summary:"Support powerhouse with free projectile defense and two supply beacons per stage. Your beacon choices matter most.",
  build:"Vulcan Shotgun · Power Tazer · Orbital Probe · Beacons: Hacking + Shocking (Healing on hard difficulties)",
  slots:[
  { slot:"Passive", opts:[ { n:"Defensive Microbots", v:"only", s:"Shoots down nearby projectiles", t:"Lost if you scrap or print away the Microbots item." } ]},
  { slot:"Primary", opts:[ { n:"Vulcan Shotgun", v:"only", s:"8×120% pellets, charge to tighten", t:"Great with on-hit items like Tri-Tip." } ]},
  { slot:"Secondary", opts:[ { n:"Power Tazer", v:"only", s:"100% stun + shock, 6s CD", t:"Sets up probes and Diablo." } ]},
  { slot:"Utility", opts:[
    { n:"Orbital Probe", v:"best", s:"Up to 3 × 1000%, 11s CD", t:"Strong, fast-cooldown damage that tier lists consistently highlight. The default for most runs." },
    { n:"OGM-72 'DIABLO' Strike", v:"sit", s:"40,000% after a 20s delay, 40s CD", t:"Comical burst that deletes bosses, but the delay and longest cooldown in the game make it niche. Better with Bandolier." } ]},
  { slot:"Beacon 1 & 2", note:"Pick two. None work in Hidden Realms.", opts:[
    { n:"Beacon: Hacking", v:"best", s:"Hacks nearby purchasables to $0", t:"Repeatedly called the most valuable beacon: free chests every stage snowball your item count." },
    { n:"Beacon: Shocking", v:"good", s:"Shocks/immobilizes enemies every 3s", t:"Excellent crowd control for teleporter events, and it sets up probes." },
    { n:"Beacon: Healing", v:"sit", s:"10% max HP/s heal zone", t:"Eclipse players switch to one Healing + one Hacking from E5 on, when reduced healing kicks in, and drop it at the teleporter. Also good in co-op." },
    { n:"Beacon: Resupply", v:"sit", s:"Recharges equipment, 3 uses", t:"Only worth it for equipment-centric builds." } ]}
  ]},

{ name:"Railgunner", dlc:"Survivors of the Void", conf:"established",
  summary:"S-tier precision sniper and the best boss killer in the game. Crit chance converts to crit damage on weak points.",
  build:"M99 Sniper · Concussion Device or Polar Field · Supercharge or Cryocharge",
  slots:[
  { slot:"Passive", opts:[ { n:"Magnetic Accelerator", v:"only", s:"Crit chance → crit damage on weak points", t:"" } ]},
  { slot:"Primary", opts:[ { n:"XQR Smart Round System", v:"only", s:"100% homing rounds, ~4/s", t:"Becomes your scoped weapon while aiming down sights." } ]},
  { slot:"Secondary", opts:[
    { n:"M99 Sniper", v:"best", s:"1000% piercing; Active Reload adds +500%", t:"The standard pick: massive weak-point hits that scale with crowbar/band items." },
    { n:"HH44 Marksman", v:"weak", s:"400% semi-auto, no reload", t:"Faster and easier against small fast enemies, but lower ceiling, and Backup Magazine is useless with it. Rarely preferred." } ]},
  { slot:"Utility", opts:[
    { n:"Concussion Device", v:"good", s:"Knockback self/enemies, 2 charges, 6s CD", t:"Her only real mobility. Creates distance from melee threats." },
    { n:"Polar Field Device", v:"good", s:"Slow enemies and projectiles for 12s, 12s CD", t:"Strong defensive zone that also makes fast targets easier to hit. Preference." } ]},
  { slot:"Special", opts:[
    { n:"Supercharge", v:"good", f:["contested"], s:"4000% piercing (proc 3.0), then 5s weapon lockout", t:"Highest burst in the game and huge proc chances. The lockout is its cost." },
    { n:"Cryocharge", v:"good", f:["contested"], s:"2000% piercing freeze; executes frozen <30%", t:"No weapon lockout, plus freeze and execute. Guides call it the \"reliable Mithrix killer,\" and a top E8 player says it can effectively stun-lock him." } ]}
  ]},

{ name:"Void Fiend", dlc:"Survivors of the Void", conf:"established",
  summary:"The only survivor with no alternate skills. Instead, every skill swaps to a corrupted version when the Corruption meter fills.",
  build:"Fixed kit — manage Corruption with Suppress",
  slots:[
  { slot:"Passive", opts:[ { n:"Void Corruption", v:"only", s:"At 100%: +100 armor, corrupted skills", t:"Fills from damage, crits, and Void items. Drains from healing." } ]},
  { slot:"Primary", opts:[ { n:"Drown / Corrupted Drown", v:"only", s:"300% long-range beam / short-range piercing stream", t:"Uncorrupted is for range. Corrupted is for aggression." } ]},
  { slot:"Secondary", opts:[ { n:"Flood / Corrupted Flood", v:"only", s:"600–1100% / 1100% arcing bomb", t:"Often fire uncharged for speed. A full charge can launch you." } ]},
  { slot:"Utility", opts:[ { n:"Trespass / Corrupted Trespass", v:"only", s:"Invulnerable arc / forward dash, cleanses", t:"" } ]},
  { slot:"Special", opts:[ { n:"Suppress / Corrupted Suppress", v:"only", s:"Spend Corruption to heal / spend HP to gain Corruption", t:"Your key resource lever. It struggles without enough Void items." } ]}
  ]},

{ name:"Seeker", dlc:"Seekers of the Storm", conf:"moderate",
  summary:"Monk/healer who builds Tranquility stacks. At 7 stacks she gains a team revive (Saving Grace).",
  build:"Spirit Punch · Soul Spiral · Sojourn (Reprieve on Eclipse) · Meditate",
  slots:[
  { slot:"Passive", opts:[ { n:"Inner Strength", v:"only", s:"Abilities improve per Tranquility (max 7)", t:"" } ]},
  { slot:"Primary", opts:[ { n:"Spirit Punch", v:"only", s:"250% per fist, 3rd hit 350% explosion, slows", t:"" } ]},
  { slot:"Secondary", opts:[
    { n:"Soul Spiral", v:"best", s:"150% orbiting orbs, barrier per hit, 3 charges", t:"Guides and Reddit agree: \"insane burst damage and procs,\" plus the fastest barrier generation in the game. Players are surprised when anyone still runs Unseen Hand." },
    { n:"Unseen Hand", v:"weak", s:"750% stun, heals 2.6% of damage, 6s CD", t:"Ranged burst and healing, but it has 0.8s of end lag that doesn't scale with attack speed. Rarely chosen." } ]},
  { slot:"Utility", note:"Sojourn for most runs; Reprieve on Eclipse.", opts:[
    { n:"Sojourn", v:"best", s:"Invulnerable ride; explosion scales with time inside; drains HP", t:"The stronger utility for most runs: you're invulnerable while flying (even in void fog or at blood shrines), it stuns, and the explosion scales with time inside. The HP drain is the cost, and it hurts most on Eclipse before you have armor." },
    { n:"Reprieve", v:"good", s:"Barrier 20% max HP, then a 200%/s cyclone", t:"No self-damage and much faster; the cyclone pulls enemies in and heals allies. Less damage and harder to steer than Sojourn, but a fine pick on Eclipse where Sojourn's drain hurts." } ]},
  { slot:"Special", opts:[
    { n:"Meditate", v:"best", s:"Up to ~1700% blast in 70m at max stacks + heal/barrier, 14s CD", t:"Called \"literally the best skill in the entire game\": fastest Tranquility, a huge nuke, and the self-revive. Near-universal pick." },
    { n:"Palm Blast", v:"weak", s:"400–700%, heals allies, 12s CD", t:"\"Fine,\" but losing Meditate's self-revive is considered too high a price. Only consider it if the button-prompt minigame keeps costing you stacks." } ]}
  ]},

{ name:"False Son", dlc:"Seekers of the Storm", conf:"moderate",
  summary:"Very tanky bruiser (180 HP) that scales with max health (Growth → more Lunar Spikes).",
  build:"Club of the Forsaken · Lunar Stakes · Meridian's Will · Laser Burst",
  slots:[
  { slot:"Passive", opts:[ { n:"Lunar Tampering", v:"only", s:"Unused spikes: +atk speed/armor; used: +move/regen", t:"" } ]},
  { slot:"Primary", opts:[ { n:"Club of the Forsaken", v:"only", s:"450% swing; charged slam 1000%", t:"Charged and aerial slams are very strong." } ]},
  { slot:"Secondary", opts:[
    { n:"Lunar Stakes", v:"good", s:"300% piercing stake, counts as 2 spikes", t:"The most common pick: it pierces to spread Lunar Ruin, and a stake landing near a grounded enemy can apply 3 Ruin stacks. Pairs best with Laser Burst." },
    { n:"Lunar Spikes", v:"good", s:"200% per spike, 4s CD, applies Lunar Ruin", t:"Twice the Ruin per charge on one target, and some prefer it for Luminous Shot builds. A real alternative, not a trap." } ]},
  { slot:"Utility", opts:[
    { n:"Meridian's Will", v:"good", s:"Teleport + pull; triples Lunar Tampering for 4s+", t:"Most players say \"teleport >> dash\": with enough Growth the stat boost reaches near-100% uptime. Weaker early, when the buff is short." },
    { n:"Step of the Brothers", v:"good", s:"Dash + 200% explosion, 2 charges, 8s CD", t:"Two charges of free movement that don't need a target. A respectable minority prefer it." } ]},
  { slot:"Special", opts:[
    { n:"Laser Burst", v:"best", s:"1250% instant piercing laser; refills spikes; charges grow with Growth", t:"Near-unanimous: \"better in 99% of situations.\" Instant spike refills ramp Lunar Ruin, and with enough charges it doubles as mobility." },
    { n:"Laser of the Father", v:"weak", s:"240–1400% channel (charge it!), full spike refill, 15s CD", t:"A little more single-target DPS in a vacuum and better against flyers, but Reddit calls it \"straight ass\" next to Burst. The Oct 2026 attack-speed buff helps a bit." } ]}
  ]},

{ name:"CHEF", dlc:"Seekers of the Storm", conf:"moderate",
  summary:"Combo-driven cook. Hitting enemies with multiple different skills makes them drop healing meals.",
  build:"Dice · Ice Box · Oil Spill or Roll · Yes, CHEF!",
  slots:[
  { slot:"Passive", opts:[ { n:"CHEF's Kiss", v:"only", s:"Kills with 2+ CHEF debuffs drop healing food", t:"" } ]},
  { slot:"Primary", opts:[ { n:"Dice", v:"only", s:"200% returning cleavers, 3 charges", t:"Hold to suspend cleavers for continuous damage." } ]},
  { slot:"Secondary", opts:[
    { n:"Ice Box", v:"best", s:"3×150 Frost, 2 charges; boosted = 1500% freeze in 15m", t:"The pick: frozen enemies below 30% HP die instantly, which works on Mithrix and False Son, and the boosted version is CHEF's biggest hit at 1500%." },
    { n:"Sear", v:"sit", s:"~550% ignite beam (30m), 6s CD", t:"Much better since the rework and still solid, especially paired with Glaze, but Ice Box's execute wins in most runs." } ]},
  { slot:"Utility", opts:[
    { n:"Oil Spill", v:"good", s:"200% slam + oil, reactivate ×4, 10s CD", t:"Recommended alongside Ice Box/Yes CHEF. Safer than Roll on Eclipse, where Roll's super jump can cause lethal fall damage." },
    { n:"Roll", v:"good", s:"300–600% charged roll + super jump, 8s CD", t:"Great mobility, and you can use most skills mid-roll. Yes, CHEF! resets it." } ]},
  { slot:"Special", opts:[
    { n:"Yes, CHEF!", v:"best", s:"400% + empowers your next skill, 10s CD", t:"Considered mandatory with Ice Box, and its cooldown was buffed from 15s to 10s." },
    { n:"Glaze", v:"weak", s:"7×250% oil globs, 12s CD", t:"Recent guides call it \"rarely justifiable\" next to Yes, CHEF! Only competitive in Sear/oil combo builds." } ]}
  ]},

{ name:"Operator", dlc:"Alloyed Collective", conf:"moderate",
  summary:"Drone commander with low HP (90). Starts each stage with custom drones, and much of the damage comes from them. The common advice: buy every drone you see and stay airborne.",
  build:"H3-11 OCR · ADMIN-OVERRIDE · Ascent Protocol · Amp Core · Drones: Healing + Transport",
  slots:[
  { slot:"Primary", opts:[ { n:"H3-11 OCR Custom", v:"only", s:"150–600% ricochet pistol", t:"Ricochets pair well with Lost Seer's Lenses." } ]},
  { slot:"Secondary", opts:[
    { n:"ADMIN-OVERRIDE", v:"best", s:"Order a drone to use its special, 4s CD", t:"Guides and players prefer it. The more drones you buy, the more charges you get (Spare Drone Parts and The Back-up multiply this), and with only healing drones it has full uptime for speed and barrier." },
    { n:"CMD-SWARM", v:"sit", f:["contested"], s:"Drones ram marked enemies for 450%; crits Ignite", t:"Guides say it needs crit and call it worse, but a few players like that it \"eats less mindshare\" and recommend it for non-looping Monsoon." } ]},
  { slot:"Utility", opts:[
    { n:"Ascent Protocol", v:"best", s:"Drone lifts you, 7s CD; relaunch mid-air", t:"Essential. Players \"monkey bar\" from drone to drone and barely touch the ground, which is how you survive on 90 HP." },
    { n:"FIREWALL", v:"weak", s:"Shield that blocks damage, then releases 200–600%", t:"Blocks telegraphed attacks like Stone Titan lasers and, since Oct 2026, outside explosions such as Voidling's beam. Fun, but it gives up Ascent Protocol's mobility, which matters far more." } ]},
  { slot:"Special", note:"Most pick Amp Core; some Eclipse 8 players prefer Ejection Core.", opts:[
    { n:"Ejection Core", v:"good", f:["contested"], s:"300% launch, Nano Bug, 8s CD", t:"Knocks enemies up and Nano Bugs them for extra skill damage, and it doubles as a bounce that saves you from fall damage. Some Eclipse 8 players prefer it, but most rate it below Amp Core." },
    { n:"Amp Core", v:"best", s:"Absorbs damage, explodes for 300–2000%", t:"More average damage and better AoE: it's burst and crowd clear in one. Shoot it yourself to charge it instantly." } ]},
  { slot:"Drones (×2)", note:"Choose which custom drones spawn with you.", opts:[
    { n:"Healing Drone Mk 2 (DOC)", v:"good", s:"Grants barrier", t:"Recommended: covers his low HP." },
    { n:"Transport Drone Mk 2 (CHIRP)", v:"good", s:"Tanky; can carry chests", t:"Recommended alongside DOC for utility and tankiness." },
    { n:"Gunner Drone Mk 2 (CROSSHAIRS)", v:"sit", s:"Ricocheting bullets", t:"Extra damage, but less valued than the survivability drones." } ]}
  ]},

{ name:"Drifter", dlc:"Alloyed Collective", conf:"moderate",
  summary:"Scrapper who bags enemies/objects and turns Junk into temporary items. Good HP and huge control over a run, but weak against flyers and in early melee.",
  build:"Blunt Force · Cleanup · Repossess · Tinker (solo) or Salvage (co-op)",
  slots:[
  { slot:"Passive", opts:[ { n:"Trash to Treasure", v:"only", s:"Carried scrap grants stat buffs", t:"" } ]},
  { slot:"Primary", opts:[ { n:"Blunt Force", v:"only", s:"170%, 3rd hit 350% stun, 40% chance to make Junk", t:"It becomes Bludgeon while you hold something in your bag." } ]},
  { slot:"Secondary", opts:[
    { n:"Junk Cube", v:"good", s:"400% launchable cube ×3, 800% explosion", t:"Great fun, a platform to jump off, and strong boss damage when the launches land. Since it stopped generating Junk on hit, it's behind Cleanup." },
    { n:"Cleanup", v:"best", s:"4×100% volley + random bag item, 6s CD", t:"The stronger secondary now: a cheap cooldown bypass (2 Junk vs 4), ranged AoE, and a random bonus projectile every throw. Very good with Backup Mags." } ]},
  { slot:"Utility", opts:[
    { n:"Repossess", v:"best", s:"Bag monsters or interactables, 7s CD", t:"Mandatory, and players say it's \"too fun to give up.\" It's central to her kit: throw Halcyonites off cliffs, move objects into teleporter range." },
    { n:"Tornado Slam", v:"avoid", s:"220%/hit spin + 600% slam, 8s CD", t:"Called a \"bottom-tier beyblade\" even after its Dec 2025 buff, and players consistently say they hate it. Giving up Repossess guts the character." } ]},
  { slot:"Special", opts:[
    { n:"Tinker", v:"best", s:"8 Junk: shockwave, random debuff, reroll/break down nearby items", t:"Guides and players agree it's \"super broken,\" one of the most powerful macro skills. An E8 player credits it with putting Drifter near the top tier. Much less useful with several players." },
    { n:"Salvage", v:"sit", s:"8 Junk: spawn 4 temporary items", t:"A simpler power boost. Its items can be handed to teammates, so it's better in co-op." } ]}
  ]},

{ name:"Enforcer", dlc:"Hallowed Concepts (Oct 2026)", conf:"early",
  summary:"Shield-and-shotgun tank with the highest base armor (30). Play revolves around flowing in and out of Defensive Stance.",
  build:"Trenchbroom or Shrapnel · Steel Protection · Shield Tackle · Crash Point (Rally Point with turrets and teleporter items)",
  slots:[
  { slot:"Passive", opts:[ { n:"Big Man", v:"only", s:"Fall-speed landing blast up to 3000%", t:"Doesn't prevent fall damage." } ]},
  { slot:"Primary", note:"Players split roughly evenly.", opts:[
    { n:"Trenchbroom", v:"good", f:["contested"], s:"350% slug ×6; stance: 6×70% piercing", t:"Many find the shotgun more reliable, and its multi-pellet stance fire spreads bleed and on-hit procs. The rough consensus: better late game." },
    { n:"Shrapnel Grenade", v:"good", f:["contested"], s:"500% arcing grenade; stance: 3×300% cluster", t:"Hits flyers, and some call it \"way better,\" but it's harder to use. Better early damage. Pairs with Needletick/Crowbar rather than Tri-Tip." } ]},
  { slot:"Secondary", opts:[
    { n:"Steel Protection", v:"best", s:"Stance; exit bash 300% + parry reflects at 6×", t:"Preferred by guides and players alike, and the parry is called \"GOATed.\"" },
    { n:"Surge Protection", v:"weak", s:"Wider shield, barrier from blocks; explosion scales with barrier consumed", t:"The shield looks bigger but covers less, it can't parry, it slows you down, and the time limit can drop your guard mid-fight. Only worth it in a barrier build with Rally Point and Topaz Brooch." } ]},
  { slot:"Utility", note:"Shield Tackle is the standard; Ripcord rewards practice.", opts:[
    { n:"Shield Tackle", v:"best", s:"600%/s charge, stuns, blocks frontal hits, 2 charges", t:"Reliable repositioning that blocks from the front while you charge and stuns what it hits. The standard pick." },
    { n:"Ripcord", v:"good", f:["contested"], s:"Sticky grenade; detonate to pull + taunt, −10 armor, 300%", t:"Pulls and taunts enemies and shreds armor, and rocket jumps make it a strong movement tool once mastered. Its momentum lock and erratic bounces put many players off. Turn on the \"hold input\" setting." } ]},
  { slot:"Special", opts:[
    { n:"Rally Point", v:"good", f:["contested"], s:"400% slam + 30m holdout zone, barrier, teleports turrets, 24s CD", t:"Reddit rates it very highly: it triggers teleporter items (Lepton Daisy, War Banner, Corpse Lily, Mycelium Cap) on demand, and with Lysate Cell it can stack thousands of barrier." },
    { n:"Crash Point", v:"good", f:["contested"], s:"Leap + 700% dive, stun/pull, 7s CD", t:"Mobility and burst on a short cooldown, preferred by aggressive players and on runs without turret or teleporter items. Some call it the weakest alt." } ]}
  ]},

{ name:"Acolyte", dlc:"Hallowed Concepts (Oct 2026)", conf:"early",
  summary:"Ritual melee fighter that can't heal conventionally. Builds Convictions with Sacrifice to unleash a Litany transformation.",
  build:"Grace (safer) or Favor (more attack speed) · Blade Slice · Bola or Soul Jar · Javelin · Sacrifice · Dark Summons",
  slots:[
  { slot:"Passive", note:"Grace is safer; Favor has the higher ceiling.", opts:[
    { n:"N'kuhana's Favor", v:"good", f:["contested"], s:"Healing → attack speed stacks; +20 hidden armor", t:"The higher ceiling: all healing becomes attack speed, and Leeching Seed + Favor reaches 300%+, which also speeds up Sacrifice. The catch is that outside your Litany you can't recover HP, which is risky in boss arenas." },
    { n:"N'kuhana's Grace", v:"good", f:["contested"], s:"Healing + 40% damage taken → recoverable HP; atk speed per HP held", t:"Keeps recoverable health, so you heal back by dealing damage. Less attack speed than Favor, but more forgiving, and many recommend it as the default." } ]},
  { slot:"Primary", opts:[ { n:"Blade Slice", v:"only", s:"150% slash; quickstrike 3×200%", t:"Save a quickstrike charge or two as an evasive dash." } ]},
  { slot:"Secondary", opts:[
    { n:"Bola Throw", v:"good", f:["contested"], s:"Gathers up to 5 for 200%, extracts souls at 30%", t:"Players call its crowd control \"game-breaking.\" Hitting a soul and its body together doubles your damage, and it lets you fight from up to 100m away." },
    { n:"Soul Jar", v:"good", f:["contested"], s:"150% + Haunt 400% over 8s, 6s CD", t:"\"Insanely good\" with one Noxious Thorn plus some bleed. Haunt spreads across crowds, and it's great with Death Mark. Best for melee-range (Anima Echo) play." } ]},
  { slot:"Utility", opts:[
    { n:"Javelin", v:"good", s:"2×400% front-loaded, huge travel distance, dash back 300%", t:"Reddit favors it: it deals four seconds of Blade Sling damage instantly, the cooldown starts sooner, and the movement is \"leagues better.\" \"Javelin is life.\"" },
    { n:"Blade Sling", v:"sit", s:"200%/s lingering glaive (1.0 proc per hit), dash for 300%", t:"Slower but procs constantly, so it's strong for bleed and Bola-combo builds. One detailed guide makes it the core damage source. Its cooldown doesn't start while it's out." } ]},
  { slot:"Special", opts:[ { n:"Sacrifice", v:"only", s:"1000% delayed strike; builds Convictions (7 = Litany)", t:"" } ]},
  { slot:"Litany", opts:[
    { n:"Dark Summons", v:"best", s:"Transform into Anima Harvester (execute <25%, big AoE, can't drop below 1 HP)", t:"The clear pick: a full transformation with an execute, big AoE, and you heal back to full. Tip: press R again to exit early and keep your unused Convictions." },
    { n:"Anima Echo", v:"weak", s:"Echoes your melee attacks; no transform", t:"Doubles your melee hits and on-hit procs without transforming, but it gives up Dark Summons' execute and full heal. A distant second choice." } ]}
  ]}
];
