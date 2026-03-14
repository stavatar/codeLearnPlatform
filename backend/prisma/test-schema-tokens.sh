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

# All RefreshToken field checks scoped to model block
node -e "
const fs = require('fs');
const content = fs.readFileSync('$SCHEMA', 'utf8');
const match = content.match(/model RefreshToken\s*\{([\s\S]*?)\}/);
if (!match) { console.log('  FAIL: RT: model block extraction'); process.exit(1); }
const block = match[1];

function check(re, msg) {
  if (re.test(block)) { console.log('  PASS: ' + msg); }
  else { console.log('  FAIL: ' + msg); process.exit(1); }
}

check(/id\s+String\s+@id\s+@default\(uuid\(\)\)/, 'RT: id UUID with default');
check(/tokenHash\s+String/, 'RT: tokenHash String');
check(/userId\s+String/, 'RT: userId String');
check(/expiresAt\s+DateTime/, 'RT: expiresAt DateTime');
check(/user\s+User\s+@relation\(fields:\s*\[userId\],\s*references:\s*\[id\],\s*onDelete:\s*Cascade\)/, 'RT: user relation with onDelete Cascade');
check(/createdAt\s+DateTime\s+@default\(now\(\)\)/, 'RT: createdAt with default now');
check(/@@index\(\[tokenHash\]\)/, 'RT: @@index([tokenHash])');
check(/@@index\(\[userId\]\)/, 'RT: @@index([userId])');
check(/@@index\(\[expiresAt\]\)/, 'RT: @@index([expiresAt])');
"

# --- InviteToken model ---
echo ""
echo "--- InviteToken model ---"

grep -q 'model InviteToken' "$SCHEMA" && pass "IT: InviteToken model exists" || fail "IT: InviteToken model exists"

# All InviteToken field checks scoped to model block
node -e "
const fs = require('fs');
const content = fs.readFileSync('$SCHEMA', 'utf8');
const match = content.match(/model InviteToken\s*\{([\s\S]*?)\}/);
if (!match) { console.log('  FAIL: IT: model block extraction'); process.exit(1); }
const block = match[1];

function check(re, msg) {
  if (re.test(block)) { console.log('  PASS: ' + msg); }
  else { console.log('  FAIL: ' + msg); process.exit(1); }
}

check(/id\s+String\s+@id\s+@default\(uuid\(\)\)/, 'IT: id UUID with default');
check(/token\s+String\s+@unique/, 'IT: token String @unique');
check(/role\s+Role/, 'IT: role Role');
check(/usedById\s+String\?/, 'IT: usedById optional FK');
check(/usedBy\s+User\?\s+@relation\(fields:\s*\[usedById\],\s*references:\s*\[id\],\s*onDelete:\s*SetNull\)/, 'IT: usedBy optional relation with onDelete SetNull');
check(/expiresAt\s+DateTime/, 'IT: expiresAt DateTime');
check(/createdAt\s+DateTime\s+@default\(now\(\)\)/, 'IT: createdAt with default now');
check(/@@index\(\[usedById\]\)/, 'IT: @@index([usedById])');
check(/@@index\(\[expiresAt\]\)/, 'IT: @@index([expiresAt])');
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

function check(re, msg) {
  if (re.test(block)) { console.log('  PASS: ' + msg); }
  else { console.log('  FAIL: ' + msg); process.exit(1); }
}

check(/refreshTokens\s+RefreshToken\[\]/, 'User has refreshTokens RefreshToken[]');
check(/inviteTokens\s+InviteToken\[\]/, 'User has inviteTokens InviteToken[]');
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
