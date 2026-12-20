#!/usr/bin/env bash
# One command that says whether the project works.
# Used by /verify, by the Stop hook (.claude/hooks/on-stop.sh) and by CI,
# so a session, a pull request and a human all run the same checks.
#
# Rules for this file:
# - Every check exits non-zero on failure.
# - Fastest first. Keep the whole run well under 10 minutes (hook timeout).
# - Start whatever the checks need yourself; do not rely on a running dev server.
# - Write acceptance tests for a feature before the code, and add them here.

set -euo pipefail
cd "$(dirname "$0")/.."

# Add the project's checks below, for example:
# npm run lint
# npm test
# npm run build
# npx playwright test

echo "check.sh: no checks configured yet"
