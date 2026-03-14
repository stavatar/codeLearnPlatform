#!/usr/bin/env bash
set -euo pipefail

SCHEMA="backend/prisma/schema.prisma"
PASS=0
FAIL=0

pass() { echo "  PASS: $1"; PASS=$((PASS+1)); }
fail() { echo "  FAIL: $1"; FAIL=$((FAIL+1)); }

# Run check-model.js and aggregate results into PASS/FAIL counters
# Usage: check_model <model-name> 'regex' 'label' ...
check_model() {
  local output exit_code=0
  output=$(node "$(dirname "$0")/check-model.cjs" "$SCHEMA" "$@") || exit_code=$?
  while IFS= read -r line; do
    case "$line" in
      PASS:*) echo "  ${line}"; PASS=$((PASS+1)) ;;
      FAIL:*) echo "  ${line}"; FAIL=$((FAIL+1)) ;;
      RESULT:*) ;; # internal summary, skip
    esac
  done <<< "$output"
}

print_results() {
  echo ""
  echo "=== Results: $PASS passed, $FAIL failed ==="
  [ "$FAIL" -eq 0 ] || exit 1
}
