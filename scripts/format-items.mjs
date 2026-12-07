// Rewrites src/data/items.json with one entry per line, so diffs show exactly which grades changed.
// Run after any tool that writes items.json:  node scripts/format-items.mjs
import { readFileSync, writeFileSync, existsSync } from "node:fs";

const path = new URL("../src/data/items.json", import.meta.url);
const legacy = new URL("../src/data/items.js", import.meta.url);

let data;
if (existsSync(path)) data = JSON.parse(readFileSync(path, "utf8"));
else {
  // one-time migration from the old `const ITEMDATA = {...};` file
  const t = readFileSync(legacy, "utf8");
  data = JSON.parse(t.slice(t.indexOf("{", t.indexOf("const ITEMDATA")), t.lastIndexOf("}") + 1));
}

const line = v => JSON.stringify(v);
const out = [];
out.push("{");
out.push('  "base": {');
const base = Object.entries(data.base).sort(([a], [b]) => a.localeCompare(b));
base.forEach(([k, v], i) => out.push(`    ${line(k)}: ${line(v)}${i < base.length - 1 ? "," : ""}`));
out.push("  },");
out.push('  "surv": {');
const surv = Object.entries(data.surv);
surv.forEach(([s, rows], i) => {
  out.push(`    ${line(s)}: [`);
  rows.forEach((r, j) => out.push(`      ${line(r)}${j < rows.length - 1 ? "," : ""}`));
  out.push(`    ]${i < surv.length - 1 ? "," : ""}`);
});
out.push("  }");
out.push("}");
writeFileSync(path, out.join("\n") + "\n");
console.log(`items.json: ${base.length} general grades, ${surv.length} survivors`);
