#!/usr/bin/env bash
# Stop hook: the agent may only finish when scripts/check.sh passes.
#   exit 0 = stopping is allowed
#   exit 2 = stderr goes back to the agent and it keeps working
# After 3 failed attempts in a row the hook lets the session stop,
# so a check that cannot pass does not loop forever.

set -u
cd "${CLAUDE_PROJECT_DIR:-$(dirname "$0")/../..}" || exit 0

[ -f scripts/check.sh ] || exit 0

count_file=".claude/hooks/.stop-retries"

if out=$(bash scripts/check.sh 2>&1); then
  rm -f "$count_file"
  exit 0
fi

n=$(( $(cat "$count_file" 2>/dev/null || echo 0) + 1 ))

if [ "$n" -gt 3 ]; then
  rm -f "$count_file"
  echo "scripts/check.sh still fails after 3 attempts. Stopping anyway; tell the user the checks are red."
  exit 0
fi

echo "$n" > "$count_file"
{
  echo "scripts/check.sh failed (attempt $n of 3). Fix the cause, do not edit the check."
  echo "$out" | tail -n 40
} >&2
exit 2
