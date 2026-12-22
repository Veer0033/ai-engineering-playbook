#!/bin/bash
# Checks block-protected-paths.sh against sample tool calls. Run: ./test-block-protected-paths.sh
# This tests the script's logic. It does not prove how Claude Code invokes hooks in your version:
# also run a real session and confirm a blocked edit is refused.

set -u
HERE="$(cd "$(dirname "$0")" && pwd)"
HOOK="$HERE/block-protected-paths.sh"
fail=0

check() { # expected_exit file_path
  local want="$1" path="$2" got
  printf '{"tool_name":"Edit","tool_input":{"file_path":"%s"}}' "$path" | "$HOOK" >/dev/null 2>&1
  got=$?
  if [ "$got" -eq "$want" ]; then
    echo "ok    exit $got  $path"
  else
    echo "FAIL  exit $got (wanted $want)  $path"
    fail=1
  fi
}

# Should be blocked (exit 2)
check 2 "/repo/.env"
check 2 "/repo/.env.production"
check 2 "/repo/app/secrets/api.txt"
check 2 "/repo/local.properties"
check 2 "/repo/release.keystore"
check 2 "/repo/.github/workflows/ci.yml"
check 2 "/repo/.claude/settings.json"
check 2 "/repo/service/src/main/resources/db/migration/V3__add_table.sql"
check 2 "/repo/package-lock.json"

# Should be allowed (exit 0)
check 0 "/repo/app/src/main/kotlin/Main.kt"
check 0 "/repo/README.md"
check 0 "/repo/docs/environment.md"
check 0 "/repo/src/envelope.kt"

# Missing field must not block
printf '{"tool_name":"Edit","tool_input":{}}' | "$HOOK" >/dev/null 2>&1 && echo "ok    exit 0  (no file_path)" || { echo "FAIL  no file_path was blocked"; fail=1; }

exit "$fail"
