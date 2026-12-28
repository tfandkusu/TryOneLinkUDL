#!/usr/bin/env bash
# シナリオ 3: ランチャー起動でキャンペーンコード未取得を確認（iOS Simulator）
set -euo pipefail
ROOT="$(cd "$(dirname "$0")/.." && pwd)"
IOS="$ROOT/ios"
SIM_NAME="${SIM_NAME:-iPhone 27.2}"
DERIVED="$HOME/Library/Developer/Xcode/DerivedData"

cd "$IOS"
xcodegen generate
DEVELOPER_DIR="${DEVELOPER_DIR:-/Applications/Xcode-27.2.app/Contents/Developer}"

xcodebuild -project TryOneLinkUDL.xcodeproj -scheme TryOneLinkUDL \
  -destination "platform=iOS Simulator,name=${SIM_NAME}" \
  -configuration Debug build

APP="$(find "$DERIVED" -path '*TryOneLinkUDL*/Build/Products/Debug-iphonesimulator/TryOneLinkUDL.app' -maxdepth 6 2>/dev/null | head -1)"
UDID="$(xcrun simctl list devices available | rg "${SIM_NAME// /.*}" -m1 | rg -o '[A-F0-9-]{36}' | head -1)"
[[ -n "$UDID" && -n "$APP" ]] || { echo "Simulator or .app not found" >&2; exit 1; }

xcrun simctl boot "$UDID" 2>/dev/null || true
xcrun simctl install "$UDID" "$APP"
xcrun simctl launch "$UDID" com.tfandkusu.tryonelinkudl
echo "Launched on $SIM_NAME ($UDID). Expect「キャンペーンコードは取得できませんでした」within ~2s."