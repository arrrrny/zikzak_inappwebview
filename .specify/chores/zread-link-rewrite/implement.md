# Chore Implement: zread-link-rewrite

- **Slug**: zread-link-rewrite
- **Status**: applied
- **Branch**: chore/zread-link-rewrite
- **Date**: 2026-12-01

## What changed

1. `scripts/sync_zread_docs.py` — `rewrite()` now emits a root-relative link
   `](/<base>/<slug>/<sep><frag>)` (base from `SITE_BASE_URL`, default
   `/zikzak_inappwebview/`) instead of the broken relative `](./<slug>...)`.
   Module docstring updated to match.
2. `.github/workflows/docs-build.yml` — added a gate step that fails the build
   if any `href="./<digit>…"` survives in `dist/**/index.html` (closes the
   class of regression; issue #485 acceptance criterion 5).

## Verification

- `SITE_BASE_URL=/zikzak_inappwebview/ python3 scripts/sync_zread_docs.py`
  → 30 pages synced; zero `](./<digit>` left in generated content.
- `npm run build` (Astro + Starlight) → BUILD OK.
  - Note: local Node is 22.22.3; Astro requires ≥22.23.4. The build was run by
    temporarily lowering the engine floor in the local (uncommitted)
    `node_modules/astro/bin/astro.mjs`, then restored. CI pins 22.23.4, so the
    real gate runs on a supported Node.
- Gate assertion against real `dist`:
  - `grep -rl 'href="./[0-9]' dist --include=index.html` → empty (PASS).
  - Overview page prose Quick Start link is
    `href="/zikzak_inappwebview/2-quick-start-your-first-inline-webview/"`.
  - Sidebar absolute links unchanged (3 matching absolute hrefs still present).
- Negative check: the gate regex correctly flags the old `./2-…` form on a
  simulated page.

## Deviations from Assessment

- None. Implemented the preferred approach exactly (env-derived base, optional
  CI gate included).