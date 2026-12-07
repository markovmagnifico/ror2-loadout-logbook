// Fails the build on data mistakes: a typo'd grade, an item or survivor name that doesn't exist, a malformed row.
// Run on its own with:  npm run check
import { readFileSync } from "node:fs";
import { DATA } from "../src/data/survivors.js";
import { CONTENT } from "../src/data/content.js";

const json = p => JSON.parse(readFileSync(new URL(p, import.meta.url), "utf8"));
const ITEMDATA = json("../src/data/items.json");
const GAME = json("../src/data/game.json");

const errors = [];
const err = (where, msg) => errors.push(`${where}: ${msg}`);
const SKILL_V = new Set(["best", "good", "sit", "weak", "avoid", "only"]);
const GRADE = new Set(["S", "A", "B", "C", "D"]);
const survivors = new Set(DATA.map(c => c.name));
const items = new Set(Object.keys(GAME.items));

// skills
for (const c of DATA) {
  if (!c.name || !c.dlc || !c.summary) err(c.name || "(unnamed survivor)", "needs name, dlc and summary");
  if (!Array.isArray(c.slots) || !c.slots.length) err(c.name, "has no slots");
  for (const s of c.slots || []) {
    if (!s.slot) err(c.name, "a slot has no name");
    for (const o of s.opts || []) {
      if (!o.n) err(`${c.name} / ${s.slot}`, "an option has no name");
      if (!SKILL_V.has(o.v)) err(`${c.name} / ${s.slot} / ${o.n}`, `unknown grade "${o.v}" (use ${[...SKILL_V].join(", ")})`);
      for (const f of o.f || []) if (!["new", "contested"].includes(f)) err(`${c.name} / ${o.n}`, `unknown flag "${f}"`);
    }
    if (s.opts?.length > 1 && s.opts.some(o => o.v === "only")) err(`${c.name} / ${s.slot}`, `"only" used in a slot with several options`);
  }
}
for (const name of Object.keys(CONTENT)) if (!survivors.has(name)) err("content.js", `"${name}" is not a survivor in survivors.js`);

// items: general grades
for (const [n, row] of Object.entries(ITEMDATA.base)) {
  const where = `items.json base / ${n}`;
  if (!items.has(n)) err(where, "no such item in game.json (renamed or misspelled?)");
  if (!Array.isArray(row) || row.length < 3) { err(where, "expected [grade, why, rankings, contested]"); continue; }
  const [g, why, nsrc, contested = 0] = row;
  if (!GRADE.has(g)) err(where, `unknown grade "${g}"`);
  if (typeof why !== "string" || !why.trim()) err(where, "missing the reason");
  if (!Number.isInteger(+nsrc) || +nsrc < 0) err(where, `ranking count "${nsrc}" is not a whole number`);
  if (![0, 1].includes(+contested)) err(where, `contested flag must be 0 or 1, got "${contested}"`);
}
// items: per-survivor grades
for (const [s, rows] of Object.entries(ITEMDATA.surv)) {
  if (!survivors.has(s)) err(`items.json surv / ${s}`, "not a survivor in survivors.js");
  const seen = new Set();
  for (const row of rows) {
    const [n, g, why, basis, , dir = ""] = row;
    const where = `items.json surv / ${s} / ${n}`;
    if (!items.has(n)) err(where, "no such item in game.json");
    if (seen.has(n)) err(where, "listed twice"); seen.add(n);
    if (!GRADE.has(g)) err(where, `unknown grade "${g}"`);
    if (typeof why !== "string" || !why.trim()) err(where, "missing the reason");
    if (!["s", "i"].includes(basis)) err(where, `basis must be "s" (sourced) or "i" (inferred), got "${basis}"`);
    if (!["", "u", "d", "x", "c"].includes(dir ?? "")) err(where, `unknown direction "${dir}"`);
  }
}

if (errors.length) {
  console.error(`Data check failed (${errors.length}):\n  ` + errors.join("\n  "));
  process.exit(1);
}
console.log(`Data check passed: ${DATA.length} survivors, ${Object.keys(ITEMDATA.base).length} item grades, ${Object.values(ITEMDATA.surv).flat().length} survivor item grades.`);
