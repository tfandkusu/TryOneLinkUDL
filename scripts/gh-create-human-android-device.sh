#!/usr/bin/env bash
set -euo pipefail
ROOT="$(cd "$(dirname "$0")/.." && pwd)"
REPO="tfandkusu/TryOneLinkUDL"

if [[ -z "${GH_TOKEN:-}" ]]; then
  echo "GH_TOKEN is not set." >&2
  echo "Web: https://github.com/$REPO/issues/new?template=human_android_device.yml" >&2
  exit 1
fi
export GH_TOKEN

gh issue create -R "$REPO" \
  --label Human \
  --title "Human: Android 実機で UDL 検証動画を撮る準備" \
  --body-file "$ROOT/docs/HUMAN_ISSUE_ANDROID_DEVICE.md"