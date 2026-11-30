#!/usr/bin/env python3
"""Render the local zread wiki (./.zread/wiki) into a static site for GitHub Pages.

zread has no static-export command — `zread browse` is a live server — so this
script turns the on-disk wiki into plain HTML that Pages can serve:

  ./.zread/wiki/current                      -> active version id (relative path)
  ./.zread/wiki/<version>/wiki.json          -> TOC {id, pages:[{slug,title,file,...}]}
  ./.zread/wiki/<version>/<file>.md          -> page markdown

Output (default ./_site):
  index.html            -> redirect to the first page
  <slug>.html           -> one per wiki page
  assets/style.css      -> the single stylesheet
  assets/wiki.json      -> the TOC, for anything that wants it

Link rewriting:
  ](slug)                 -> <slug>.html        (cross-page navigation)
  ](path/to/file#Lx-Ly)   -> GitHub blob URL     (repo-source citations)
  http(s)/mailto/#...     -> left untouched

Requires the `markdown` package (pip install markdown). Run from the repo root.
"""

from __future__ import annotations

import json
import os
import re
import sys
from html import escape
from pathlib import Path

try:
    import markdown  # type: ignore
except ImportError:  # pragma: no cover - CI installs it; friendly message otherwise
    sys.stderr.write(
        "error: the 'markdown' package is required (pip install markdown)\n"
    )
    raise SystemExit(1)

ROOT = Path(__file__).resolve().parent.parent
WIKI_DIR = ROOT / ".zread" / "wiki"
OUT_DIR = Path(os.environ.get("OUT_DIR", ROOT / "_site"))

# GitHub blob base for repo-source citations. The ref is the triggering commit
# when the workflow provides one, else the default branch.
REPO = os.environ.get("REPO", "arrrrny/zikzak_inappwebview")
REF = os.environ.get("REF", "master")

MD_EXTENSIONS = ["tables", "fenced_code", "sane_lists", "attr_list", "md_in_html"]


def active_version() -> str:
    # `current` holds a path relative to .zread/wiki, e.g. "versions/2026-...".
    # Keep it verbatim so WIKI_DIR / version resolves to the wiki.json location.
    return (WIKI_DIR / "current").read_text().strip()


def load_toc(version: str) -> dict:
    return json.loads((WIKI_DIR / version / "wiki.json").read_text())


def render_markdown(md_text: str, link_re: re.Pattern, slugs: set[str]) -> str:
    md_text = link_re.sub(lambda m: _rewrite(m, slugs), md_text)
    return markdown.markdown(md_text, extensions=MD_EXTENSIONS)


def _rewrite(match: re.Match, slugs: set[str]) -> str:
    target = match.group(1).strip()
    dest, sep, frag = target.partition("#")
    if not dest:
        return match.group(0)
    if re.match(r"^[a-zA-Z][a-zA-Z0-9+.-]*:", dest) or dest.startswith("//"):
        return match.group(0)
    if dest in slugs:
        return f"]({dest}.html{sep}{frag})"
    blob = f"https://github.com/{REPO}/blob/{REF}/{dest}"
    return f"]({blob}{sep}{frag})"


def page_template(title: str, body: str, nav_html: str, active_slug: str) -> str:
    return f"""<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="utf-8">
<meta name="viewport" content="width=device-width, initial-scale=1">
<title>{escape(title)} · ZikZak InAppWebView Wiki</title>
<link rel="stylesheet" href="assets/style.css">
</head>
<body>
<button id="nav-toggle" aria-label="Toggle navigation">☰</button>
<nav id="sidebar">{nav_html}</nav>
<main id="content">
{body}
</main>
<script>
(function() {{
  var t = document.getElementById('nav-toggle');
  var s = document.getElementById('sidebar');
  if (t && s) t.addEventListener('click', function() {{ s.classList.toggle('open'); }});
  var a = document.querySelector('#sidebar a.active');
  if (a && a.scrollIntoView) a.scrollIntoView({{block:'nearest'}});
}})();
</script>
</body>
</html>
"""


def nav_html(toc: dict) -> str:
    pages = toc["pages"]
    # Group by section, then by group within a section, preserving page order.
    sections: list[tuple[str, list]] = []
    index: dict[str, dict] = {}
    for p in pages:
        sec = p.get("section") or "Wiki"
        if not sections or sections[-1][0] != sec:
            sections.append((sec, []))
        sections[-1][1].append(p)
        index[p["slug"]] = p

    out: list[str] = ['<div class="brand">ZikZak InAppWebView Wiki</div>']
    for sec, sec_pages in sections:
        out.append(f'<div class="nav-section">{escape(sec)}</div>')
        # Sub-group by `group` when present.
        groups: list[tuple[str, list]] = []
        for p in sec_pages:
            g = p.get("group") or ""
            if not groups or groups[-1][0] != g:
                groups.append((g, []))
            groups[-1][1].append(p)
        for g, g_pages in groups:
            if g:
                out.append(f'<div class="nav-group">{escape(g)}</div>')
            for p in g_pages:
                out.append(
                    f'<a class="nav-link" href="{p["slug"]}.html">'
                    f'{escape(p["title"])}</a>'
                )
    return "\n".join(out)


