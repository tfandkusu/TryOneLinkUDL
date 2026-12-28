#!/usr/bin/env bash
set -euo pipefail
ROOT="$(cd "$(dirname "$0")/.." && pwd)"
REPO="tfandkusu/TryOneLinkUDL"
[[ -n "${GH_TOKEN:-}" ]] || { echo "GH_TOKEN is not set." >&2; exit 1; }
export GH_TOKEN
gh issue create -R "$REPO" --label Human \
  --title "Human: テスト用 OneLink URL を共有する" \
  --body-file "$ROOT/docs/HUMAN_ISSUE_ONELINK_TEST_URL.md"