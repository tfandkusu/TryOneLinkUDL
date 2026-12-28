#!/usr/bin/env bash
# シナリオ 3: ランチャー起動でキャンペーンコード未取得を確認（iOS Simulator）
set -euo pipefail
ROOT="$(cd "$(dirname "$0")/.." && pwd)"
IOS="$ROOT/ios"
SIM_NAME="${SIM_NAME:-iPhone 17}"
SIM_OS="${SIM_OS:-26.2}"
DERIVED="$HOME/Library/Developer/Xcode/DerivedData"

cd "$IOS"
if command -v xcodegen >/dev/null 2>&1; then
  xcodegen generate
fi
DEVELOPER_DIR="${DEVELOPER_DIR:-$(xcode-select -p 2>/dev/null || true)}"
[[ -n "$DEVELOPER_DIR" && -d "$DEVELOPER_DIR" ]] || DEVELOPER_DIR=/Applications/Xcode.app/Contents/Developer
export DEVELOPER_DIR

xcodebuild -project TryOneLinkUDL.xcodeproj -scheme TryOneLinkUDL \
  -destination "platform=iOS Simulator,name=${SIM_NAME},OS=${SIM_OS}" \
  -configuration Debug build

APP="$(find "$DERIVED" -path '*TryOneLinkUDL*/Build/Products/Debug-iphonesimulator/TryOneLinkUDL.app' -maxdepth 6 2>/dev/null | head -1)"
UDID="$("$(dirname "$0")/resolve-ios-sim-udid.sh")"
[[ -n "$UDID" && -n "$APP" ]] || { echo "Simulator or .app not found" >&2; exit 1; }

xcrun simctl boot "$UDID" 2>/dev/null || true
xcrun simctl install "$UDID" "$APP"
xcrun simctl launch "$UDID" com.tfandkusu.toludl
echo "Launched on $SIM_NAME ($UDID). Expect「キャンペーンコードは取得できませんでした」within ~2s."