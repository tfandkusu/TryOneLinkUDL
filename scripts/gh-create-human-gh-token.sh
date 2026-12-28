#!/usr/bin/env bash
# Human ラベル: GH_TOKEN シークレット登録の依頼 Issue（1 Issue = 1 依頼）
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
  --title "Human: Cloud Agent シークレット GH_TOKEN を登録する" \
  --body-file "$ROOT/docs/HUMAN_ISSUE_GH_TOKEN.md"

echo "Created. See docs/HUMAN_ISSUE_GH_TOKEN.md"