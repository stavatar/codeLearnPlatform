#!/usr/bin/env bash
source "$(dirname "$0")/test-harness.sh"

echo "=== Topic & Task Schema Tests ==="

# --- Topic model ---
echo ""
echo "--- Topic model ---"

grep -q 'model Topic' "$SCHEMA" && pass "Topic model exists" || fail "Topic model exists"

check_model Topic \
  'id\s+String\s+@id\s+@default\(uuid\(\)\)' 'Topic: id UUID with default' \
  'name\s+String[^?]' 'Topic: name String (required)' \
  'description\s+String\?' 'Topic: description String optional' \
  'mentorId\s+String' 'Topic: mentorId String' \
  'mentor\s+User\s+@relation\(fields:\s*\[mentorId\],\s*references:\s*\[id\],\s*onDelete:\s*Restrict\)' 'Topic: mentor relation with onDelete Restrict' \
  'sortOrder\s+Int\s+@default\(0\)' 'Topic: sortOrder Int @default(0)' \
  'createdAt\s+DateTime\s+@default\(now\(\)\)' 'Topic: createdAt with default now' \
  'updatedAt\s+DateTime\s+@updatedAt' 'Topic: updatedAt with @updatedAt' \
  'tasks\s+Task\[\]' 'Topic: tasks Task[] relation' \
  '@@index\(\[mentorId\]\)' 'Topic: @@index([mentorId])'

# --- Task model ---
echo ""
echo "--- Task model ---"

grep -q 'model Task' "$SCHEMA" && pass "Task model exists" || fail "Task model exists"

check_model Task \
  'id\s+String\s+@id\s+@default\(uuid\(\)\)' 'Task: id UUID with default' \
  'title\s+String[^?]' 'Task: title String (required)' \
  'description\s+String[^?]' 'Task: description String (required)' \
  'topicId\s+String' 'Task: topicId String' \
  'topic\s+Topic\s+@relation\(fields:\s*\[topicId\],\s*references:\s*\[id\],\s*onDelete:\s*Cascade\)' 'Task: topic relation with onDelete Cascade' \
  'type\s+TaskType' 'Task: type TaskType' \
  'difficulty\s+Difficulty' 'Task: difficulty Difficulty' \
  'status\s+TaskStatus\s+@default\(DRAFT\)' 'Task: status TaskStatus @default(DRAFT)' \
  'starterCode\s+String\?' 'Task: starterCode String optional' \
  'referenceCode\s+String\?' 'Task: referenceCode String optional' \
  'junitTests\s+String\?' 'Task: junitTests String optional' \
  'sortOrder\s+Int\s+@default\(0\)' 'Task: sortOrder Int @default(0)' \
  'createdAt\s+DateTime\s+@default\(now\(\)\)' 'Task: createdAt with default now' \
  'updatedAt\s+DateTime\s+@updatedAt' 'Task: updatedAt with @updatedAt' \
  '@@index\(\[topicId\]\)' 'Task: @@index([topicId])'

# --- User relation fields ---
echo ""
echo "--- User topics relation ---"

check_model User \
  'topics\s+Topic\[\]' 'User has topics Topic[]'

# --- Prisma validate ---
echo ""
echo "--- Prisma validate ---"
cd backend
if npx prisma validate 2>&1; then
  pass "prisma validate passes"
else
  fail "prisma validate fails"
fi

print_results
