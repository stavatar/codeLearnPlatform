#!/usr/bin/env bash
set -euo pipefail

SCHEMA="backend/prisma/schema.prisma"
PASS=0
FAIL=0

pass() { echo "  PASS: $1"; PASS=$((PASS+1)); }
fail() { echo "  FAIL: $1"; FAIL=$((FAIL+1)); }

echo "=== RefreshToken & InviteToken Schema Tests ==="

# --- RefreshToken model ---
echo ""
echo "--- RefreshToken model ---"

grep -q 'model RefreshToken' "$SCHEMA" && pass "RefreshToken model exists" || fail "RefreshToken model exists"

# Fields
grep -q 'id.*String.*@id.*@default(uuid())' "$SCHEMA" && pass "RT: id UUID with default" || fail "RT: id UUID with default"
grep -q 'tokenHash.*String' "$SCHEMA" && pass "RT: tokenHash String" || fail "RT: tokenHash String"
grep -q 'userId.*String' "$SCHEMA" && pass "RT: userId String" || fail "RT: userId String"
grep -q 'expiresAt.*DateTime' "$SCHEMA" && pass "RT: expiresAt DateTime" || fail "RT: expiresAt DateTime"

# Relation and onDelete Cascade
node -e "
const fs = require('fs');
const content = fs.readFileSync('$SCHEMA', 'utf8');
// Extract RefreshToken model block
const match = content.match(/model RefreshToken\s*\{([\s\S]*?)\}/);
if (!match) { console.log('  FAIL: RT: model block extraction'); process.exit(1); }
const block = match[1];
if (/user\s+User\s+@relation\(fields:\s*\[userId\],\s*references:\s*\[id\],\s*onDelete:\s*Cascade\)/.test(block)) {
  console.log('  PASS: RT: user relation with onDelete Cascade');
} else {
  console.log('  FAIL: RT: user relation with onDelete Cascade');
  process.exit(1);
}
if (/createdAt\s+DateTime\s+@default\(now\(\)\)/.test(block)) {
  console.log('  PASS: RT: createdAt with default now');
} else {
  console.log('  FAIL: RT: createdAt with default now');
  process.exit(1);
}
"

# --- InviteToken model ---
echo ""
echo "--- InviteToken model ---"

grep -q 'model InviteToken' "$SCHEMA" && pass "IT: InviteToken model exists" || fail "IT: InviteToken model exists"
grep -q 'token.*String.*@unique' "$SCHEMA" && pass "IT: token String @unique" || fail "IT: token String @unique"
grep -q 'role.*Role' "$SCHEMA" && pass "IT: role Role" || fail "IT: role Role"

node -e "
const fs = require('fs');
const content = fs.readFileSync('$SCHEMA', 'utf8');
const match = content.match(/model InviteToken\s*\{([\s\S]*?)\}/);
if (!match) { console.log('  FAIL: IT: model block extraction'); process.exit(1); }
const block = match[1];
if (/id\s+String\s+@id\s+@default\(uuid\(\)\)/.test(block)) {
  console.log('  PASS: IT: id UUID with default');
} else {
  console.log('  FAIL: IT: id UUID with default');
  process.exit(1);
}
if (/usedById\s+String\?/.test(block)) {
  console.log('  PASS: IT: usedById optional FK');
} else {
  console.log('  FAIL: IT: usedById optional FK');
  process.exit(1);
}
if (/usedBy\s+User\?\s+@relation\(fields:\s*\[usedById\],\s*references:\s*\[id\]\)/.test(block)) {
  console.log('  PASS: IT: usedBy optional relation');
} else {
  console.log('  FAIL: IT: usedBy optional relation');
  process.exit(1);
}
if (/expiresAt\s+DateTime/.test(block)) {
  console.log('  PASS: IT: expiresAt DateTime');
} else {
  console.log('  FAIL: IT: expiresAt DateTime');
  process.exit(1);
}
if (/createdAt\s+DateTime\s+@default\(now\(\)\)/.test(block)) {
  console.log('  PASS: IT: createdAt with default now');
} else {
  console.log('  FAIL: IT: createdAt with default now');
  process.exit(1);
}
"

# --- User relation fields ---
echo ""
echo "--- User relation fields ---"

node -e "
const fs = require('fs');
const content = fs.readFileSync('$SCHEMA', 'utf8');
const match = content.match(/model User\s*\{([\s\S]*?)\}/);
if (!match) { console.log('  FAIL: User model block extraction'); process.exit(1); }
const block = match[1];
if (/refreshTokens\s+RefreshToken\[\]/.test(block)) {
  console.log('  PASS: User has refreshTokens RefreshToken[]');
} else {
  console.log('  FAIL: User has refreshTokens RefreshToken[]');
  process.exit(1);
}
if (/inviteTokens\s+InviteToken\[\]/.test(block)) {
  console.log('  PASS: User has inviteTokens InviteToken[]');
} else {
  console.log('  FAIL: User has inviteTokens InviteToken[]');
  process.exit(1);
}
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
