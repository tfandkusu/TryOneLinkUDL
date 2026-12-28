#!/usr/bin/env bash
# Ubuntu + KVM 上のエミュレータ向け。シナリオ 2（toludl://）と 3（ランチャー）を screenrecord。
set -euo pipefail
ROOT="$(cd "$(dirname "$0")/.." && pwd)"
ART="$("$(dirname "$0")/resolve-artifacts-dir.sh" "$ROOT")"
mkdir -p "$ART"
PKG="com.tfandkusu.toludl"
ACTIVITY="${PKG}/.MainActivity"
CODE="${CAMPAIGN_CODE:-XYZ789}"

# 実機 adb のみなら REQUIRE_KVM=0（macOS でも可）。エミュレータは REQUIRE_KVM=1 かつ /dev/kvm
if [[ "${REQUIRE_KVM:-1}" == "1" ]] && [[ ! -e /dev/kvm ]]; then
  echo "/dev/kvm missing — use nested Ubuntu, or REQUIRE_KVM=0 with a device on adb" >&2
  exit 1
fi

for _ in $(seq 1 90); do adb devices | rg -q $'\tdevice$' && break; sleep 2; done
adb devices | rg -q $'\tdevice$' || { echo "No adb device (start emulator or connect phone)" >&2; exit 1; }

cd "$ROOT/android"
./gradlew assembleDebug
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