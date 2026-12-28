#!/usr/bin/env bash
# エージェント起動時: KVM 上でエミュレータをバックグラウンド起動（start 用）。
set -euo pipefail

ENV_FILE="${TOLUDL_ANDROID_ENV:-$HOME/.toludl-android-env.sh}"
# shellcheck source=/dev/null
source "$ENV_FILE" 2>/dev/null || true
export ANDROID_SDK_ROOT="${ANDROID_SDK_ROOT:-$HOME/android-sdk}"
export ANDROID_HOME="$ANDROID_SDK_ROOT"
export PATH="$ANDROID_SDK_ROOT/platform-tools:$ANDROID_SDK_ROOT/emulator:$PATH"

AVD="${ANDROID_AVD:-toludl_verify}"
LOG="/tmp/toludl-emulator.log"

if adb devices 2>/dev/null | grep -qE '^emulator-[0-9]+\s+device'; then
  echo "Emulator already running"
  exit 0
fi

if [[ ! -e /dev/kvm ]]; then
  echo "/dev/kvm missing — start nested Ubuntu environment first" >&2
  exit 1
fi

nohup emulator -avd "$AVD" -no-window -no-audio -gpu swiftshader_indirect -no-snapshot-save \
  >"$LOG" 2>&1 &
adb wait-for-device
for _ in $(seq 1 60); do
  boot="$(adb shell getprop sys.boot_completed 2>/dev/null | tr -d '\r')"
  if [[ "$boot" == "1" ]]; then
    echo "Emulator booted ($AVD)"
    exit 0
  fi
  sleep 2
done
echo "Emulator boot timed out — see $LOG" >&2
exit 1