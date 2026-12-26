#!/usr/bin/env bash
# Release gate (fleet HARD RULE): prove a release commit on a pristine checkout
# BEFORE any publish upload or tag push. Aborts the release on any failure.
#
# Usage: bash scripts/release_gate.sh <repo-dir>
# <repo-dir> must be a pristine clone of the exact release commit (caller pins it).
# Exits 0 iff every check passes; the caller (scripts/publish.sh) must abort
# before any upload or tag push when this exits non-zero.
#
# Scope notes (pre-publish constraints):
#  - Steps 1-3 need no network/resolution: version sync, pubspec publish-state
#    cleanliness, formatting, and the core/module guard.
#  - Step 4 compiles/tests on the pristine clone. The release commit carries
#    versioned ^VERSION intra-repo deps that are not live on pub.dev yet, so the
#    chain resolves in-clone via path overrides. The committed umbrella and
#    example pubspec_overrides.yaml lack the fork (and the linux example's
#    platform_interface), which we add in-clone here (throwaway only); the
#    example needs the FULL set because its own overrides file shadows the
#    umbrella's for the example subgraph. OHOS is skipped: it needs the OpenHarmony
#    SDK and its publish-state resolution is its own --skip-validation pub get after
#    upload. Committed-lock --enforce-lockfile verification runs post-publish once
#    the family is live (see the lock-refresh step), because pre-publish the
#    committed locks pin the previous version and the new one is not yet resolvable.
set -u
REPO="${1:-.}"
cd "$REPO" || exit 1

fail=0
VERSION=$(grep '^version:' zikzak_inappwebview/pubspec.yaml | sed 's/version: //' | tr -d '[:space:]')
echo "=== Release gate on $REPO (version $VERSION) ==="

published=(
    zikzak_inappwebview_platform_interface zikzak_inappwebview_android
    zikzak_inappwebview_ios zikzak_inappwebview_web zikzak_inappwebview_macos
    zikzak_inappwebview_windows zikzak_inappwebview_linux zikzak_inappwebview
    zikzak_webview_windows zikzak_inappwebview_ohos
)

# --- 1. version-sync + pubspec.yaml publish-state cleanliness -----------------
# A relative path dep (./ ../ /abs), a git: dep, or a dependency_overrides block
# must be absent. The `path` PACKAGE (`path: ^x.y.z`) is a normal dependency and
# is NOT flagged.
echo "--- step 1: version-sync + pubspec cleanliness ---"
for p in "${published[@]}"; do
    f="$p/pubspec.yaml"
    if [ ! -f "$f" ]; then echo "GATE-FAIL: missing $p/pubspec.yaml"; fail=1; continue; fi
    v=$(grep '^version:' "$f" | sed 's/version: //' | tr -d '[:space:]')
    [ "$v" = "$VERSION" ] || { echo "GATE-FAIL: $p is $v, expected $VERSION"; fail=1; }
    if grep -qE '^[[:space:]]*git:' "$f" \
       || grep -qE '^[[:space:]]*path:[[:space:]]*(\./|\.\.|/)' "$f" \
       || grep -q '^dependency_overrides:' "$f"; then
        echo "GATE-FAIL: $p pubspec.yaml has a path/git dependency or dependency_overrides (not publish state)"; fail=1
    fi
done
grep -q "packageVersion = '$VERSION'" tool/versions.dart || { echo "GATE-FAIL: tool/versions.dart packageVersion != $VERSION"; fail=1; }
grep -qE "zikzak_webview_windows: \^$VERSION" zikzak_inappwebview_windows/pubspec.yaml || { echo "GATE-FAIL: facade fork constraint != ^$VERSION"; fail=1; }
grep -qE "zikzak_inappwebview_platform_interface: \^$VERSION" zikzak_inappwebview_ohos/pubspec.yaml || { echo "GATE-FAIL: ohos platform_interface constraint != ^$VERSION"; fail=1; }

