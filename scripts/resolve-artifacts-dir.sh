#!/usr/bin/env bash
# Usage: ART="$( "$(dirname "$0")/resolve-artifacts-dir.sh" "$ROOT" )"
set -euo pipefail
ROOT="${1:-.}"
if [[ -n "${CURSOR_ARTIFACTS_DIR:-${ARTIFACTS_DIR:-}}" ]]; then
  printf '%s\n' "${CURSOR_ARTIFACTS_DIR:-${ARTIFACTS_DIR}}"
elif mkdir -p /opt/cursor/artifacts 2>/dev/null; then
  printf '%s\n' /opt/cursor/artifacts
else
  printf '%s\n' "$ROOT/.artifacts"
fi