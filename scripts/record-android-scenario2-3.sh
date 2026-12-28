#!/usr/bin/env bash
# Ubuntu + KVM 上のエミュレータ向け。シナリオ 2（toludl://）と 3（ランチャー）を screenrecord。
set -euo pipefail
ROOT="$(cd "$(dirname "$0")/.." && pwd)"
ART="/opt/cursor/artifacts"
PKG="com.tfandkusu.toludl"
ACTIVITY="${PKG}/.MainActivity"
CODE="${CAMPAIGN_CODE:-XYZ789}"

mkdir -p "$ART"
[[ -e /dev/kvm ]] || { echo "/dev/kvm missing — run on Ubuntu nested VM" >&2; exit 1; }

cd "$ROOT/android"
./gradlew assembleDebug
adb wait-for-device
adb install -r app/build/outputs/apk/debug/app-debug.apk

record_session() {
  local out="$1"
  shift
  adb shell screenrecord "/sdcard/$(basename "$out")" --time-limit 8 &
  local pid=$!
  sleep 1
  "$@"
  sleep 4
  adb shell pkill -SIGINT screenrecord 2>/dev/null || true
  wait "$pid" 2>/dev/null || true
  adb pull "/sdcard/$(basename "$out")" "$out" >/dev/null
  adb shell rm -f "/sdcard/$(basename "$out")"
  echo "Wrote $out"
}

OUT2="$ART/android-scenario2-custom-scheme-${CODE}.mp4"
adb shell am force-stop "$PKG"
record_session "$OUT2" \
  adb shell am start -a android.intent.action.VIEW -d "toludl://open?campaign_code=${CODE}" "$PKG"

OUT3="$ART/android-scenario3-launcher-no-code.mp4"
adb shell am force-stop "$PKG"
sleep 1
record_session "$OUT3" \
  adb shell am start -n "$ACTIVITY"

echo "Done. Upload to Android verification Issue when GH_TOKEN is available."