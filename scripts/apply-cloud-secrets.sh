#!/usr/bin/env bash
# 環境変数からローカル設定ファイルを生成する（コミットしない）。
# 期待する変数:
#   APPSFLYER_DEV_KEY_IOS, APPLE_APP_ID（iOS）
#   APPSFLYER_DEV_KEY_ANDROID（Android）
#   ANDROID_SDK_ROOT（任意）

set -euo pipefail
ROOT="$(cd "$(dirname "$0")/.." && pwd)"

wrote=0

if [[ -n "${APPSFLYER_DEV_KEY_IOS:-}" ]]; then
  mkdir -p "$ROOT/ios/Config"
  cat >"$ROOT/ios/Config/Secrets.xcconfig" <<EOF
APPSFLYER_DEV_KEY = ${APPSFLYER_DEV_KEY_IOS}
APPLE_APP_ID = ${APPLE_APP_ID:-id0000000000}
EOF
  echo "Wrote ios/Config/Secrets.xcconfig"
  wrote=1
fi

if [[ -n "${APPSFLYER_DEV_KEY_ANDROID:-}" ]]; then
  SDK_DIR="${ANDROID_SDK_ROOT:-${ANDROID_HOME:-}}"
  if [[ -z "$SDK_DIR" && -d /opt/homebrew/share/android-commandlinetools ]]; then
    SDK_DIR=/opt/homebrew/share/android-commandlinetools
  fi
  cat >"$ROOT/android/local.properties" <<EOF
sdk.dir=${SDK_DIR:-/usr/local/lib/android/sdk}
appsflyer.dev.key=${APPSFLYER_DEV_KEY_ANDROID}
EOF
  echo "Wrote android/local.properties"
  wrote=1
fi

if [[ $wrote -eq 0 ]]; then
  cat >&2 <<'EOF'
Set at least one of:
  APPSFLYER_DEV_KEY_IOS     → ios/Config/Secrets.xcconfig
  APPSFLYER_DEV_KEY_ANDROID → android/local.properties
See docs/LOCAL_ENV.md
EOF
  exit 1
fi