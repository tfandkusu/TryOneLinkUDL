#!/usr/bin/env bash
# UDL 検証 Issue（Android）を作成（要 GH_TOKEN、動画パスは環境変数で指定）
set -euo pipefail
ROOT="$(cd "$(dirname "$0")/.." && pwd)"
REPO="tfandkusu/TryOneLinkUDL"
ART="$("$(dirname "$0")/resolve-artifacts-dir.sh" "$ROOT")"

if [[ -z "${GH_TOKEN:-}" ]]; then
  GH_TOKEN="$(gh auth token 2>/dev/null || true)"
fi
if [[ -z "${GH_TOKEN:-}" ]]; then
  echo "GH_TOKEN is not set." >&2
  echo "Web: https://github.com/$REPO/issues/new?template=udl_verification_android.yml" >&2
  exit 1
fi
export GH_TOKEN

V1="${VIDEO_SCENARIO1:-}"
V2="${VIDEO_SCENARIO2:-$ART/android-scenario2-custom-scheme-XYZ789.mp4}"
V3="${VIDEO_SCENARIO3:-$ART/android-scenario3-launcher-no-code.mp4}"

BODY_FILE="$(mktemp)"
cat >"$BODY_FILE" <<EOF
## UDL 動作確認（Android）

| シナリオ | 状態 |
| --- | --- |
| 1. Deferred | ${V1:+(添付)} ${V1:-未実施} |
| 2. Direct | ${V2:+(添付)} ${V2:-未実施} |
| 3. ランチャー | ${V3:+(添付)} ${V3:-未実施} |

Ubuntu/KVM で \`./scripts/record-android-scenario2-3.sh\` を実行してから更新してください。
EOF

ARGS=(issue create -R "$REPO" --title "UDL 動作確認レポート（Android）" --body-file "$BODY_FILE")
for f in "$V1" "$V2" "$V3"; do
  [[ -n "$f" && -f "$f" ]] && ARGS+=(--attach "$f")
done

gh "${ARGS[@]}"
rm -f "$BODY_FILE"