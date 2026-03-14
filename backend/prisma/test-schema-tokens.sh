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

// Fields
if (/id\s+String\s+@id\s+@default\(uuid\(\)\)/.test(block)) {
  console.log('  PASS: RT: id UUID with default');
} else {
  console.log('  FAIL: RT: id UUID with default');
  process.exit(1);
}
if (/tokenHash\s+String/.test(block)) {
  console.log('  PASS: RT: tokenHash String');
} else {
  console.log('  FAIL: RT: tokenHash String');
  process.exit(1);
}
if (/userId\s+String/.test(block)) {
  console.log('  PASS: RT: userId String');
} else {
  console.log('  FAIL: RT: userId String');
  process.exit(1);
}
if (/expiresAt\s+DateTime/.test(block)) {
  console.log('  PASS: RT: expiresAt DateTime');
} else {
  console.log('  FAIL: RT: expiresAt DateTime');
  process.exit(1);
}

// Relation and onDelete Cascade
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

// Indexes
if (/@@index\(\[tokenHash\]\)/.test(block)) {
  console.log('  PASS: RT: @@index([tokenHash])');
} else {
  console.log('  FAIL: RT: @@index([tokenHash])');
  process.exit(1);
}
if (/@@index\(\[userId\]\)/.test(block)) {
  console.log('  PASS: RT: @@index([userId])');
} else {
  console.log('  FAIL: RT: @@index([userId])');
  process.exit(1);
}
if (/@@index\(\[expiresAt\]\)/.test(block)) {
  console.log('  PASS: RT: @@index([expiresAt])');
} else {
  console.log('  FAIL: RT: @@index([expiresAt])');
  process.exit(1);
}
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
if (/id\s+String\s+@id\s+@default\(uuid\(\)\)/.test(block)) {
  console.log('  PASS: IT: id UUID with default');
} else {
  console.log('  FAIL: IT: id UUID with default');
  process.exit(1);
}
if (/token\s+String\s+@unique/.test(block)) {
  console.log('  PASS: IT: token String @unique');
} else {
  console.log('  FAIL: IT: token String @unique');
  process.exit(1);
}
if (/role\s+Role/.test(block)) {
  console.log('  PASS: IT: role Role');
} else {
  console.log('  FAIL: IT: role Role');
  process.exit(1);
}
if (/usedById\s+String\?/.test(block)) {
  console.log('  PASS: IT: usedById optional FK');
} else {
  console.log('  FAIL: IT: usedById optional FK');
  process.exit(1);
}
if (/usedBy\s+User\?\s+@relation\(fields:\s*\[usedById\],\s*references:\s*\[id\],\s*onDelete:\s*SetNull\)/.test(block)) {
  console.log('  PASS: IT: usedBy optional relation with onDelete SetNull');
} else {
  console.log('  FAIL: IT: usedBy optional relation with onDelete SetNull');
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

// Indexes
if (/@@index\(\[usedById\]\)/.test(block)) {
  console.log('  PASS: IT: @@index([usedById])');
} else {
  console.log('  FAIL: IT: @@index([usedById])');
  process.exit(1);
}
if (/@@index\(\[expiresAt\]\)/.test(block)) {
  console.log('  PASS: IT: @@index([expiresAt])');
} else {
  console.log('  FAIL: IT: @@index([expiresAt])');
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
