#!/usr/bin/env bash
# シナリオ 3: ランチャー起動でキャンペーンコード未取得（要: 起動中エミュレータ + debug APK インストール済み）
set -euo pipefail
ROOT="$(cd "$(dirname "$0")/.." && pwd)"
PKG="com.tfandkusu.toludl"
ACTIVITY="${PKG}/.MainActivity"

cd "$ROOT/android"
if [[ ! -f app/build/outputs/apk/debug/app-debug.apk ]]; then
  ./gradlew assembleDebug
fi

adb wait-for-device
adb shell am force-stop "$PKG"
adb shell am start -n "$ACTIVITY"
echo "Started $ACTIVITY — expect「キャンペーンコードは取得できませんでした」after ~2s (logcat / UI)."