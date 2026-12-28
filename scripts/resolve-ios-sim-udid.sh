#!/usr/bin/env bash
# Prints bootable simulator UDID (stdout). Env: SIM_UDID, SIM_NAME, SIM_OS.
set -euo pipefail
if [[ -n "${SIM_UDID:-}" ]]; then
  printf '%s\n' "$SIM_UDID"
  exit 0
fi
SIM_NAME="${SIM_NAME:-iPhone 17}"
SIM_OS="${SIM_OS:-26.2}"
export SIM_NAME SIM_OS
xcrun simctl list devices available -j | python3 -c '
import json, os, sys
name = os.environ["SIM_NAME"]
want_os = os.environ.get("SIM_OS", "")
data = json.load(sys.stdin).get("devices", {})
for runtime, devices in data.items():
    if want_os and want_os.replace(".", "-") not in runtime:
        continue
    for d in devices:
        if d.get("name") == name and d.get("isAvailable"):
            print(d["udid"])
            sys.exit(0)
sys.exit(1)
'