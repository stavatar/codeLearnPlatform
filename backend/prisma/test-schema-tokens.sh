#!/usr/bin/env bash
source "$(dirname "$0")/test-harness.sh"

echo "=== RefreshToken & InviteToken Schema Tests ==="

# --- RefreshToken model ---
echo ""
echo "--- RefreshToken model ---"

grep -q 'model RefreshToken' "$SCHEMA" && pass "RefreshToken model exists" || fail "RefreshToken model exists"

check_model RefreshToken \
  'id\s+String\s+@id\s+@default\(uuid\(\)\)' 'RT: id UUID with default' \
  'tokenHash\s+String' 'RT: tokenHash String' \
  'userId\s+String' 'RT: userId String' \
  'expiresAt\s+DateTime' 'RT: expiresAt DateTime' \
  'user\s+User\s+@relation\(fields:\s*\[userId\],\s*references:\s*\[id\],\s*onDelete:\s*Cascade\)' 'RT: user relation with onDelete Cascade' \
  'createdAt\s+DateTime\s+@default\(now\(\)\)' 'RT: createdAt with default now' \
  '@@index\(\[tokenHash\]\)' 'RT: @@index([tokenHash])' \
  '@@index\(\[userId\]\)' 'RT: @@index([userId])' \
  '@@index\(\[expiresAt\]\)' 'RT: @@index([expiresAt])'

# --- InviteToken model ---
echo ""
echo "--- InviteToken model ---"

grep -q 'model InviteToken' "$SCHEMA" && pass "IT: InviteToken model exists" || fail "IT: InviteToken model exists"

check_model InviteToken \
  'id\s+String\s+@id\s+@default\(uuid\(\)\)' 'IT: id UUID with default' \
  'token\s+String\s+@unique' 'IT: token String @unique' \
  'role\s+Role' 'IT: role Role' \
  'usedById\s+String\?' 'IT: usedById optional FK' \
  'usedBy\s+User\?\s+@relation\(fields:\s*\[usedById\],\s*references:\s*\[id\],\s*onDelete:\s*SetNull\)' 'IT: usedBy optional relation with onDelete SetNull' \
  'expiresAt\s+DateTime' 'IT: expiresAt DateTime' \
  'createdAt\s+DateTime\s+@default\(now\(\)\)' 'IT: createdAt with default now' \
  '@@index\(\[usedById\]\)' 'IT: @@index([usedById])' \
  '@@index\(\[expiresAt\]\)' 'IT: @@index([expiresAt])'

# --- User relation fields ---
echo ""
echo "--- User relation fields ---"

check_model User \
  'refreshTokens\s+RefreshToken\[\]' 'User has refreshTokens RefreshToken[]' \
  'inviteTokens\s+InviteToken\[\]' 'User has inviteTokens InviteToken[]'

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
