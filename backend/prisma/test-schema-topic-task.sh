#!/usr/bin/env bash
set -euo pipefail

SCHEMA="backend/prisma/schema.prisma"
PASS=0
FAIL=0

pass() { echo "  PASS: $1"; PASS=$((PASS+1)); }
fail() { echo "  FAIL: $1"; FAIL=$((FAIL+1)); }

echo "=== Topic & Task Schema Tests ==="

# --- Topic model ---
echo ""
echo "--- Topic model ---"

grep -q 'model Topic' "$SCHEMA" && pass "Topic model exists" || fail "Topic model exists"

node -e "
const fs = require('fs');
const content = fs.readFileSync('$SCHEMA', 'utf8');
const match = content.match(/model Topic\s*\{([\s\S]*?)\n\}/);
if (!match) { console.log('  FAIL: Topic: model block extraction'); process.exit(1); }
const block = match[1];

function check(re, msg) {
  if (re.test(block)) { console.log('  PASS: ' + msg); }
  else { console.log('  FAIL: ' + msg); process.exit(1); }
}

check(/id\s+String\s+@id\s+@default\(uuid\(\)\)/, 'Topic: id UUID with default');
check(/name\s+String/, 'Topic: name String');
check(/description\s+String\?/, 'Topic: description String optional');
check(/mentorId\s+String/, 'Topic: mentorId String');
check(/mentor\s+User\s+@relation\(fields:\s*\[mentorId\],\s*references:\s*\[id\]/, 'Topic: mentor relation');
check(/sortOrder\s+Int\s+@default\(0\)/, 'Topic: sortOrder Int @default(0)');
check(/createdAt\s+DateTime\s+@default\(now\(\)\)/, 'Topic: createdAt with default now');
check(/updatedAt\s+DateTime\s+@updatedAt/, 'Topic: updatedAt with @updatedAt');
check(/tasks\s+Task\[\]/, 'Topic: tasks Task[] relation');
"

# --- Task model ---
echo ""
echo "--- Task model ---"

grep -q 'model Task' "$SCHEMA" && pass "Task model exists" || fail "Task model exists"

node -e "
const fs = require('fs');
const content = fs.readFileSync('$SCHEMA', 'utf8');
const match = content.match(/model Task\s*\{([\s\S]*?)\n\}/);
if (!match) { console.log('  FAIL: Task: model block extraction'); process.exit(1); }
const block = match[1];

function check(re, msg) {
  if (re.test(block)) { console.log('  PASS: ' + msg); }
  else { console.log('  FAIL: ' + msg); process.exit(1); }
}

check(/id\s+String\s+@id\s+@default\(uuid\(\)\)/, 'Task: id UUID with default');
check(/title\s+String/, 'Task: title String');
check(/description\s+String[^?]/, 'Task: description String (required)');
check(/topicId\s+String/, 'Task: topicId String');
check(/topic\s+Topic\s+@relation\(fields:\s*\[topicId\],\s*references:\s*\[id\],\s*onDelete:\s*Cascade\)/, 'Task: topic relation with onDelete Cascade');
check(/type\s+TaskType/, 'Task: type TaskType');
check(/difficulty\s+Difficulty/, 'Task: difficulty Difficulty');
check(/status\s+TaskStatus\s+@default\(DRAFT\)/, 'Task: status TaskStatus @default(DRAFT)');
check(/starterCode\s+String\?/, 'Task: starterCode String optional');
check(/referenceCode\s+String\?/, 'Task: referenceCode String optional');
check(/junitTests\s+String\?/, 'Task: junitTests String optional');
check(/sortOrder\s+Int\s+@default\(0\)/, 'Task: sortOrder Int @default(0)');
check(/createdAt\s+DateTime\s+@default\(now\(\)\)/, 'Task: createdAt with default now');
check(/updatedAt\s+DateTime\s+@updatedAt/, 'Task: updatedAt with @updatedAt');
"

# --- User relation fields ---
echo ""
echo "--- User topics relation ---"

node -e "
const fs = require('fs');
const content = fs.readFileSync('$SCHEMA', 'utf8');
const match = content.match(/model User\s*\{([\s\S]*?)\n\}/);
if (!match) { console.log('  FAIL: User model block extraction'); process.exit(1); }
const block = match[1];

function check(re, msg) {
  if (re.test(block)) { console.log('  PASS: ' + msg); }
  else { console.log('  FAIL: ' + msg); process.exit(1); }
}

check(/topics\s+Topic\[\]/, 'User has topics Topic[]');
"

# --- Prisma validate ---
echo ""
echo "--- Prisma validate ---"
cd backend
if npx prisma validate 2>&1; then
  pass "prisma validate passes"
else
  fail "prisma validate fails"
fi

echo ""
echo "=== Results: $PASS passed, $FAIL failed ==="
[ "$FAIL" -eq 0 ] || exit 1
