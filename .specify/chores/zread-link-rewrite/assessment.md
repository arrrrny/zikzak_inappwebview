# Chore Assessment: Fix zread in-body cross-page link rewriting

- **Slug**: zread-link-rewrite
- **Created**: 2026-12-01
- **Source**: arrrrny/zikzak_inappwebview#485 (https://github.com/arrrrny/zikzak_inappwebview/issues/485)
- **Verdict**: in scope
- **Size**: small

## Report (verbatim or summarized)

Issue #485 (OPEN): "docs: in-body cross-page links resolve one level too deep
(`./slug` emitted verbatim)". Every published docs page's in-body cross-page
links 404. Sidebar and prev/next links are absolute and work; article prose
links use `](./slug)` which the browser resolves against the page directory URL
(`<slug>/`), nesting one level too deep. Root cause is `scripts/sync_zread_docs.py`
`rewrite()` emitting `](./{dest}...)`. Remediation is a one-line change to emit
the root-relative form `/<base>/<dest>/` that the sidebar already proves correct,
plus an optional `docs-build.yml` link-resolution assertion.

## Summary

The zread→Starlight sync script emits relative `./slug` hrefs for in-body
cross-page links; Starlight passes them through verbatim and the browser resolves
them one directory too deep, so prose links 404 while the (absolute) sidebar
links work. This is a chore — a bounded tooling/generator fix, not a user-facing
feature and not a runtime bug in the shipped plugin.

## Constitution Check

Only Principle III (TDD, NON-NEGOTIABLE) is filled in; the rest of the
constitution is unfilled template. This chore changes generator behavior, so the
fix is gated by a failing-first check: the `docs-build.yml` link-resolution
assertion (acceptance criterion 5) is added and observed red against the current
`./slug` output before the one-line rewrite lands green. No principle is
violated.

## Affected Paths

- `scripts/sync_zread_docs.py:56-58` — `rewrite()` emits `](./{dest}{sep}{frag})`; the defect.
- `.github/workflows/docs-build.yml:52-56` — gate asserts only file existence + page count; add a prose-link resolution assertion (closes the class).

## Proposed Approach

**Preferred**: In `rewrite()`, replace the relative `./dest` emission with a
root-relative path under the Starlight base, derived from `SITE_BASE_URL`
(default `/zikzak_inappwebview/`), with a trailing slash on the slug so the
fragment (if any) follows correctly: `]({base}{dest}/{sep}{frag})`. Then add a
link-resolution step to `docs-build.yml` that fails if any `href="./<digit>…"`
remains in built `index.html` files.

**Alternatives**:
- Hard-code `/zikzak_inappwebview/` instead of reading `SITE_BASE_URL` — simpler
  but breaks fleet-reuse of the script (rejected; env-derived base is the
  documented contract in `astro.config.mjs`).

**Paths likely to change**:
- `scripts/sync_zread_docs.py`
- `.github/workflows/docs-build.yml`

**Verification to run**:
- `SITE_BASE_URL=/zikzak_inappwebview/ python3 scripts/sync_zread_docs.py` then
  `npm run build` (in `website/`); assert no `href="./<digit>` in `dist/**/index.html`.
- Confirm sidebar absolute links unchanged.

## Risks & Considerations

- Low blast radius: generator + CI gate only; no runtime/plugin code touched.
- The optional gate addition must not false-positive on legitimate non-doc
  relative links (scope the grep to `href="./<digit>` as the issue specifies).

## Open Questions

- [NEEDS CLARIFICATION: none — issue #485 acceptance criteria are authoritative.]