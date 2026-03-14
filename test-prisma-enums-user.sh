#!/usr/bin/env bash
set -euo pipefail

SCHEMA="backend/prisma/schema.prisma"
PASS=0; FAIL=0

pass() { PASS=$((PASS+1)); echo "  ✓ $1"; }
fail() { FAIL=$((FAIL+1)); echo "  ✗ $1"; }

echo "=== Prisma Enums & User Model ATDD ==="

# AC1: Schema file exists
[ -f "$SCHEMA" ] && pass "AC1: schema.prisma exists" || fail "AC1: schema.prisma exists"

# AC2: enum Role with STUDENT, MENTOR
grep -qE 'enum\s+Role\s*\{' "$SCHEMA" && pass "AC2a: enum Role defined" || fail "AC2a: enum Role defined"
if grep -A5 'enum Role' "$SCHEMA" | grep -q 'STUDENT' && grep -A5 'enum Role' "$SCHEMA" | grep -q 'MENTOR'; then
  pass "AC2b: Role has STUDENT and MENTOR"
else
  fail "AC2b: Role has STUDENT and MENTOR"
fi

# AC3: enum TaskType with FROM_SCRATCH, COMPLETION, BUG_FIX
grep -qE 'enum\s+TaskType\s*\{' "$SCHEMA" && pass "AC3a: enum TaskType defined" || fail "AC3a: enum TaskType defined"
if grep -A5 'enum TaskType' "$SCHEMA" | grep -q 'FROM_SCRATCH' && \
   grep -A5 'enum TaskType' "$SCHEMA" | grep -q 'COMPLETION' && \
   grep -A5 'enum TaskType' "$SCHEMA" | grep -q 'BUG_FIX'; then
  pass "AC3b: TaskType has FROM_SCRATCH, COMPLETION, BUG_FIX"
else
  fail "AC3b: TaskType has FROM_SCRATCH, COMPLETION, BUG_FIX"
fi

# AC4: enum Difficulty with EASY, MEDIUM, HARD
grep -qE 'enum\s+Difficulty\s*\{' "$SCHEMA" && pass "AC4a: enum Difficulty defined" || fail "AC4a: enum Difficulty defined"
if grep -A5 'enum Difficulty' "$SCHEMA" | grep -q 'EASY' && \
   grep -A5 'enum Difficulty' "$SCHEMA" | grep -q 'MEDIUM' && \
   grep -A5 'enum Difficulty' "$SCHEMA" | grep -q 'HARD'; then
  pass "AC4b: Difficulty has EASY, MEDIUM, HARD"
else
  fail "AC4b: Difficulty has EASY, MEDIUM, HARD"
fi

# AC5: enum TaskStatus with all 8 values
grep -qE 'enum\s+TaskStatus\s*\{' "$SCHEMA" && pass "AC5a: enum TaskStatus defined" || fail "AC5a: enum TaskStatus defined"
TASK_STATUSES="DRAFT IMPORTED GENERATING_SOLUTION SOLUTION_READY GENERATING_TESTS TESTS_READY READY_FOR_REVIEW PUBLISHED"
ALL_FOUND=true
for s in $TASK_STATUSES; do
  if ! grep -A15 'enum TaskStatus' "$SCHEMA" | grep -q "$s"; then
    ALL_FOUND=false
    break
  fi
done
$ALL_FOUND && pass "AC5b: TaskStatus has all 8 values" || fail "AC5b: TaskStatus has all 8 values"

# AC6: enum SubmissionStatus with PENDING, PROCESSING, COMPLETED, FAILED
grep -qE 'enum\s+SubmissionStatus\s*\{' "$SCHEMA" && pass "AC6a: enum SubmissionStatus defined" || fail "AC6a: enum SubmissionStatus defined"
SUB_STATUSES="PENDING PROCESSING COMPLETED FAILED"
ALL_FOUND=true
for s in $SUB_STATUSES; do
  if ! grep -A10 'enum SubmissionStatus' "$SCHEMA" | grep -q "$s"; then
    ALL_FOUND=false
    break
  fi
done
$ALL_FOUND && pass "AC6b: SubmissionStatus has all 4 values" || fail "AC6b: SubmissionStatus has all 4 values"

# AC7: User model exists
grep -qE 'model\s+User\s*\{' "$SCHEMA" && pass "AC7: model User defined" || fail "AC7: model User defined"

# AC8: User.id is UUID with @default(uuid())
USER_BLOCK=$(sed -n '/model User/,/^}/p' "$SCHEMA")
echo "$USER_BLOCK" | grep -qE 'id\s+String\s+@id\s+@default\(uuid\(\)\)' && pass "AC8: User.id UUID with @default(uuid())" || fail "AC8: User.id UUID with @default(uuid())"

# AC9: User.email is String @unique
echo "$USER_BLOCK" | grep -qE 'email\s+String\s+@unique' && pass "AC9: User.email String @unique" || fail "AC9: User.email String @unique"

# AC10: User.passwordHash is String
echo "$USER_BLOCK" | grep -qE 'passwordHash\s+String' && pass "AC10: User.passwordHash String" || fail "AC10: User.passwordHash String"

# AC11: User.name is String
echo "$USER_BLOCK" | grep -qE 'name\s+String' && pass "AC11: User.name String" || fail "AC11: User.name String"

# AC12: User.role is Role enum
echo "$USER_BLOCK" | grep -qE 'role\s+Role' && pass "AC12: User.role Role" || fail "AC12: User.role Role"

# AC13: User.createdAt DateTime @default(now())
echo "$USER_BLOCK" | grep -q '@default(now())' && pass "AC13: User.createdAt DateTime @default(now())" || fail "AC13: User.createdAt DateTime @default(now())"

# AC14: User.updatedAt DateTime @updatedAt
echo "$USER_BLOCK" | grep -q '@updatedAt' && pass "AC14: User.updatedAt DateTime @updatedAt" || fail "AC14: User.updatedAt DateTime @updatedAt"

# AC15: prisma validate passes
cd backend && npx prisma validate 2>/dev/null && cd .. && pass "AC15: prisma validate passes" || { cd .. 2>/dev/null; fail "AC15: prisma validate passes"; }

echo ""
echo "=== Results: $PASS passed, $FAIL failed ==="
[ "$FAIL" -eq 0 ] && exit 0 || exit 1
