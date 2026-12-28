#!/usr/bin/env bash
# Human ラベル: macOS / Ubuntu のどちらで Cloud Agent を動かすか人間に確認する Issue
set -euo pipefail
ROOT="$(cd "$(dirname "$0")/.." && pwd)"
REPO="tfandkusu/TryOneLinkUDL"

if [[ -z "${GH_TOKEN:-}" ]]; then
  echo "GH_TOKEN is not set. Configure it in Cloud Agent secrets for this repository." >&2
  echo "Web: https://github.com/$REPO/issues/new?template=human_cloud_platform.yml" >&2
  echo "See docs/GITHUB_CLI.md" >&2
  exit 1
fi

export GH_TOKEN

gh issue create -R "$REPO" \
  --label Human \
  --title "Human: 検証用 Cloud Agent を macOS / Ubuntu のどちらで動かすか" \
  --body-file "$ROOT/docs/HUMAN_ISSUE_PLATFORM.md"

echo "Created. Web template: https://github.com/$REPO/issues/new?template=human_cloud_platform.yml"