#!/usr/bin/env bash
# ATDD test for monorepo setup task
# Tests acceptance criteria from architecture.md#monorepo-pnpm-workspaces
set -e

PASS=0
FAIL=0

pass() { PASS=$((PASS + 1)); echo "  PASS: $1"; }
fail() { FAIL=$((FAIL + 1)); echo "  FAIL: $1"; }

echo "=== AC1: package.json with workspaces and engines ==="

[ -f package.json ] && pass "package.json exists" || fail "package.json missing"

# Use relative path to avoid MINGW path issues
node -e "const p=JSON.parse(require('fs').readFileSync('package.json','utf8')); const w=p.workspaces||[]; if(w.includes('frontend')&&w.includes('backend')) process.exit(0); else process.exit(1)" \
  && pass "workspaces includes frontend and backend" || fail "workspaces field incorrect"

node -e "const p=JSON.parse(require('fs').readFileSync('package.json','utf8')); if(p.engines&&p.engines.node&&p.engines.node.includes('22')) process.exit(0); else process.exit(1)" \
  && pass "engines.node >= 22" || fail "engines.node missing or wrong"

node -e "const p=JSON.parse(require('fs').readFileSync('package.json','utf8')); if(p.private===true) process.exit(0); else process.exit(1)" \
  && pass "package.json is private" || fail "package.json not private"

echo ""
echo "=== AC2: pnpm-workspace.yaml ==="

[ -f pnpm-workspace.yaml ] && pass "pnpm-workspace.yaml exists" || fail "pnpm-workspace.yaml missing"

grep -q "frontend" pnpm-workspace.yaml && pass "workspace lists frontend" || fail "frontend not in pnpm-workspace.yaml"
grep -q "backend" pnpm-workspace.yaml && pass "workspace lists backend" || fail "backend not in pnpm-workspace.yaml"

echo ""
echo "=== AC3: .gitignore ==="

[ -f .gitignore ] && pass ".gitignore exists" || fail ".gitignore missing"

grep -q "node_modules" .gitignore && pass ".gitignore has node_modules" || fail ".gitignore missing node_modules"
grep -q "dist" .gitignore && pass ".gitignore has dist" || fail ".gitignore missing dist"
grep -q "\.env" .gitignore && pass ".gitignore has .env" || fail ".gitignore missing .env"
grep -q "prisma/migrations" .gitignore && pass ".gitignore has prisma migrations" || fail ".gitignore missing prisma/migrations"

echo ""
echo "=== AC4: .env.example ==="

[ -f .env.example ] && pass ".env.example exists" || fail ".env.example missing"

grep -q "DATABASE_URL" .env.example && pass ".env.example has DATABASE_URL" || fail ".env.example missing DATABASE_URL"
grep -q "JWT_SECRET" .env.example && pass ".env.example has JWT_SECRET" || fail ".env.example missing JWT_SECRET"
grep -q "JUDGE0_BASE_URL" .env.example && pass ".env.example has JUDGE0_BASE_URL" || fail ".env.example missing JUDGE0_BASE_URL"
grep -q "PORT" .env.example && pass ".env.example has PORT" || fail ".env.example missing PORT"

echo ""
echo "=== AC5: Workspace stubs exist ==="

[ -f frontend/package.json ] && pass "frontend/package.json exists" || fail "frontend/package.json missing"
[ -f backend/package.json ] && pass "backend/package.json exists" || fail "backend/package.json missing"

echo ""
echo "=== AC6: pnpm install resolves workspace links ==="

[ -f pnpm-lock.yaml ] && pass "pnpm-lock.yaml exists (install ran)" || fail "pnpm-lock.yaml missing"

echo ""
echo "=============================="
echo "Results: $PASS passed, $FAIL failed"

if [ "$FAIL" -gt 0 ]; then
  exit 1
fi
echo "All tests passed!"
