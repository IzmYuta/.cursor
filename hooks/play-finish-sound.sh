#!/usr/bin/env bash
set -euo pipefail

payload="$(cat || true)"
status="$(
  printf '%s' "$payload" | python3 -c 'import json, sys
try:
    data = json.loads(sys.stdin.read() or "{}")
    print(data.get("status", ""))
except Exception:
    print("")
' 2>/dev/null || true
)"

if [[ "$status" == "completed" ]]; then
  # Use CURSOR_FINISH_SOUND to override the default macOS system sound.
  afplay "${CURSOR_FINISH_SOUND:-/System/Library/Sounds/Glass.aiff}" >/dev/null 2>&1 || true
fi

exit 0
