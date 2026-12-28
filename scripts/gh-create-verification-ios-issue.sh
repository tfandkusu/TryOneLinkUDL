#!/usr/bin/env bash
# UDL 検証 Issue（iOS）を作成し、動画を添付する（要 GH_TOKEN）
set -euo pipefail
ROOT="$(cd "$(dirname "$0")/.." && pwd)"
REPO="tfandkusu/TryOneLinkUDL"

if [[ -z "${GH_TOKEN:-}" ]]; then
  echo "GH_TOKEN is not set." >&2
  echo "Web: https://github.com/$REPO/issues/new?template=udl_verification_ios.yml" >&2
  exit 1
fi
export GH_TOKEN

V1="${VIDEO_SCENARIO1:-}"
V2="${VIDEO_SCENARIO2:-/opt/cursor/artifacts/ios-scenario2-custom-scheme-XYZ789.mp4}"
V3="${VIDEO_SCENARIO3:-/opt/cursor/artifacts/ios-scenario3-launcher-no-code.mp4}"

BODY_FILE="$(mktemp)"
cat >"$BODY_FILE" <<EOF
## UDL 動作確認（iOS）

| シナリオ | 状態 | ファイル |
| --- | --- | --- |
| 1. Deferred（OneLink） | ${V1:+(添付)} ${V1:-未実施 — AppsFlyer / OneLink 設定後} | ${V1:-} |
| 2. Direct | $( [[ -f "$V2" ]] && echo '暫定: カスタムスキーム' || echo '未' ) | $V2 |
| 3. ランチャー | $( [[ -f "$V3" ]] && echo '済' || echo '未' ) | $V3 |

- OneLink 本番録画は \`APPSFLYER_DEV_KEY_IOS\` 設定後に更新予定
- 手順: [docs/VERIFICATION.md](./docs/VERIFICATION.md)
EOF

ARGS=(issue create -R "$REPO" --title "UDL 動作確認レポート（iOS）" --body-file "$BODY_FILE")
for f in "$V1" "$V2" "$V3"; do
  [[ -n "$f" && -f "$f" ]] && ARGS+=(--attach "$f")
done

gh "${ARGS[@]}"
rm -f "$BODY_FILE"