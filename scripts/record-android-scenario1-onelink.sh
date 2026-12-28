#!/usr/bin/env bash
# シナリオ 1: アプリ未インストール → OneLink クリック → インストール → 初回起動で UDL（Deferred）。
# 要: ONELINK_TEST_URL、adb（実機 REQUIRE_KVM=0 / エミュレータは KVM または macOS エミュレータ）。
set -euo pipefail
ROOT="$(cd "$(dirname "$0")/.." && pwd)"
ART="$("$(dirname "$0")/resolve-artifacts-dir.sh" "$ROOT")"
mkdir -p "$ART"
PKG="com.tfandkusu.toludl"
ACTIVITY="${PKG}/.MainActivity"
ONELINK_URL="${ONELINK_TEST_URL:-}"
CODE="${CAMPAIGN_CODE:-ABC123}"

[[ -n "$ONELINK_URL" ]] || { echo "ONELINK_TEST_URL is not set." >&2; exit 1; }

if [[ "${REQUIRE_KVM:-1}" == "1" ]] && [[ ! -e /dev/kvm ]]; then
  echo "/dev/kvm missing — use REQUIRE_KVM=0 with adb device or macOS emulator" >&2
  exit 1
fi

for _ in $(seq 1 90); do adb devices | rg -q $'\tdevice$' && break; sleep 2; done
adb devices | rg -q $'\tdevice$' || { echo "No adb device" >&2; exit 1; }

"$ROOT/scripts/apply-cloud-secrets.sh" >/dev/null
cd "$ROOT/android"
./gradlew assembleDebug
APK="$ROOT/android/app/build/outputs/apk/debug/app-debug.apk"

adb uninstall "$PKG" 2>/dev/null || true
adb shell am start -a android.intent.action.VIEW -d "$ONELINK_URL" 2>/dev/null || \
  adb shell am start -a android.intent.action.VIEW -d "$ONELINK_URL"
sleep 5
adb install "$APK"

OUT="$ART/android-scenario1-deferred-onelink-${CODE}.mp4"
adb shell screenrecord "/sdcard/$(basename "$OUT")" --time-limit 15 &
pid=$!
sleep 1
adb shell am start -n "$ACTIVITY"
sleep 12
adb shell pkill -SIGINT screenrecord 2>/dev/null || true
wait "$pid" 2>/dev/null || true
adb pull "/sdcard/$(basename "$OUT")" "$OUT" >/dev/null
adb shell rm -f "/sdcard/$(basename "$OUT")"
echo "Wrote $OUT"