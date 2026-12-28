#!/usr/bin/env bash
# シナリオ 1: アプリ未インストール → OneLink クリック → インストール → 初回起動で UDL（Deferred）。
# 要: APPSFLYER_DEV_KEY / APPLE_APP_ID（apply-cloud-secrets.sh）、ONELINK_TEST_URL、シミュレータ。
set -euo pipefail
ROOT="$(cd "$(dirname "$0")/.." && pwd)"
ART="$("$(dirname "$0")/resolve-artifacts-dir.sh" "$ROOT")"
mkdir -p "$ART"
SIM_NAME="${SIM_NAME:-iPhone 17}"
SIM_OS="${SIM_OS:-26.2}"
BUNDLE="com.tfandkusu.toludl"
CODE="${CAMPAIGN_CODE:-ABC123}"
ONELINK_URL="${ONELINK_TEST_URL:-}"
DEVELOPER_DIR="${DEVELOPER_DIR:-$(xcode-select -p 2>/dev/null || true)}"
[[ -n "$DEVELOPER_DIR" && -d "$DEVELOPER_DIR" ]] || DEVELOPER_DIR=/Applications/Xcode.app/Contents/Developer
export DEVELOPER_DIR

[[ -n "$ONELINK_URL" ]] || { echo "ONELINK_TEST_URL is not set." >&2; exit 1; }

"$ROOT/scripts/apply-cloud-secrets.sh" >/dev/null
"$ROOT/scripts/verify-ios-scenario3-launcher.sh" >/dev/null

DERIVED="$(mktemp -d)"
trap 'rm -rf "$DERIVED"' EXIT
xcodebuild -project "$ROOT/ios/TryOneLinkUDL.xcodeproj" -scheme TryOneLinkUDL \
  -destination 'generic/platform=iOS Simulator' -derivedDataPath "$DERIVED" build >/dev/null
APP="$(find "$DERIVED" -path '*TryOneLinkUDL.app' -maxdepth 8 | head -1)"
[[ -n "$APP" ]] || { echo "Simulator .app not found" >&2; exit 1; }

UDID="$("$(dirname "$0")/resolve-ios-sim-udid.sh")"
[[ -n "$UDID" ]] || { echo "Simulator not found: $SIM_NAME" >&2; exit 1; }
xcrun simctl boot "$UDID" 2>/dev/null || true
open -a Simulator --args -CurrentDeviceUDID "$UDID" 2>/dev/null || true

xcrun simctl uninstall "$UDID" "$BUNDLE" 2>/dev/null || true
xcrun simctl openurl "$UDID" "$ONELINK_URL"
sleep 5
xcrun simctl install "$UDID" "$APP"
sleep 1

OUT="$ART/ios-scenario1-deferred-onelink-${CODE}.mp4"
xcrun simctl io "$UDID" recordVideo --codec=h264 --force "$OUT" &
pid=$!
sleep 0.8
xcrun simctl launch "$UDID" "$BUNDLE" >/dev/null
sleep 12
kill -INT "$pid" 2>/dev/null || true
wait "$pid" 2>/dev/null || true
echo "Wrote $OUT"
echo "Verify campaign code $CODE appears in the recording."