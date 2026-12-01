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
import os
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


class HermeticTestCase(unittest.TestCase):
    """rewrite() reads SITE_BASE_URL at call time, so pin it out of the ambient env."""

    def setUp(self) -> None:
        prev = os.environ.pop("SITE_BASE_URL", None)
        if prev is not None:
            self.addCleanup(os.environ.__setitem__, "SITE_BASE_URL", prev)


class RewriteSiblingLinkTest(HermeticTestCase):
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
        os.environ["SITE_BASE_URL"] = "/custom-base/"
        out = rewrite_markdown("[x](2-quick-start-your-first-inline-webview)")
        self.assertIn("](/custom-base/2-quick-start-your-first-inline-webview/)", out)

    def test_root_base_env_is_root_relative_not_protocol_relative(self) -> None:
        # SITE_BASE_URL="/" serves the site from the host root: the link must be
        # "/<slug>/", never "//<slug>/" (which a browser reads as a host name).
        os.environ["SITE_BASE_URL"] = "/"
        out = rewrite_markdown("[x](2-quick-start-your-first-inline-webview#install)")
        self.assertIn("](/2-quick-start-your-first-inline-webview/#install)", out)
        self.assertNotIn("](//", out)


class RewriteNonSiblingLinkTest(HermeticTestCase):
    def test_repo_source_citation_becomes_blob_url(self) -> None:
        md = "See [controller](lib/src/main.dart#L10-L20)."
        out = rewrite_markdown(md)
        self.assertIn("](https://github.com/", out)
        self.assertIn("/blob/", out)
        self.assertNotIn("](./", out)

    def test_non_sibling_relative_path_becomes_blob_url(self) -> None:
        # Matches the documented contract: anything that is not a synced slug
        # is treated as a repo-source citation and rewritten to a blob URL, so
        # it can never reach the built page as a bare "./<path>" href.
        md = "[logo](./img/logo.png)"
        out = rewrite_markdown(md)
        self.assertIn("](https://github.com/arrrrny/zikzak_inappwebview/blob/", out)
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