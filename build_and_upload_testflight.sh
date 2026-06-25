#!/bin/bash
#
# Flowgram — one-shot TestFlight pipeline (FULL build, with extensions)
# --------------------------------------------------------------------
# Builds a signed release IPA (app + all extensions) with DIRECTORY codesigning
# and uploads it to App Store Connect (TestFlight) in a single run.
#
#   1) build  ->  release_arm64, production APNS, App-Store-signed (app + extensions)
#   2) IPA    ->  build-artifacts/Telegram.ipa
#   3) upload ->  App Store Connect (TestFlight)  [altool, app-specific password]
#
# >>> PREREQUISITE: you must first create the signing material described in
#     TESTFLIGHT_SETUP.md and point CODESIGN_DIR at it.  <<<
#
# Run from anywhere:   ./build_and_upload_testflight.sh

set -euo pipefail

# ---- Codesigning directory (see TESTFLIGHT_SETUP.md) ----
#   $CODESIGN_DIR/profiles/*.mobileprovision   (App Store profiles for all 7 bundle ids)
#   $CODESIGN_DIR/certs/*.p12                   (Apple Distribution certificate + key)
CODESIGN_DIR="${CODESIGN_DIR:-$HOME/flowgram-codesigning}"

# ---- App Store Connect login (Apple ID + app-specific password) ----
APPLE_ID="${APPLE_ID:-sattorovmurodjon43@gmail.com}"
APP_SPECIFIC_PASSWORD="${APP_SPECIFIC_PASSWORD:-uzty-vxnl-yjwf-qqmq}"

# ---------------------------------------------------------------------------
REPO_DIR="$(cd "$(dirname "$0")" && pwd)"
ARTIFACTS_DIR="$REPO_DIR/build-artifacts"
IPA_PATH="$ARTIFACTS_DIR/Telegram.ipa"

# ---- Build number: AUTO from current time (always unique & increasing) ----
# CFBundleVersion must strictly increase for every TestFlight/App Store upload of
# the same version. The unix timestamp does this automatically: every run is a
# larger number than the last, with no state file to manage and no duplicates —
# works on any machine / fresh clone. No manual work needed.
# Override anytime with:  BUILD_NUMBER=123 ./build_and_upload_testflight.sh
BUILD_NUMBER="${BUILD_NUMBER:-$(date +%s)}"

cd "$REPO_DIR"
source ~/.zshrc 2>/dev/null || true

# --- preflight checks ---
if [ ! -d "$CODESIGN_DIR/profiles" ] || [ -z "$(ls -A "$CODESIGN_DIR/profiles"/*.mobileprovision 2>/dev/null || true)" ]; then
  echo "ERROR: no provisioning profiles in $CODESIGN_DIR/profiles/"
  echo "       Follow TESTFLIGHT_SETUP.md to create them first."
  exit 1
fi
if [ -z "$APPLE_ID" ] || [ -z "$APP_SPECIFIC_PASSWORD" ]; then
  echo "ERROR: set APPLE_ID and APP_SPECIFIC_PASSWORD."
  exit 1
fi

# --- Keep Xcode "Run" (development signing) working across this production build ---
# Building for TestFlight reconfigures the project to App Store / production signing
# (build-input/configuration-repository: variables.bzl + provisioning). That would
# otherwise break "Run" in Xcode afterwards. So we snapshot the current development
# config now and AUTO-RESTORE it when the script exits (success, failure, or Ctrl-C).
# => You can keep using Xcode → Run on device; this script never leaves it broken.
#
# One-time bootstrap of the dev config (so "Run" works in the first place):
#   python3 build-system/Make/Make.py --overrideXcodeVersion --cacheDir ~/telegram-bazel-cache \
#       generateProject --configurationPath build-system/appstore-configuration.json \
#       --xcodeManagedCodesigning --buildNumber=1
CONFIG_REPO="$REPO_DIR/build-input/configuration-repository"
__CFG_SNAPSHOT=""
restore_dev_config() {
  if [ -n "$__CFG_SNAPSHOT" ] && [ -d "$__CFG_SNAPSHOT/cfg" ]; then
    rm -rf "$CONFIG_REPO"
    cp -R "$__CFG_SNAPSHOT/cfg" "$CONFIG_REPO"
    rm -rf "$__CFG_SNAPSHOT" 2>/dev/null || true
    echo "==> Restored development signing config — Xcode \"Run\" works again."
  fi
}
if [ -d "$CONFIG_REPO" ]; then
  __CFG_SNAPSHOT="$(mktemp -d)"
  cp -R "$CONFIG_REPO" "$__CFG_SNAPSHOT/cfg"
  trap restore_dev_config EXIT
  echo "==> Snapshotted current (dev) signing config; will auto-restore it after the build."
fi

echo "============================================================"
echo " Flowgram TestFlight build (full, with extensions)"
echo "   repo:         $REPO_DIR"
echo "   codesigning:  $CODESIGN_DIR"
echo "   profiles:     $(ls -1 "$CODESIGN_DIR/profiles"/*.mobileprovision | wc -l | tr -d ' ') found"
echo "   build number: $BUILD_NUMBER"
echo "   upload as:    $APPLE_ID"
echo "============================================================"

echo ""
echo "==> [1/3] Building signed release IPA (this takes a while)…"
python3 build-system/Make/Make.py \
  --overrideXcodeVersion \
  --cacheDir ~/telegram-bazel-cache \
  build \
  --configurationPath build-system/appstore-configuration.json \
  --codesigningInformationPath "$CODESIGN_DIR" \
  --buildNumber="$BUILD_NUMBER" \
  --configuration=release_arm64 \
  --outputBuildArtifactsPath "$ARTIFACTS_DIR"

if [ ! -f "$IPA_PATH" ]; then
  echo "ERROR: IPA not found at $IPA_PATH — the build step did not produce it."
  exit 1
fi
echo "==> IPA ready: $IPA_PATH ($(du -h "$IPA_PATH" | cut -f1))"

echo ""
echo "==> [2/3] Validating package with App Store Connect…"
xcrun altool --validate-app \
  --type ios \
  --file "$IPA_PATH" \
  --username "$APPLE_ID" \
  --password "$APP_SPECIFIC_PASSWORD"

echo ""
echo "==> [3/3] Uploading to TestFlight…"
xcrun altool --upload-app \
  --type ios \
  --file "$IPA_PATH" \
  --username "$APPLE_ID" \
  --password "$APP_SPECIFIC_PASSWORD"

echo ""
echo "============================================================"
echo " ✅ Uploaded. Apple processes the build for ~5–30 min,"
echo "    then it appears in App Store Connect → TestFlight."
echo "============================================================"
