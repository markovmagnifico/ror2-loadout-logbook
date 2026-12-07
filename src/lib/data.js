// Joins the hand-written grades (survivors.js, content.js, items.json) with the game's own data (game.json).
// Everything the pages render comes through here.
import { DATA } from "../data/survivors.js";
import { CONTENT } from "../data/content.js";
import ITEMDATA from "../data/items.json";
import GAME from "../data/game.json";

export const GRADES = ["S", "A", "B", "C", "D"];
export const ORDER = { S: 0, A: 1, B: 2, C: 3, D: 4, O: 5 };
const G = { best: "S", good: "A", sit: "B", weak: "C", avoid: "D", only: "O" };
export const GLABEL = { S: "Take this", A: "Strong", B: "Situational", C: "Weak", D: "Skip", O: "Only option" };
export const GMEANING = {
  S: "clear consensus pick",
  A: "solid, roughly even with alternatives",
  B: "depends on build or difficulty",
  C: "usually outclassed",
  D: "broadly considered not worth it",
};
export const SKILLS_REVIEWED = "December 2026"; // per survivor: add reviewed:"Month YYYY" in survivors.js
export const GAME_BUILD = GAME.build;
export const REPO = "https://github.com/markovmagnifico/ror2-loadout-logbook";
export const SITE = "https://markovmagnifico.github.io/ror2-loadout-logbook/";

