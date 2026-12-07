import { defineConfig } from "astro/config";

// GitHub Pages project site: https://markovmagnifico.github.io/ror2-loadout-logbook/
export default defineConfig({
  site: "https://markovmagnifico.github.io",
  base: "/ror2-loadout-logbook/",
  trailingSlash: "always",
  build: { format: "directory" },
});