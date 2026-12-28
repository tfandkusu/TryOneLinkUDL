#!/usr/bin/env bash
# Human ラベル付き AppsFlyer 設定依頼 Issue を作成する。
# 要: GH_TOKEN（issues:write）または gh のログイン状態
set -euo pipefail
ROOT="$(cd "$(dirname "$0")/.." && pwd)"
REPO="tfandkusu/TryOneLinkUDL"

if [[ -z "${GH_TOKEN:-}" ]]; then
  echo "GH_TOKEN is not set. Configure it in Cloud Agent secrets for this repository." >&2
  echo "See docs/GITHUB_CLI.md" >&2
  exit 1
fi

export GH_TOKEN

gh issue create -R "$REPO" \
  --label Human \
  --title "Human: AppsFlyer / OneLink の初期設定" \
  --body-file "$ROOT/docs/HUMAN_ISSUE_TEMPLATE.md"

echo "Created. List open issues: gh issue list -R $REPO --label Human"