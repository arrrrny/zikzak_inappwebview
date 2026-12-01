#!/usr/bin/env python3
"""Fail if a built Starlight docs page links relatively to one of the docs slugs.

A "./<slug>" href is emitted verbatim by Starlight and the browser resolves it
against the page's own "<slug>/" directory URL, nesting the target one level too
deep (a 404, issue #485). Every in-body cross-page link must be root-relative
under the base instead.

The match is slug-agnostic: the slugs come from the manifest the sync step
writes (website/src/content/docs-slugs.json), so a page renumbered from digits
to letters stays covered. Relative links to anything that is not a synced slug
are legitimate and pass.

Usage: check_docs_relative_links.py <docs-dir> <slug-manifest.json> [dist-dir]
The docs Markdown is always scanned; the built HTML too when a dist dir is given.
"""

from __future__ import annotations

import json
import sys
from pathlib import Path


def load_slugs(manifest: Path) -> set[str]:
    data = json.loads(manifest.read_text())
    pages = data["pages"] if isinstance(data, dict) else data
    return {p["slug"] for p in pages}


def scan_markdown(path: Path, slugs: set[str]) -> list[str]:
    """In-body Markdown links use "](./<slug>"; frontmatter never does."""
    text = path.read_text(encoding="utf-8", errors="replace")
    return [f"](./{slug}" for slug in sorted(slugs) if f"](./{slug}" in text]


def scan_html(path: Path, slugs: set[str]) -> list[str]:
    text = path.read_text(encoding="utf-8", errors="replace")
    return [f'href="./{slug}"' for slug in sorted(slugs) if f'href="./{slug}"' in text]


def scan(root: Path, slugs: set[str], in_html: bool) -> int:
    if not root.is_dir():
        return 0
    pattern, find = ("*.html", scan_html) if in_html else ("*.md", scan_markdown)
    bad = 0
    for path in sorted(root.rglob(pattern)):
        hits = find(path, slugs)
        if hits:
            print(f"{path}: {', '.join(hits)}")
            bad += 1
    return bad


def main(argv: list[str]) -> int:
    if len(argv) < 3:
        print("usage: check_docs_relative_links.py <docs-dir> <slugs.json> [dist-dir]", file=sys.stderr)
        return 2
    docs_dir, manifest = Path(argv[1]), Path(argv[2])
    if not manifest.is_file():
        print(f"missing slug manifest: {manifest}", file=sys.stderr)
        return 2
    slugs = load_slugs(manifest)
    bad = scan(docs_dir, slugs, in_html=False)
    if len(argv) > 3:
        bad += scan(Path(argv[3]), slugs, in_html=True)
    if bad:
        print(f"\n{bad} file(s) link relatively to a synced docs slug", file=sys.stderr)
        return 1
    print(f"OK: no relative links to any of {len(slugs)} synced docs slugs")
    return 0


if __name__ == "__main__":
    sys.exit(main(sys.argv))
