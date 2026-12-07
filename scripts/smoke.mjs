// Clicks through the built site in a real browser and fails on any console error or broken interaction.
// Needs the preview server running (npm run preview) and Edge or Chrome installed. Run: npm run smoke
import { chromium } from "playwright-core";

const BASE = process.env.SITE_URL || "http://localhost:4321/ror2-loadout-logbook/";
const channel = process.env.BROWSER || (process.platform === "win32" ? "msedge" : "chrome");
const browser = await chromium.launch({ channel });
const page = await browser.newPage({ viewport: { width: 1400, height: 900 } });
const problems = [];
page.on("console", m => { if (m.type() === "error" && !page.url().includes("no-such-page")) problems.push(`console: ${m.text()} (${page.url()})`); });
page.on("pageerror", e => problems.push(`page error: ${e.message} (${page.url()})`));
const check = (ok, msg) => { if (!ok) problems.push(msg); else console.log("  ok  " + msg); };

// home: search filters survivors and lists matching items
await page.goto(BASE);
await page.fill("#q", "band");
check(await page.locator("tr.row:not([hidden])").count() === 1, "search 'band' leaves one survivor row (Bandit)");
check(await page.locator(".ih:not([hidden])").count() >= 4, "search 'band' lists the band items");
await page.keyboard.press("Escape");
check(await page.locator("tr.row:not([hidden])").count() === 20, "Esc clears the search");

// survivor: skill card opens its details, second click closes them; arrow keys move between survivors
await page.goto(BASE + "engineer/");
const card = page.locator(".card").first();
await card.click();
check(await card.getAttribute("aria-expanded") === "true" && await page.locator(".detail.show").count() === 1, "clicking a skill card opens its details");
await card.click();
check(await page.locator(".detail.show").count() === 0, "clicking it again closes them");
await page.locator("details.full summary").click();
check(await page.locator("details.full .ti").count() > 100, "full item tier list expands");
await page.keyboard.press("ArrowRight");
await page.waitForURL(/artificer\/$/);
check(true, "→ goes to the next survivor");

// items page: re-grade for a survivor, filter by category and text
await page.goto(BASE + "items/");
const shownBefore = await page.locator("[data-board=items] .ti:not([hidden])").count();
await page.selectOption("#who", "Engineer");
check(await page.locator(".ti.up").count() > 0 && await page.locator(".ti.down").count() > 0, "picking Engineer marks items ▲ / ▼");
check(page.url().includes("who=Engineer"), "the survivor pick is kept in the URL");
await page.click(".fchip[data-cat=white]");
check(await page.locator("[data-board=items] .ti:not([hidden])").count() < shownBefore, "turning off White hides white items");
await page.fill("#iq", "ukulele");
check(await page.locator(".ti[data-slug=ukulele]:not([hidden])").count() === 1 && await page.locator(".ti:not([hidden])").count() <= 3, "filtering 'ukulele' leaves Ukulele (and Polylute, which mentions it)");
await page.goto(BASE + "items/?who=Captain");
check(await page.inputValue("#who") === "Captain", "?who=Captain opens the Captain tier list");

// item page and old links
await page.goto(BASE + "items/ukulele/");
check(await page.locator("h1").textContent() === "Ukulele", "item page renders");
await page.goto(BASE + "#/item/ukulele");
await page.waitForURL(/items\/ukulele\/$/);
check(true, "old #/item/ukulele link redirects");
await page.goto(BASE + "#/engineer");
await page.waitForURL(/engineer\/$/);
check(true, "old #/engineer link redirects");
const r404 = await page.goto(BASE + "no-such-page/");
check(r404.status() === 404 && (await page.locator("h1").textContent()).includes("not found"), "unknown page shows the 404 page");

// every page loads without console errors
await page.goto(BASE);
const links = new Set(await page.$$eval("a[href]", as => as.map(a => a.href)));
await page.goto(BASE + "items/");
for (const h of await page.$$eval("a.ti", as => as.map(a => a.href))) links.add(h);
let n = 0;
for (const href of links) if (href.startsWith(BASE)) { await page.goto(href); n++; }
check(n > 250, `visited ${n} pages`);

await browser.close();
if (problems.length) { console.error("\nSmoke test failed:\n  " + problems.join("\n  ")); process.exit(1); }
console.log("\nSmoke test passed.");
