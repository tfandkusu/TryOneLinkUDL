#!/usr/bin/env bash
# 後方互換: 1 Issue 1 依頼に分割済み。一覧は docs/HUMAN_ISSUE_TEMPLATE.md
set -euo pipefail
ROOT="$(cd "$(dirname "$0")/.." && pwd)"
echo "Use one of:" >&2
echo "  ./scripts/gh-create-human-appsflyer-register.sh" >&2
echo "  ./scripts/gh-create-human-appsflyer-dev-key.sh" >&2
echo "  ./scripts/gh-create-human-apple-app-id.sh" >&2
echo "  ./scripts/gh-create-human-onelink-template.sh" >&2
echo "  ./scripts/gh-create-human-onelink-test-url.sh" >&2
echo "See $ROOT/docs/HUMAN_ISSUE_TEMPLATE.md" >&2
exit 1