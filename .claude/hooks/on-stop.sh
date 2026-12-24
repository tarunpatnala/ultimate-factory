#!/bin/bash
# Runs scripts/check.sh when Claude wants to stop, and sends it back if a check fails.

# Only do this in a cloud session
[ "${CLAUDE_CODE_REMOTE:-}" = "true" ] || exit 0
cd "$CLAUDE_PROJECT_DIR" || exit 2

log="${TMPDIR:-/tmp}/check.log"
tries="${TMPDIR:-/tmp}/check.tries"

# Your checks pass, so Claude can stop
if bash scripts/check.sh > "$log" 2>&1 < /dev/null; then
  rm -f "$tries"
  exit 0
fi

# Still failing after three tries, so let Claude stop
echo try >> "$tries"
if [ "$(wc -l < "$tries")" -gt 3 ]; then
  rm -f "$tries"
  echo '{"systemMessage": "scripts/check.sh is still failing after three tries"}'
  exit 0
fi

# Show Claude what failed, and send it back
echo "scripts/check.sh failed:" >&2
tail -n 80 "$log" | tail -c 8000 >&2
echo "If a check is wrong or you can't reach something, don't work around it. Say what's blocking you." >&2
exit 2
