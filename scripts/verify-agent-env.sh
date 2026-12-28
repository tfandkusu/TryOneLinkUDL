#!/usr/bin/env bash
# 新 Cloud Agent セッション開始時に実行し、ブロッカーを洗い出す。
set -euo pipefail

ROOT="$(cd "$(dirname "$0")/.." && pwd)"
ok=0
warn=0

check() {
  if "$@"; then
    echo "OK  $*"
    ok=$((ok + 1))
  else
    echo "NG  $*"
    warn=$((warn + 1))
  fi
}

echo "=== TryOneLinkUDL agent environment ==="

check test -n "${GH_TOKEN:-}"
check test -n "${APPSFLYER_DEV_KEY_IOS:-}"
check test -n "${APPSFLYER_DEV_KEY_ANDROID:-}"
check command -v gh >/dev/null
check command -v xcodebuild >/dev/null
check test -x "$ROOT/scripts/gh-create-human-issue.sh"
check test -f "$ROOT/docs/GITHUB_CLI.md"

if [[ -n "${GH_TOKEN:-}" ]]; then
  gh auth status >/dev/null 2>&1 && echo "OK  gh auth status" || { echo "NG  gh auth status"; warn=$((warn + 1)); }
fi

echo "---"
if [[ $warn -eq 0 ]]; then
  echo "Ready: run ./scripts/gh-create-human-issue.sh then ./scripts/apply-cloud-secrets.sh"
  exit 0
fi
echo "$warn check(s) failed. See docs/GITHUB_CLI.md and docs/CLOUD_AGENT_SECRETS.md"
if [[ -z "${GH_TOKEN:-}" ]]; then
  cat <<'EOF'
GH_TOKEN 未設定時は Web から Issue を作成できます:
  https://github.com/tfandkusu/TryOneLinkUDL/issues/new?template=human_appsflyer_setup.yml
  https://github.com/tfandkusu/TryOneLinkUDL/issues/new?template=human_android_device.yml
  https://github.com/tfandkusu/TryOneLinkUDL/issues/new?template=udl_verification_ios.yml
EOF
fi
exit 1