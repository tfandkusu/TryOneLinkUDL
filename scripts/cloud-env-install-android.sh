#!/usr/bin/env bash
# Ubuntu + nested KVM Cloud Agent 向け: Android SDK / エミュレータ AVD を用意する（install 用・冪等）。
set -euo pipefail

ROOT="$(cd "$(dirname "$0")/.." && pwd)"
HOME_DIR="${HOME:-$(eval echo "~$(whoami)")}"
ENV_FILE="${TOLUDL_ANDROID_ENV:-$HOME_DIR/.toludl-android-env.sh}"
# ビルドポッドで ANDROID_SDK_ROOT=/opt/... が入っていると権限エラーになるため上書き
if [[ -z "${ANDROID_SDK_ROOT:-}" || "$ANDROID_SDK_ROOT" == /opt/* ]]; then
  export ANDROID_SDK_ROOT="$HOME_DIR/android-sdk"
fi
export ANDROID_HOME="$ANDROID_SDK_ROOT"
CMDLINE_TOOLS_ZIP="commandlinetools-linux-11076708_latest.zip"
CMDLINE_TOOLS_URL="https://dl.google.com/android/repository/${CMDLINE_TOOLS_ZIP}"

if [[ ! -e /dev/kvm ]]; then
  echo "WARN: /dev/kvm not present — nested virtualization may be off on this VM." >&2
fi

export DEBIAN_FRONTEND=noninteractive
sudo apt-get update -qq
sudo apt-get install -y --no-install-recommends \
  openjdk-17-jdk wget unzip curl ca-certificates \
  libgl1 libpulse0 libnss3 libxcomposite1 libxcursor1 libxdamage1 libxi6 \
  libxtst6 libxrandr2 libasound2t64 libglib2.0-0 libc6

mkdir -p "$ANDROID_SDK_ROOT/cmdline-tools"
if [[ ! -d "$ANDROID_SDK_ROOT/cmdline-tools/latest" ]]; then
  tmp="$(mktemp -d)"
  wget -q -O "$tmp/tools.zip" "$CMDLINE_TOOLS_URL"
  unzip -q "$tmp/tools.zip" -d "$tmp"
  rm -rf "$ANDROID_SDK_ROOT/cmdline-tools/latest"
  mv "$tmp/cmdline-tools" "$ANDROID_SDK_ROOT/cmdline-tools/latest"
  rm -rf "$tmp"
fi

SDKM="$ANDROID_SDK_ROOT/cmdline-tools/latest/bin/sdkmanager"
AVDM="$ANDROID_SDK_ROOT/cmdline-tools/latest/bin/avdmanager"
export PATH="$ANDROID_SDK_ROOT/platform-tools:$ANDROID_SDK_ROOT/emulator:$PATH"

# pipefail だと yes の SIGPIPE(141) でスクリプト全体が失敗する
set +o pipefail
yes | "$SDKM" --licenses >/dev/null 2>&1 || true
set -o pipefail
"$SDKM" --install \
  "platform-tools" \
  "emulator" \
  "platforms;android-35" \
  "build-tools;35.0.0" \
  "system-images;android-35;google_apis;x86_64"

if ! "$AVDM" list avd 2>/dev/null | grep -q 'Name: toludl_verify'; then
  echo no | "$AVDM" create avd \
    -n toludl_verify \
    -k "system-images;android-35;google_apis;x86_64" \
    -d pixel_6 \
    --force
fi

cat >"$ROOT/android/local.properties" <<EOF
sdk.dir=${ANDROID_SDK_ROOT}
appsflyer.dev.key=PLACEHOLDER_FOR_BUILD
EOF

cd "$ROOT/android"
chmod +x gradlew
./gradlew assembleDebug test

cat >"$ENV_FILE" <<EOF
export ANDROID_SDK_ROOT=${ANDROID_SDK_ROOT}
export ANDROID_HOME=\$ANDROID_SDK_ROOT
export PATH="\$ANDROID_SDK_ROOT/platform-tools:\$ANDROID_SDK_ROOT/emulator:\$ANDROID_SDK_ROOT/cmdline-tools/latest/bin:\$PATH"
EOF
chmod 644 "$ENV_FILE"

echo "Android cloud install OK (sdk=${ANDROID_SDK_ROOT}, avd=toludl_verify)"