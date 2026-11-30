// @ts-check
import { defineConfig } from "astro/config";
import starlight from "@astrojs/starlight";
import { readFileSync } from "node:fs";
import { fileURLToPath } from "node:url";

// The site is built to a PATH SUBPATH of the shared zuraffa.com host, not its
// own domain. The zuraffa repo's Pages workflow builds each package's site and
// mounts it under that subpath, so one custom domain serves every package.
//
// Per-package values come from env vars so this config is fleet-reusable:
//   SITE_BASE_URL (default /zikzak_inappwebview/) — the subpath (Starlight `base`)
//   SITE_TITLE    (default ZikZak InAppWebView)
const BASE = process.env.SITE_BASE_URL || "/zikzak_inappwebview/";
const TITLE = process.env.SITE_TITLE || "ZikZak InAppWebView";

// The sync script writes the grouped sidebar (derived from zread's wiki.json).
const sidebarPath = fileURLToPath(
  new URL("./src/content/sidebar.json", import.meta.url),
);
const sidebar = JSON.parse(readFileSync(sidebarPath, "utf8"));

// First page link in the sidebar, for the bare-subpath redirect below.
function firstLink(groups) {
  for (const g of groups) {
    for (const it of g.items || []) {
      if (it.link) return it.link;
      const nested = firstLink([it]);
      if (nested) return nested;
    }
  }
  return "/";
}
const FIRST = firstLink(sidebar);

export default defineConfig({
  site: "https://zuraffa.com",
  base: BASE,
  outDir: "./dist",
  // The docs live at the base root with no index page of their own, so send a
  // bare visit to the subpath to the first page (the zread overview).
  redirects: {
    "/": `${BASE}${FIRST.replace(/^\//, "")}`,
  },
  integrations: [
    starlight({
      title: TITLE,
      description:
        "Inline, headless and in-app-browser WebView for Flutter — documentation.",
      disable404Route: false,
      favicon: undefined,
      social: [
        {
          icon: "github",
          label: "GitHub",
          href: "https://github.com/arrrrny/zikzak_inappwebview",
        },
      ],
      sidebar,
    }),
  ],
});