#!/usr/bin/env bash
# シナリオ 2（カスタムスキーム Direct）と 3（ランチャー）をシミュレータで録画する。
# OneLink 本番 UDL は APPSFLYER_DEV_KEY 設定後に別途シナリオ 1–2 を録画すること。
set -euo pipefail
ROOT="$(cd "$(dirname "$0")/.." && pwd)"
ART="$("$(dirname "$0")/resolve-artifacts-dir.sh" "$ROOT")"
mkdir -p "$ART"
SIM_NAME="${SIM_NAME:-iPhone 17}"
SIM_OS="${SIM_OS:-26.2}"
CODE="${CAMPAIGN_CODE:-XYZ789}"
BUNDLE="com.tfandkusu.toludl"
DEVELOPER_DIR="${DEVELOPER_DIR:-$(xcode-select -p 2>/dev/null || true)}"
if [[ -z "$DEVELOPER_DIR" || ! -d "$DEVELOPER_DIR" ]]; then
  DEVELOPER_DIR=/Applications/Xcode.app/Contents/Developer
fi
export DEVELOPER_DIR

mkdir -p "$ART"
"$ROOT/scripts/verify-ios-scenario3-launcher.sh" >/dev/null

UDID="$("$(dirname "$0")/resolve-ios-sim-udid.sh")"
[[ -n "$UDID" ]] || { echo "Simulator not found: $SIM_NAME" >&2; exit 1; }

# 「Open in TryOneLinkUDL?」を許可（DeviceHub / axe）
accept_open_in_app_dialog() {
  local udid="$1"
  sleep 0.5
  if axe describe-ui --udid "$udid" 2>/dev/null | rg -q 'Open in'; then
  axe tap --label Open --udid "$udid" 2>/dev/null || true
    sleep 0.4
  axe describe-ui --udid "$udid" 2>/dev/null | rg -q 'Open in' && axe tap --label Open --udid "$udid" 2>/dev/null || true
  fi
}

open_custom_scheme() {
  xcrun simctl openurl "$UDID" "toludl://open?campaign_code=${CODE}"
  accept_open_in_app_dialog "$UDID"
}

wait_for_ui() {
  local needle="$1"
  local attempts="${2:-40}"
  if ! command -v axe >/dev/null 2>&1; then
    sleep 3
    return 0
  fi
  local i
  for ((i = 0; i < attempts; i++)); do
    if axe describe-ui --udid "$UDID" 2>/dev/null | rg -Fq "$needle"; then
      return 0
    fi
    sleep 0.25
  done
  echo "Timed out waiting for UI: $needle (continuing recording)" >&2
  return 0
}

record_sim() {
  local out="$1"
  local wait_after="${2:-5}"
  shift 2
  local -a cmd=("$@")
  local pid
  xcrun simctl io "$UDID" recordVideo --codec=h264 --force "$out" &
  pid=$!
  sleep 0.8
  if [[ ${#cmd[@]} -gt 0 && "${cmd[0]}" != "true" ]]; then
    "${cmd[@]}"
  fi
  sleep "$wait_after"
  kill -INT "$pid" 2>/dev/null || true
  wait "$pid" 2>/dev/null || true
  echo "Wrote $out"
}

# 初回 openurl の確認ダイアログを録画外で消化
xcrun simctl terminate "$UDID" "$BUNDLE" 2>/dev/null || true
open_custom_scheme
sleep 3
xcrun simctl terminate "$UDID" "$BUNDLE" 2>/dev/null || true
sleep 1

OUT2="$ART/ios-scenario2-custom-scheme-${CODE}.mp4"
xcrun simctl terminate "$UDID" "$BUNDLE" 2>/dev/null || true
open_custom_scheme
wait_for_ui "$CODE"
record_sim "$OUT2" 6 true

OUT3="$ART/ios-scenario3-launcher-no-code.mp4"
xcrun simctl terminate "$UDID" "$BUNDLE" 2>/dev/null || true
sleep 1
xcrun simctl launch "$UDID" "$BUNDLE" >/dev/null
wait_for_ui "キャンペーンコードは取得できませんでした"
record_sim "$OUT3" 6 true

echo "Done. Attach to verification Issue when GH_TOKEN is available."