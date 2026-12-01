#!/usr/bin/env python3
"""Sync the local zread wiki into the Astro + Starlight docs site.

zread writes Markdown + a wiki.json TOC under ./.zread/wiki/. Starlight wants
Markdown with frontmatter in website/src/content/docs/ plus a sidebar. This
script bridges the two:

  ./.zread/wiki/current                 -> active version (path like versions/<id>)
  ./.zread/wiki/<version>/wiki.json     -> TOC {id, pages:[{slug,title,file,section,group,level}]}
  ./.zread/wiki/<version>/<file>.md      -> page markdown

Outputs (under website/src/content/):
  docs/<slug>.md        -> page markdown + generated frontmatter (title, sidebar order)
  sidebar.json          -> grouped Starlight sidebar derived from section/group

Link rewriting (so nothing breaks under a base path or off-host):
  ](slug)               -> ](/<base>/<slug>/)     cross-page navigation (root-relative)
  ](path/to/file#Lx-Ly) -> GitHub blob URL         repo-source citations
  http(s)/mailto/#...   -> left untouched

Run from anywhere; paths are resolved relative to this file. Requires no deps.
"""

from __future__ import annotations

import json
import os
import re
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
WIKI_DIR = ROOT / ".zread" / "wiki"
CONTENT_DIR = ROOT / "website" / "src" / "content"
DOCS_DIR = CONTENT_DIR / "docs"

REPO = os.environ.get("SITE_REPO", "arrrrny/zikzak_inappwebview")
REF = os.environ.get("SITE_REF", "master")

LINK_RE = re.compile(r"\]\(([^)]+)\)")
SCHEME_RE = re.compile(r"^[a-zA-Z][a-zA-Z0-9+.-]*:")


def active_version() -> str:
    # `current` holds a path relative to .zread/wiki, e.g. "versions/2026-...".
    return (WIKI_DIR / "current").read_text().strip()


def rewrite(match: re.Match, slugs: set[str]) -> str:
    target = match.group(1).strip()
    dest, sep, frag = target.partition("#")
    if not dest:
        return match.group(0)
    if SCHEME_RE.match(dest) or dest.startswith("//"):
        return match.group(0)
    if dest in slugs:
        # Root-relative under the Starlight base: a "./slug" href is emitted
        # verbatim, and the browser resolves it against the page directory
        # (<slug>/), nesting it one level too deep. Starlight serves every
        # page at <base><slug>/, so emit that form directly.
        base = (os.environ.get("SITE_BASE_URL") or "/zikzak_inappwebview/").strip("/")
        base = f"/{base}/" if base else "/"
        return f"]({base}{dest}/{sep}{frag})"
    blob = f"https://github.com/{REPO}/blob/{REF}/{dest}"
    return f"]({blob}{sep}{frag})"


def frontmatter(title: str, order: int) -> str:
    # JSON-quoted title is valid YAML and safe against colons/quotes in titles.
    return f"---\ntitle: {json.dumps(title)}\nsidebar:\n  order: {order}\n---\n"


def build_sidebar(pages: list[dict]) -> list[dict]:
    """Group pages by section, then by group within a section (page order kept)."""
    sidebar: list[dict] = []
    for p in pages:
        sec = p.get("section") or "Wiki"
        if not sidebar or sidebar[-1].get("_sec") != sec:
            sidebar.append({"_sec": sec, "label": sec, "items": []})
        sidebar[-1]["items"].append(p)

    out: list[dict] = []
    for sec in sidebar:
        items: list[dict] = []
        # Sub-group by `group` when present, preserving order.
        groups: list[dict] = []
        for p in sec["items"]:
            g = p.get("group") or ""
            if not groups or groups[-1]["_g"] != g:
                groups.append({"_g": g, "items": []})
            groups[-1]["items"].append(p)
        for g in groups:
            if g["_g"]:
                items.append(
                    {
                        "label": g["_g"],
                        "items": [
                            {"label": p["title"], "link": f"/{p['slug']}/"}
                            for p in g["items"]
                        ],
                    }
                )
            else:
                items.extend(
                    {"label": p["title"], "link": f"/{p['slug']}/"}
                    for p in g["items"]
                )
        out.append({"label": sec["label"], "items": items})
    return out


def main() -> int:
    version = active_version()
    toc = json.loads((WIKI_DIR / version / "wiki.json").read_text())
    pages = toc["pages"]
    slugs = {p["slug"] for p in pages}

    DOCS_DIR.mkdir(parents=True, exist_ok=True)
    # Clear stale docs so a regenerated wiki with fewer/renamed pages doesn't
    # leave orphans behind.
    for old in DOCS_DIR.glob("*.md"):
        old.unlink()

    for order, p in enumerate(pages, start=1):
        md = (WIKI_DIR / version / p["file"]).read_text()
        md = LINK_RE.sub(lambda m: rewrite(m, slugs), md)
        (DOCS_DIR / f"{p['slug']}.md").write_text(frontmatter(p["title"], order) + md)

    sidebar = build_sidebar(pages)
    (CONTENT_DIR / "sidebar.json").write_text(json.dumps(sidebar, indent=2))
    # Slug manifest for the relative-link gate: it must cover every slug the
    # wiki can produce, not just those that happen to start with a digit.
    (CONTENT_DIR / "docs-slugs.json").write_text(
        json.dumps({"pages": [{"slug": p["slug"]} for p in pages]}, indent=2)
    )

    sys.stdout.write(
        f"Synced {len(pages)} pages (version {toc['id']}) -> {DOCS_DIR}\n"
    )
    return 0


if __name__ == "__main__":
    raise SystemExit(main())