#!/usr/bin/env bash
# ATDD test for docker/judge0/judge0.conf
set -euo pipefail

PASS=0
FAIL=0
CONF="docker/judge0/judge0.conf"

pass() { ((PASS++)); echo "  PASS: $1"; }
fail() { ((FAIL++)); echo "  FAIL: $1"; }

echo "=== Judge0 Configuration Tests ==="

# AC1: File exists
echo "--- AC1: File exists ---"
[ -f "$CONF" ] && pass "judge0.conf exists" || fail "judge0.conf missing"

# AC2: Required key=value pairs
echo "--- AC2: Required values ---"
check_value() {
  local key="$1" val="$2"
  if grep -q "^${key}=${val}" "$CONF" 2>/dev/null; then
    pass "${key}=${val}"
  else
    fail "${key}=${val} not found or incorrect"
  fi
}

check_value "CPU_TIME_LIMIT" "10"
check_value "CPU_EXTRA_TIME" "1"
check_value "WALL_TIME_LIMIT" "15"
check_value "MEMORY_LIMIT" "262144"
check_value "STACK_LIMIT" "65536"
check_value "MAX_PROCESSES" "64"
check_value "MAX_FILE_SIZE" "1024"
check_value "ENABLE_PER_PROCESS_AND_THREAD_TIME_LIMIT" "false"

# AC3: Each value line has an inline comment
echo "--- AC3: Inline comments ---"
for key in CPU_TIME_LIMIT CPU_EXTRA_TIME WALL_TIME_LIMIT MEMORY_LIMIT STACK_LIMIT MAX_PROCESSES MAX_FILE_SIZE ENABLE_PER_PROCESS_AND_THREAD_TIME_LIMIT; do
  if grep -q "^${key}=.*#" "$CONF" 2>/dev/null; then
    pass "${key} has inline comment"
  else
    fail "${key} missing inline comment"
  fi
done

# AC3b: Architecture references in comments
echo "--- AC3b: Architecture references ---"
grep -q "^CPU_TIME_LIMIT=.*NFR13" "$CONF" && pass "CPU_TIME_LIMIT references NFR13" || fail "CPU_TIME_LIMIT comment missing NFR13"
grep -q "^MEMORY_LIMIT=.*NFR7" "$CONF" && pass "MEMORY_LIMIT references NFR7" || fail "MEMORY_LIMIT comment missing NFR7"
grep -q "^MAX_PROCESSES=.*NFR7" "$CONF" && pass "MAX_PROCESSES references NFR7" || fail "MAX_PROCESSES comment missing NFR7"
grep -q "^ENABLE_PER_PROCESS_AND_THREAD_TIME_LIMIT=.*NFR7" "$CONF" && pass "ENABLE_PER_PROCESS_AND_THREAD_TIME_LIMIT references NFR7" || fail "ENABLE_PER_PROCESS_AND_THREAD_TIME_LIMIT comment missing NFR7"

# Summary
echo ""
echo "=== Results: ${PASS} passed, ${FAIL} failed ==="
[ "$FAIL" -eq 0 ] && echo "ALL TESTS PASSED" || { echo "SOME TESTS FAILED"; exit 1; }
