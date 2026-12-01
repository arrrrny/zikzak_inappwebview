#!/usr/bin/env python3
"""Regression tests for scripts/sync_zread_docs.py link rewriting (issue #485).

A cross-page link to a sibling wiki page must be emitted root-relative under the
Starlight base (`/<base>/<slug>/`), never as `./<slug>`. Starlight/Astro emits a
`./slug` href verbatim and the browser resolves it against the page's own
`<slug>/` directory URL, nesting the target one level too deep (a 404).

No third-party deps: run with `python3 -m unittest scripts.test_sync_zread_docs`
or `python3 scripts/test_sync_zread_docs.py`.
"""

from __future__ import annotations

import importlib.util
import unittest
from pathlib import Path

_SPEC = importlib.util.spec_from_file_location(
    "sync_zread_docs", Path(__file__).resolve().parent / "sync_zread_docs.py"
)
assert _SPEC and _SPEC.loader
szd = importlib.util.module_from_spec(_SPEC)
_SPEC.loader.exec_module(szd)

SLUGS = {
    "1-overview-what-zikzak-inappwebview-is-and-why-it-matters",
    "2-quick-start-your-first-inline-webview",
}


def rewrite_markdown(md: str, slugs: set[str] | None = None) -> str:
    slugs = slugs if slugs is not None else SLUGS
    return szd.LINK_RE.sub(lambda m: szd.rewrite(m, slugs), md)


class RewriteSiblingLinkTest(unittest.TestCase):
    def test_sibling_link_is_root_relative_not_dot_slash(self) -> None:
        md = "See [Quick Start](2-quick-start-your-first-inline-webview) now."
        out = rewrite_markdown(md)
        self.assertIn(
            "](/zikzak_inappwebview/2-quick-start-your-first-inline-webview/)",
            out,
        )
        self.assertNotIn("](./", out)

    def test_sibling_link_with_fragment_keeps_anchor(self) -> None:
        md = "See [Quick Start](2-quick-start-your-first-inline-webview#install)."
        out = rewrite_markdown(md)
        self.assertIn(
            "](/zikzak_inappwebview/2-quick-start-your-first-inline-webview/#install)",
            out,
        )
        self.assertNotIn("](./", out)

    def test_base_follows_site_base_url_env(self) -> None:
        import os

        prev = os.environ.get("SITE_BASE_URL")
        os.environ["SITE_BASE_URL"] = "/custom-base/"
        try:
            out = rewrite_markdown("[x](2-quick-start-your-first-inline-webview)")
        finally:
            if prev is None:
                os.environ.pop("SITE_BASE_URL", None)
            else:
                os.environ["SITE_BASE_URL"] = prev
        self.assertIn("](/custom-base/2-quick-start-your-first-inline-webview/)", out)


class RewriteNonSiblingLinkTest(unittest.TestCase):
    def test_repo_source_citation_becomes_blob_url(self) -> None:
        md = "See [controller](lib/src/main.dart#L10-L20)."
        out = rewrite_markdown(md)
        self.assertIn("](https://github.com/", out)
        self.assertIn("/blob/", out)
        self.assertNotIn("](./", out)

    def test_external_links_untouched(self) -> None:
        for md in (
            "[site](https://example.com/x)",
            "[mail](mailto:a@b.co)",
            "[anchor](#section)",
        ):
            self.assertEqual(rewrite_markdown(md), md)


if __name__ == "__main__":
    unittest.main()