CSS = """:root{--bg:#ffffff;--fg:#1f2328;--muted:#656d76;--border:#d0d7de;
--accent:#0969da;--side-bg:#f6f8fa;--code-bg:#f6f8fa;}
*{box-sizing:border-box}
body{margin:0;font:16px/1.6 -apple-system,BlinkMacSystemFont,"Segoe UI",Helvetica,Arial,sans-serif;
color:var(--fg);background:var(--bg)}
#sidebar{position:fixed;top:0;left:0;width:320px;height:100vh;overflow-y:auto;
background:var(--side-bg);border-right:1px solid var(--border);padding:16px 12px;font-size:14px}
#sidebar .brand{font-weight:700;font-size:15px;margin:4px 8px 12px}
.nav-section{font-weight:700;text-transform:uppercase;letter-spacing:.04em;font-size:11px;
color:var(--muted);margin:16px 8px 6px}
.nav-group{font-weight:600;font-size:12px;color:var(--muted);margin:10px 8px 4px}
.nav-link{display:block;padding:4px 8px;border-radius:6px;color:var(--fg);text-decoration:none}
.nav-link:hover{background:#eaeef2;color:var(--accent)}
.nav-link.active{background:#ddf4ff;color:var(--accent);font-weight:600}
#content{margin-left:320px;max-width:900px;padding:32px 40px}
#content h1,#content h2{border-bottom:1px solid var(--border);padding-bottom:.3em}
#content h1{font-size:2em}#content h2{font-size:1.5em}
#content a{color:var(--accent);text-decoration:none}
#content a:hover{text-decoration:underline}
#content code{background:var(--code-bg);padding:.2em .4em;border-radius:6px;font-size:85%}
#content pre{background:var(--code-bg);padding:16px;border-radius:8px;overflow:auto}
#content pre code{background:none;padding:0}
#content table{border-collapse:collapse;margin:16px 0;display:block;overflow:auto}
#content th,#content td{border:1px solid var(--border);padding:6px 13px}
#content th{background:var(--side-bg)}
#content blockquote{border-left:4px solid var(--border);margin:0;padding:0 1em;color:var(--muted)}
#nav-toggle{display:none;position:fixed;top:12px;left:12px;z-index:10;font-size:18px;
background:var(--side-bg);border:1px solid var(--border);border-radius:6px;padding:4px 10px;cursor:pointer}
@media(max-width:900px){#sidebar{transform:translateX(-100%);transition:transform .2s}
#sidebar.open{transform:none}#content{margin-left:0;padding:56px 20px 32px}
#nav-toggle{display:block}}
"""


def main() -> int:
    version = active_version()
    toc = load_toc(version)
    pages = toc["pages"]
    slugs = {p["slug"] for p in pages}
    link_re = re.compile(r"\]\(([^)]+)\)")

    OUT_DIR.mkdir(parents=True, exist_ok=True)
    (OUT_DIR / "assets").mkdir(exist_ok=True)
    (OUT_DIR / "assets" / "style.css").write_text(CSS)
    (OUT_DIR / "assets" / "wiki.json").write_text(json.dumps(toc, indent=2))

    nav = nav_html(toc)

    for p in pages:
        md_path = WIKI_DIR / version / p["file"]
        md_text = md_path.read_text()
        body = render_markdown(md_text, link_re, slugs)
        html = page_template(p["title"], body, nav, p["slug"])
        # Mark the active nav link.
        html = html.replace(
            f'<a class="nav-link" href="{p["slug"]}.html">',
            f'<a class="nav-link active" href="{p["slug"]}.html">',
        )
        (OUT_DIR / f"{p['slug']}.html").write_text(html)

    # index.html redirects to the first page.
    first = pages[0]["slug"]
    (OUT_DIR / "index.html").write_text(
        f'<!DOCTYPE html><html><head><meta charset="utf-8">'
        f'<meta http-equiv="refresh" content="0; url={first}.html">'
        f'<link rel="canonical" href="{first}.html"></head>'
        f'<body><p>Redirecting to <a href="{first}.html">{first}.html</a></p>'
        f"</body></html>"
    )

    sys.stdout.write(
        f"Rendered {len(pages)} pages (version {toc['id']}) into {OUT_DIR}\n"
    )
    return 0


if __name__ == "__main__":
    raise SystemExit(main())