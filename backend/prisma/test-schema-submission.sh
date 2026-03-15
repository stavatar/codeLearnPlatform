#!/usr/bin/env bash
source "$(dirname "$0")/test-harness.sh"

echo "=== Submission Schema Tests ==="

# --- SubmissionStatus enum ---
echo ""
echo "--- SubmissionStatus enum ---"

grep -q 'enum SubmissionStatus' "$SCHEMA" && pass "SubmissionStatus enum exists" || fail "SubmissionStatus enum exists"

# --- Submission model ---
echo ""
echo "--- Submission model ---"

grep -q 'model Submission' "$SCHEMA" && pass "Submission model exists" || fail "Submission model exists"

check_model Submission \
  'id\s+String\s+@id\s+@default\(uuid\(\)\)' 'Submission: id UUID with default' \
  'userId\s+String' 'Submission: userId String' \
  'user\s+User\s+@relation\(fields:\s*\[userId\],\s*references:\s*\[id\],\s*onDelete:\s*Cascade\)' 'Submission: user relation with onDelete Cascade' \
  'taskId\s+String' 'Submission: taskId String' \
  'task\s+Task\s+@relation\(fields:\s*\[taskId\],\s*references:\s*\[id\],\s*onDelete:\s*Cascade\)' 'Submission: task relation with onDelete Cascade' \
  'code\s+String[^?]' 'Submission: code String (required)' \
  'status\s+SubmissionStatus\s+@default\(PENDING\)' 'Submission: status SubmissionStatus @default(PENDING)' \
  'passedTests\s+Int\?' 'Submission: passedTests Int optional' \
  'totalTests\s+Int\?' 'Submission: totalTests Int optional' \
  'compilationError\s+String\?' 'Submission: compilationError String optional' \
  'testResults\s+Json\?' 'Submission: testResults Json optional' \
  'viewedReference\s+Boolean\s+@default\(false\)' 'Submission: viewedReference Boolean @default(false)' \
  'attemptNumber\s+Int[^?]' 'Submission: attemptNumber Int (required)' \
  'judge0Token\s+String\?\s+@unique' 'Submission: judge0Token String? @unique' \
  'createdAt\s+DateTime\s+@default\(now\(\)\)' 'Submission: createdAt with default now' \
  'updatedAt\s+DateTime\s+@updatedAt' 'Submission: updatedAt with @updatedAt' \
  '@@index\(\[userId,\s*taskId\]\)' 'Submission: @@index([userId, taskId])' \
  '@@index\(\[taskId\]\)' 'Submission: @@index([taskId])'

# --- User back-relation ---
echo ""
echo "--- User submissions relation ---"

check_model User \
  'submissions\s+Submission\[\]' 'User has submissions Submission[]'

# --- Task back-relation ---
echo ""
echo "--- Task submissions relation ---"

check_model Task \
  'submissions\s+Submission\[\]' 'Task has submissions Submission[]'

# --- SubmissionQueue model ---
echo ""
echo "--- SubmissionQueue model ---"

grep -q 'model SubmissionQueue' "$SCHEMA" && pass "SubmissionQueue model exists" || fail "SubmissionQueue model exists"

check_model SubmissionQueue \
  'id\s+String\s+@id\s+@default\(uuid\(\)\)' 'SubmissionQueue: id UUID with default' \
  'submissionId\s+String\s+@unique' 'SubmissionQueue: submissionId @unique' \
  'submission\s+Submission\s+@relation\(fields:\s*\[submissionId\],\s*references:\s*\[id\],\s*onDelete:\s*Cascade\)' 'SubmissionQueue: submission relation with onDelete Cascade' \
  'status\s+SubmissionStatus\s+@default\(PENDING\)' 'SubmissionQueue: status SubmissionStatus @default(PENDING)' \
  'createdAt\s+DateTime\s+@default\(now\(\)\)' 'SubmissionQueue: createdAt with default now' \
  'updatedAt\s+DateTime\s+@updatedAt' 'SubmissionQueue: updatedAt with @updatedAt' \
  '@@index\(\[status,\s*createdAt\]\)' 'SubmissionQueue: @@index([status, createdAt])'

# --- Submission back-relation to queue ---
echo ""
echo "--- Submission queue back-relation ---"

check_model Submission \
  'queue\s+SubmissionQueue\?' 'Submission has queue SubmissionQueue? back-relation'

# --- Prisma validate ---
echo ""
echo "--- Prisma validate ---"
if (cd backend && npx prisma validate) 2>&1; then
  pass "prisma validate passes"
else
  fail "prisma validate fails"
fi

print_results
