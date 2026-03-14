#!/usr/bin/env bash
set -euo pipefail

SCHEMA="backend/prisma/schema.prisma"
PASS=0; FAIL=0

pass() { PASS=$((PASS+1)); echo "  ✓ $1"; }
fail() { FAIL=$((FAIL+1)); echo "  ✗ $1"; }

# Extract model block: lines from "model Name {" to next "}"
extract_model() {
  sed -n "/^model $1 {/,/^}/p" "$SCHEMA"
}

echo "=== Prisma RefreshToken & InviteToken ATDD ==="

# --- RefreshToken ---
echo ""
echo "-- RefreshToken --"

RT_BLOCK=$(extract_model RefreshToken)

# AC1: RefreshToken model exists
[ -n "$RT_BLOCK" ] && pass "AC1: model RefreshToken defined" || fail "AC1: model RefreshToken defined"

# AC2: id UUID @default(uuid())
echo "$RT_BLOCK" | grep -qE 'id\s+String\s+@id\s+@default\(uuid\(\)\)' \
  && pass "AC2: RefreshToken.id UUID with @default(uuid())" \
  || fail "AC2: RefreshToken.id UUID with @default(uuid())"

# AC3: tokenHash String (scoped to RefreshToken block)
echo "$RT_BLOCK" | grep -qE 'tokenHash\s+String' \
  && pass "AC3: RefreshToken.tokenHash String" \
  || fail "AC3: RefreshToken.tokenHash String"

# AC4: userId FK to User
echo "$RT_BLOCK" | grep -qE 'userId\s+String' \
  && pass "AC4a: RefreshToken.userId String" \
  || fail "AC4a: RefreshToken.userId String"

# AC5: user relation with onDelete: Cascade
echo "$RT_BLOCK" | grep -qE 'user\s+User\s+@relation.*onDelete:\s*Cascade' \
  && pass "AC5: RefreshToken.user relation with onDelete: Cascade" \
  || fail "AC5: RefreshToken.user relation with onDelete: Cascade"

# AC6: expiresAt DateTime
echo "$RT_BLOCK" | grep -qE 'expiresAt\s+DateTime' \
  && pass "AC6: RefreshToken.expiresAt DateTime" \
  || fail "AC6: RefreshToken.expiresAt DateTime"

# AC7: createdAt DateTime @default(now())
echo "$RT_BLOCK" | grep -qE 'createdAt\s+DateTime\s+@default\(now\(\)\)' \
  && pass "AC7: RefreshToken.createdAt DateTime @default(now())" \
  || fail "AC7: RefreshToken.createdAt DateTime @default(now())"

# AC8: @@index on tokenHash (review finding: MEDIUM)
echo "$RT_BLOCK" | grep -qE '@@index\(\[tokenHash\]\)' \
  && pass "AC8: RefreshToken @@index([tokenHash])" \
  || fail "AC8: RefreshToken @@index([tokenHash])"

# AC9: @@index on userId (review finding: MEDIUM)
echo "$RT_BLOCK" | grep -qE '@@index\(\[userId\]\)' \
  && pass "AC9: RefreshToken @@index([userId])" \
  || fail "AC9: RefreshToken @@index([userId])"

# --- InviteToken ---
echo ""
echo "-- InviteToken --"

IT_BLOCK=$(extract_model InviteToken)

# AC10: InviteToken model exists
[ -n "$IT_BLOCK" ] && pass "AC10: model InviteToken defined" || fail "AC10: model InviteToken defined"

# AC11: id UUID @default(uuid())
echo "$IT_BLOCK" | grep -qE 'id\s+String\s+@id\s+@default\(uuid\(\)\)' \
  && pass "AC11: InviteToken.id UUID with @default(uuid())" \
  || fail "AC11: InviteToken.id UUID with @default(uuid())"

# AC12: token String @unique
echo "$IT_BLOCK" | grep -qE 'token\s+String\s+@unique' \
  && pass "AC12: InviteToken.token String @unique" \
  || fail "AC12: InviteToken.token String @unique"

# AC13: role is Role enum (scoped to InviteToken block, not file-wide)
echo "$IT_BLOCK" | grep -qE 'role\s+Role' \
  && pass "AC13: InviteToken.role Role" \
  || fail "AC13: InviteToken.role Role"

# AC14: usedById optional FK to User
echo "$IT_BLOCK" | grep -qE 'usedById\s+String\?' \
  && pass "AC14: InviteToken.usedById String?" \
  || fail "AC14: InviteToken.usedById String?"

# AC15: usedBy optional User relation
echo "$IT_BLOCK" | grep -qE 'usedBy\s+User\?' \
  && pass "AC15: InviteToken.usedBy User? relation" \
  || fail "AC15: InviteToken.usedBy User? relation"

# AC16: expiresAt DateTime
echo "$IT_BLOCK" | grep -qE 'expiresAt\s+DateTime' \
  && pass "AC16: InviteToken.expiresAt DateTime" \
  || fail "AC16: InviteToken.expiresAt DateTime"

# AC17: createdAt DateTime @default(now())
echo "$IT_BLOCK" | grep -qE 'createdAt\s+DateTime\s+@default\(now\(\)\)' \
  && pass "AC17: InviteToken.createdAt DateTime @default(now())" \
  || fail "AC17: InviteToken.createdAt DateTime @default(now())"

# --- User relation fields ---
echo ""
echo "-- User relations --"

USER_BLOCK=$(extract_model User)

# AC18: User has refreshTokens RefreshToken[]
echo "$USER_BLOCK" | grep -qE 'refreshTokens\s+RefreshToken\[\]' \
  && pass "AC18: User.refreshTokens RefreshToken[]" \
  || fail "AC18: User.refreshTokens RefreshToken[]"

# AC19: User has inviteTokens InviteToken[]
echo "$USER_BLOCK" | grep -qE 'inviteTokens\s+InviteToken\[\]' \
  && pass "AC19: User.inviteTokens InviteToken[]" \
  || fail "AC19: User.inviteTokens InviteToken[]"

# --- Prisma validate ---
echo ""
echo "-- Validation --"

cd backend && npx prisma validate 2>/dev/null && cd .. \
  && pass "AC20: prisma validate passes" \
  || { cd .. 2>/dev/null; fail "AC20: prisma validate passes"; }

echo ""
echo "=== Results: $PASS passed, $FAIL failed ==="
[ "$FAIL" -eq 0 ] && exit 0 || exit 1