# --- 2. formatting (resolved, matching the committed source) ------------------
# dart format's output for zikzak_webview_windows/lib/src/webview.dart depends on
# package resolution: dart takes the language version from the resolved
# package_config, so in a pristine UNRESOLVED clone the check is a false negative
# (the file is correctly formatted once resolved; reformatting to the unresolved
# style fails the resolved check — it oscillates). CI has no format job and the
# resolved working tree is the formatting source of truth, so resolve each package
# in this pristine clone (with the gate-written in-clone overrides below — not
# dev-local resolution) before formatting it. OHOS is formatted unresolved: it
# needs the OpenHarmony SDK to resolve and passed unresolved before.
echo "--- step 2: dart format --set-exit-if-changed (resolved) ---"
# Write complete in-clone overrides. The committed umbrella/example files lack
# the fork / linux-example pi; rewriting cleanly avoids the append-corruption
# proven earlier (an appended entry merged onto the last YAML line).
cat > zikzak_inappwebview/pubspec_overrides.yaml <<'OV'
dependency_overrides:
  zikzak_inappwebview_platform_interface:
    path: ../zikzak_inappwebview_platform_interface
  zikzak_inappwebview_android:
    path: ../zikzak_inappwebview_android
  zikzak_inappwebview_ios:
    path: ../zikzak_inappwebview_ios
  zikzak_inappwebview_web:
    path: ../zikzak_inappwebview_web
  zikzak_inappwebview_macos:
    path: ../zikzak_inappwebview_macos
  zikzak_inappwebview_windows:
    path: ../zikzak_inappwebview_windows
  zikzak_inappwebview_linux:
    path: ../zikzak_inappwebview_linux
  zikzak_webview_windows:
    path: ../zikzak_webview_windows
OV
cat > zikzak_inappwebview_linux/pubspec_overrides.yaml <<'OV'
dependency_overrides:
  zikzak_inappwebview_platform_interface:
    path: ../zikzak_inappwebview_platform_interface
OV
cat > zikzak_inappwebview_linux/example/pubspec_overrides.yaml <<'OV'
dependency_overrides:
  zikzak_inappwebview_platform_interface:
    path: ../../zikzak_inappwebview_platform_interface
OV
# The umbrella pulls zikzak_inappwebview_example into its resolution (the example
# depends on the umbrella from path). The example has its OWN pubspec_overrides.yaml,
# and pub lets a dependency's overrides file govern its subgraph instead of
# inheriting the root's — so the example needs the FULL override set (windows +
# fork included), not just web/platform_interface, or the umbrella-from-path inside
# the example cannot resolve the facade's zikzak_webview_windows ^6.8.2. Paths are
# ../../ (example -> repo root).
cat > zikzak_inappwebview/example/pubspec_overrides.yaml <<'OV'
dependency_overrides:
  zikzak_inappwebview_platform_interface:
    path: ../../zikzak_inappwebview_platform_interface
  zikzak_inappwebview_android:
    path: ../../zikzak_inappwebview_android
  zikzak_inappwebview_ios:
    path: ../../zikzak_inappwebview_ios
  zikzak_inappwebview_web:
    path: ../../zikzak_inappwebview_web
  zikzak_inappwebview_macos:
    path: ../../zikzak_inappwebview_macos
  zikzak_inappwebview_windows:
    path: ../../zikzak_inappwebview_windows
  zikzak_inappwebview_linux:
    path: ../../zikzak_inappwebview_linux
  zikzak_webview_windows:
    path: ../../zikzak_webview_windows
OV
for p in "${published[@]}"; do
    [ -d "$p/lib" ] || continue
    if [ "$p" = "zikzak_inappwebview_ohos" ]; then
        ( cd "$p" && dart format --output=none --set-exit-if-changed lib/ ) \
            || { echo "GATE-FAIL: $p not dart-formatted"; fail=1; }
    else
        ( cd "$p" && flutter pub get >/dev/null 2>&1 && dart format --output=none --set-exit-if-changed lib/ ) \
            || { echo "GATE-FAIL: $p not dart-formatted"; fail=1; }
    fi
done

# --- 3. guard: core/module split ---------------------------------------------
echo "--- step 3: grep_gate (core/module split) ---"
bash scripts/grep_gate.sh || { echo "GATE-FAIL: grep_gate"; fail=1; }

# --- 4. clean-checkout compile+test ------------------------------------------
echo "--- step 4: analyze + test per matrix package (in-clone chain resolution) ---"
# In-clone overrides are written in step 2 (before the resolved format check);
# the matrix below relies on them being present. No rewrite here — step 2 owns it.

matrix=(
    zikzak_inappwebview_platform_interface zikzak_inappwebview_android
    zikzak_inappwebview_ios zikzak_inappwebview_web zikzak_inappwebview_macos
    zikzak_inappwebview_windows zikzak_inappwebview_linux zikzak_inappwebview
    zikzak_webview_windows
)
for m in "${matrix[@]}"; do
    [ -f "$m/pubspec.yaml" ] || continue
    tf="--concurrency=2"
    [ "$m" = "zikzak_inappwebview_web" ] && tf="--platform chrome --concurrency=2"
    echo ">>> $m"
    if ! ( cd "$m" && flutter pub get >/dev/null 2>&1 && flutter analyze --no-fatal-infos && flutter test $tf ); then
        echo "GATE-FAIL: $m analyze/test"; fail=1
    fi
done

if [ "$fail" -ne 0 ]; then
    echo "RELEASE GATE FAILED"
    exit 1
fi
echo "RELEASE GATE PASSED ($VERSION)"
exit 0