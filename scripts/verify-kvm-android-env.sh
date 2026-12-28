#!/usr/bin/env bash
set -euo pipefail
ROOT="$(cd "$(dirname "$0")/.." && pwd)"
ENV_FILE="${TOLUDL_ANDROID_ENV:-$HOME/.toludl-android-env.sh}"
# shellcheck source=/dev/null
source "$ENV_FILE" 2>/dev/null || true
export ANDROID_SDK_ROOT="${ANDROID_SDK_ROOT:-$HOME/android-sdk}"

ok=0
fail=0
check() {
  if eval "$2"; then
    echo "OK  $1"
    ok=$((ok + 1))
  else
    echo "NG  $1"
    fail=$((fail + 1))
  fi
}

check "/dev/kvm" "test -e /dev/kvm"
check "ANDROID_SDK_ROOT" "test -d \"\$ANDROID_SDK_ROOT\""
check "emulator binary" "test -x \"\$ANDROID_SDK_ROOT/emulator/emulator\""
check "adb" "command -v adb >/dev/null"
check "avd toludl_verify" "\"\$ANDROID_SDK_ROOT/cmdline-tools/latest/bin/avdmanager\" list avd 2>/dev/null | grep -q toludl_verify"
check "gradlew assembleDebug" "test -f \"$ROOT/android/app/build/outputs/apk/debug/app-debug.apk\""

if adb devices 2>/dev/null | grep -qE 'device$'; then
  echo "OK  adb device connected"
  ok=$((ok + 1))
else
  echo "NG  adb device connected (run cloud-env-start-android-emulator.sh or record script)"
  fail=$((fail + 1))
fi

echo "---"
if [[ "$fail" -gt 0 ]]; then
  echo "$fail check(s) failed"
  exit 1
fi
echo "All $ok checks passed"