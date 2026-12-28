#!/usr/bin/env bash
set -euo pipefail
ROOT="$(cd "$(dirname "$0")/.." && pwd)"
REPO="tfandkusu/TryOneLinkUDL"
[[ -n "${GH_TOKEN:-}" ]] || { echo "GH_TOKEN is not set." >&2; exit 1; }
export GH_TOKEN
gh issue create -R "$REPO" --label Human \
  --title "Human: Cloud Agent シークレット APPSFLYER_DEV_KEY を登録する" \
  --body-file "$ROOT/docs/HUMAN_ISSUE_APPSFLYER_DEV_KEY.md"