#!/usr/bin/env bash
# Cloud Agent の環境変数からローカル設定ファイルを生成する（コミットしない）。
# 期待する変数:
#   APPSFLYER_DEV_KEY, APPLE_APP_ID（iOS）
#   ANDROID_SDK_ROOT（任意）

set -euo pipefail
ROOT="$(cd "$(dirname "$0")/.." && pwd)"

if [[ -n "${APPSFLYER_DEV_KEY:-}" ]]; then
  mkdir -p "$ROOT/ios/Config"
  cat >"$ROOT/ios/Config/Secrets.xcconfig" <<EOF
APPSFLYER_DEV_KEY = ${APPSFLYER_DEV_KEY}
APPLE_APP_ID = ${APPLE_APP_ID:-id0000000000}
EOF
  echo "Wrote ios/Config/Secrets.xcconfig"
fi

if [[ -n "${APPSFLYER_DEV_KEY:-}" ]]; then
  SDK_DIR="${ANDROID_SDK_ROOT:-${ANDROID_HOME:-}}"
  if [[ -z "$SDK_DIR" && -d /opt/homebrew/share/android-commandlinetools ]]; then
    SDK_DIR=/opt/homebrew/share/android-commandlinetools
  fi
  if [[ -z "$SDK_DIR" && -d "${HOME}/Library/Android/sdk" ]]; then
    SDK_DIR="${HOME}/Library/Android/sdk"
  fi
  cat >"$ROOT/android/local.properties" <<EOF
sdk.dir=${SDK_DIR:-/usr/local/lib/android/sdk}
appsflyer.dev.key=${APPSFLYER_DEV_KEY}
EOF
  echo "Wrote android/local.properties"
fi

if [[ -z "${APPSFLYER_DEV_KEY:-}" ]]; then
  echo "APPSFLYER_DEV_KEY is not set. Add it in Cloud Agents secrets for this repository." >&2
  exit 1
fi