const BASE = import.meta.env.BASE_URL.replace(/\/?$/, "/");
/** Site-relative URL: url("items/") -> "/ror2-loadout-logbook/items/" */
export const url = (p = "") => BASE + p.replace(/^\//, "");
export const iconUrl = (p, dir) => (p ? url("icons/" + (dir ? p.replace(/^[^/]+/, dir) : p)) : null);

export const slug = s => s.toLowerCase().replace(/[^a-z0-9]+/g, "-").replace(/^-|-$/g, "");
const norm = s => String(s ?? "").replace(/\s*\(.*?\)\s*/g, "").toLowerCase().replace(/[^a-z0-9]/g, "");
/** Two-letter fallback shown when a sprite is missing */
export const initials = s => String(s ?? "").replace(/[^A-Za-z0-9 ]/g, "").split(" ").filter(Boolean).map(w => w[0]).join("").slice(0, 2).toUpperCase();

/* ---------- survivors ---------- */
const KEY = { "Commando": "commando", "Huntress": "huntress", "Bandit": "bandit2", "MUL-T": "toolbot", "Engineer": "engi", "Artificer": "mage", "Mercenary": "merc", "REX": "treebot", "Loader": "loader", "Acrid": "croco", "Captain": "captain", "Railgunner": "railgunner", "Void Fiend": "voidsurvivor", "Seeker": "seeker", "False Son": "falseson", "CHEF": "chef", "Operator": "dronetech", "Drifter": "drifter", "Enforcer": "enforcer", "Acolyte": "acolyte" };
const BODY = { commando: "COMMANDO", huntress: "HUNTRESS", bandit2: "BANDIT2", toolbot: "TOOLBOT", engi: "ENGI", mage: "MAGE", merc: "MERC", treebot: "TREEBOT", loader: "LOADER", croco: "CROCO", captain: "CAPTAIN", railgunner: "RAILGUNNER", voidsurvivor: "VOIDSURVIVOR", seeker: "SEEKER", falseson: "FALSESON", chef: "CHEF", dronetech: "DRONETECH", drifter: "DRIFTER", enforcer: "ENFORCER2", acolyte: "ACOLYTE" };
// skills whose display name differs from the game's token name
const ASSET = { "Drown / Corrupted Drown": "FireHandBeam", "Flood / Corrupted Flood": "ChargeMegaBlaster", "Trespass / Corrupted Trespass": "VoidBlinkUp", "Suppress / Corrupted Suppress": "CrushCorruption", "Void Corruption": "VoidSurvivorPassive" };
export const DLC_GROUPS = ["Base game", "Survivors of the Void", "Seekers of the Storm", "Alloyed Collective", "Hallowed Concepts"];
export const COLS = ["Passive", "Primary", "Secondary", "Utility", "Special", "Other"];
export const colOf = slot => COLS.slice(0, 5).find(c => slot.startsWith(c)) || "Other";
const cleanGlitch = s => String(s || "").replace(/[【】「」『』]/g, "").replace(/\?/g, "");

export const SURV = DATA.map((c, idx) => {
  const key = KEY[c.name];
  const pool = GAME.skills[key] || [];
  const body = GAME.bodies[BODY[key]] || null;
  const slots = c.slots.map(s => ({
    ...s,
    opts: s.opts.map(o => {
      let m = ASSET[o.n] ? pool.find(k => k.a === ASSET[o.n]) : null;
      if (!m) {
        const c2 = pool.filter(k => norm(k.n) === norm(o.n));
        m = c2.find(k => k.i && k.d) || c2.find(k => k.i) || c2[0] || null;
      }
      const meta = [];
      if (m && +m.cd > 0 && !(+m.cd <= 1 && /drone/i.test(o.n))) meta.push(`Cooldown ${+m.cd}s`);
      if (m && +m.st > 1) meta.push(`${m.st} charges`);
      if (o.s) meta.push(o.s);
      return {
        name: o.n, g: G[o.v], text: o.t || "", isNew: (o.f || []).includes("new"),
        icon: iconUrl(m && m.i), meta: meta.join("  ·  "),
        desc: m && m.d ? (o.n.includes("Corrupted") ? cleanGlitch(m.d) : m.d) : "",
      };
    }),
  }));
  return {
    name: c.name, slug: slug(c.name), idx, dlc: c.dlc, dlcGroup: DLC_GROUPS.find(g => c.dlc.startsWith(g)) || c.dlc,
    summary: c.summary, reviewed: c.reviewed || SKILLS_REVIEWED, slots,
    tags: (CONTENT[c.name] || {}).tags || [], plan: (CONTENT[c.name] || {}).plan || [],
    portrait: iconUrl(body && body.img),
    stats: body && { hp: body.hp, lh: body.lh, rg: body.rg, dmg: body.dmg, ar: body.ar, sp: body.sp },
  };
});
export const neighbours = c => ({ prev: SURV[(c.idx - 1 + SURV.length) % SURV.length], next: SURV[(c.idx + 1) % SURV.length] });

/* ---------- items ---------- */
export const RAR = { white: "r0", green: "r1", red: "r2", lunar: "r3", boss: "r4", void: "rv", equip: "re", lunareq: "r3", aspect: "re", food: "r0", cursed: "r3", page: "rv", hex: "r3" };
export const CATS = [["white", "White"], ["green", "Green"], ["red", "Red"], ["boss", "Boss"], ["lunar", "Lunar"], ["void", "Void"], ["food", "Meals"], ["cursed", "Hallowed"], ["hex", "Hexes"], ["page", "Pages"]];
export const ECATS = [["equip", "Equipment"], ["lunareq", "Lunar"], ["aspect", "Elite aspects"]];
export const CATS_ON = ["white", "green", "red", "boss", "lunar", "void", "equip", "lunareq"];
const CORDER = ["white", "green", "red", "boss", "lunar", "void", "food", "cursed", "hex", "page", "equip", "lunareq", "aspect"];
export const CATNAME = Object.fromEntries([...CATS, ...ECATS.map(([k, v]) => [k, k === "lunareq" ? "Lunar equipment" : k === "aspect" ? "Elite aspect" : v])]);
export const isEquipment = it => ECATS.some(([k]) => k === it.c);

export const ITEMS = Object.entries(GAME.items).map(([n, d]) => {
  const b = ITEMDATA.base[n] || [];
  return {
    n, slug: slug(n), c: d.c, rar: RAR[d.c] || "r0", pickup: d.p, desc: d.d, cd: +d.cd || 0, equipment: d.k === "equipment",
    icon: iconUrl(d.i), iconLg: iconUrl(d.i, "items-lg"),
    base: b[0] || null, why: b[1] || "", nsrc: +b[2] || 0, contested: !!b[3],
  };
}).sort((a, b) => CORDER.indexOf(a.c) - CORDER.indexOf(b.c) || a.n.localeCompare(b.n));
export const ITEM_BY = Object.fromEntries(ITEMS.map(i => [i.n, i]));

/** ADJ[survivor][item name] = { g: grade, w: why, b: "s" sourced | "i" inferred, l: loadout note, d: "u" | "d" | "x" contested } */
export const ADJ = {};
for (const [s, rows] of Object.entries(ITEMDATA.surv)) {
  ADJ[s] = {};
  for (const [n, g, w, b, l, d] of rows) if (ITEM_BY[n]) ADJ[s][n] = { g, w, b, l, d };
}
export const gradeFor = (it, who) => (who && ADJ[who]?.[it.n] ? ADJ[who][it.n].g : it.base);
/** "up" / "down" when a survivor's grade differs from the general one */
export const moveFor = (it, who) => {
  const a = who && ADJ[who]?.[it.n];
  if (!a || !it.base || a.g === it.base) return "";
  return ORDER[a.g] < ORDER[it.base] ? "up" : "down";
};
export const sourceNote = it =>
  it.contested ? `${it.nsrc} rankings disagree by two or more tiers; this is the middle of them.`
  : it.nsrc >= 2 ? `Based on ${it.nsrc} rankings that broadly agree.`
  : it.nsrc === 1 ? "Based on a single ranking, so treat it as one opinion."
  : "No ranking found; graded from what the item does.";
