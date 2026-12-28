#!/usr/bin/env bash
# UDL 検証 Issue（iOS）を作成し、動画を添付する（要 GH_TOKEN）
set -euo pipefail
ROOT="$(cd "$(dirname "$0")/.." && pwd)"
REPO="tfandkusu/TryOneLinkUDL"
ART="$("$(dirname "$0")/resolve-artifacts-dir.sh" "$ROOT")"

if [[ -z "${GH_TOKEN:-}" ]]; then
  GH_TOKEN="$(gh auth token 2>/dev/null || true)"
fi
if [[ -z "${GH_TOKEN:-}" ]]; then
  echo "GH_TOKEN is not set." >&2
  echo "Web: https://github.com/$REPO/issues/new?template=udl_verification_ios.yml" >&2
  exit 1
fi
export GH_TOKEN

V1="${VIDEO_SCENARIO1:-$ART/ios-scenario1-deferred-onelink-ABC123.mp4}"
V2="${VIDEO_SCENARIO2:-$ART/ios-scenario2-custom-scheme-XYZ789.mp4}"
V3="${VIDEO_SCENARIO3:-$ART/ios-scenario3-launcher-no-code.mp4}"

BODY_FILE="$(mktemp)"
{
  echo "## UDL 動作確認（iOS）"
  echo
  echo "| シナリオ | 状態 |"
  echo "| --- | --- |"
  if [[ -f "$V1" ]]; then echo "| 1. Deferred（OneLink） | 添付 |"; else echo "| 1. Deferred（OneLink） | 未実施 |"; fi
  if [[ -f "$V2" ]]; then echo "| 2. Direct | 添付 |"; else echo "| 2. Direct | 未 |"; fi
  if [[ -f "$V3" ]]; then echo "| 3. ランチャー | 添付 |"; else echo "| 3. ランチャー | 未 |"; fi
  echo
  echo "手順: [docs/VERIFICATION.md](https://github.com/$REPO/blob/main/docs/VERIFICATION.md)"
  echo
  for f in "$V1" "$V2" "$V3"; do
    [[ -f "$f" ]] || continue
    echo "### $(basename "$f")"
    echo
    echo "![]($f)"
    echo
  done
} >"$BODY_FILE"

ARGS=(issue create -R "$REPO" --title "UDL 動作確認レポート（iOS）" --body-file "$BODY_FILE")
for f in "$V1" "$V2" "$V3"; do
  [[ -f "$f" ]] && ARGS+=(--attach "$f")
done

gh "${ARGS[@]}"
rm -f "$BODY_FILE"