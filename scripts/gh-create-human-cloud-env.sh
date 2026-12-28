#!/usr/bin/env bash
# Human ラベル: Cloud Agent Environment・シークレット整備の依頼 Issue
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
  --title "Human: Cloud Agent 環境とシークレットの整備" \
  --body-file "$ROOT/docs/HUMAN_ISSUE_CLOUD_ENV.md"

echo "Created. See docs/HUMAN_ISSUE_CLOUD_ENV.md"