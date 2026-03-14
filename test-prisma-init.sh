#!/usr/bin/env bash
set -euo pipefail

PASS=0; FAIL=0
pass() { PASS=$((PASS+1)); echo "  PASS: $1"; }
fail() { FAIL=$((FAIL+1)); echo "  FAIL: $1"; }

cd "$(dirname "$0")"

echo "=== AC1: backend/prisma/schema.prisma exists ==="
[ -f backend/prisma/schema.prisma ] && pass "schema.prisma exists" || fail "schema.prisma missing"

echo "=== AC2: schema.prisma has datasource block with postgresql ==="
if [ -f backend/prisma/schema.prisma ]; then
  grep -q 'provider.*=.*"postgresql"' backend/prisma/schema.prisma && pass "datasource postgresql" || fail "datasource not postgresql"
else
  fail "schema.prisma missing, cannot check datasource"
fi

echo "=== AC3: schema.prisma has generator block ==="
if [ -f backend/prisma/schema.prisma ]; then
  grep -q 'generator' backend/prisma/schema.prisma && pass "generator block exists" || fail "generator block missing"
else
  fail "schema.prisma missing, cannot check generator"
fi

echo "=== AC4: backend/.env exists ==="
[ -f backend/.env ] && pass "backend/.env exists" || fail "backend/.env missing"

echo "=== AC5: backend/.env has correct DATABASE_URL ==="
if [ -f backend/.env ]; then
  grep -q 'DATABASE_URL="postgresql://codelearn:codelearn@localhost:5432/codelearn"' backend/.env && pass "DATABASE_URL correct" || fail "DATABASE_URL incorrect"
else
  fail "backend/.env missing, cannot check DATABASE_URL"
fi

echo "=== AC6: .gitignore covers .env ==="
grep -q '\.env' .gitignore && pass ".gitignore covers .env" || fail ".gitignore does not cover .env"

echo "=== AC7: prisma in devDependencies ==="
node -e "const p=JSON.parse(require('fs').readFileSync('backend/package.json','utf8')); const v=p.devDependencies?.prisma; if(v && /\^?7\./.test(v)) process.exit(0); else process.exit(1)" && pass "prisma ^7.x in devDeps" || fail "prisma not in devDeps"

echo "=== AC8: @prisma/client in dependencies ==="
node -e "const p=JSON.parse(require('fs').readFileSync('backend/package.json','utf8')); const v=p.dependencies?.['@prisma/client']; if(v && /\^?7\./.test(v)) process.exit(0); else process.exit(1)" && pass "@prisma/client ^7.x in deps" || fail "@prisma/client not in deps"

echo ""
echo "Results: $PASS passed, $FAIL failed out of $((PASS+FAIL))"
[ "$FAIL" -eq 0 ] && echo "ALL TESTS PASSED" || echo "SOME TESTS FAILED"
exit "$FAIL"
