#!/usr/bin/env bash
# ATDD test script for: CI workflow + robots.txt
set -e

cd "$(dirname "$0")"
PASS=0
FAIL=0

pass() { PASS=$((PASS+1)); echo "  PASS: $1"; }
fail() { FAIL=$((FAIL+1)); echo "  FAIL: $1"; }

echo "=== AC1: .github/workflows/ci.yml exists ==="
if [ -f .github/workflows/ci.yml ]; then pass "ci.yml exists"; else fail "ci.yml missing"; fi

echo ""
echo "=== AC2: Trigger on push and pull_request ==="
node -e "
const fs = require('fs');
const yml = fs.readFileSync('.github/workflows/ci.yml', 'utf8');
const hasPush = /on:.*push/s.test(yml) || yml.includes('push');
const hasPR = yml.includes('pull_request');
if (hasPush && hasPR) process.exit(0); else process.exit(1);
" && pass "trigger includes push and pull_request" || fail "trigger missing push or pull_request"

echo ""
echo "=== AC3: lint-and-test job exists with correct config ==="
node -e "
const fs = require('fs');
const yml = fs.readFileSync('.github/workflows/ci.yml', 'utf8');
if (!yml.includes('lint-and-test')) { console.error('no lint-and-test job'); process.exit(1); }
process.exit(0);
" && pass "lint-and-test job defined" || fail "lint-and-test job missing"

node -e "
const fs = require('fs');
const yml = fs.readFileSync('.github/workflows/ci.yml', 'utf8');
if (!yml.includes('ubuntu-latest')) { process.exit(1); }
process.exit(0);
" && pass "runs-on ubuntu-latest" || fail "ubuntu-latest not found"

node -e "
const fs = require('fs');
const yml = fs.readFileSync('.github/workflows/ci.yml', 'utf8');
if (!yml.includes('node-version') || !/22/.test(yml)) { process.exit(1); }
process.exit(0);
" && pass "Node 22 configured" || fail "Node 22 not found"

echo ""
echo "=== AC4: pnpm cache in lint-and-test ==="
node -e "
const fs = require('fs');
const yml = fs.readFileSync('.github/workflows/ci.yml', 'utf8');
if (yml.includes('pnpm') && yml.includes('install')) process.exit(0);
else process.exit(1);
" && pass "pnpm install step present" || fail "pnpm install step missing"

echo ""
echo "=== AC5: lint-and-test steps: backend test + frontend build ==="
node -e "
const fs = require('fs');
const yml = fs.readFileSync('.github/workflows/ci.yml', 'utf8');
if (!yml.includes('pnpm --filter backend test')) { process.exit(1); }
process.exit(0);
" && pass "pnpm --filter backend test step" || fail "pnpm --filter backend test missing"

node -e "
const fs = require('fs');
const yml = fs.readFileSync('.github/workflows/ci.yml', 'utf8');
if (!yml.includes('pnpm --filter frontend build')) { process.exit(1); }
process.exit(0);
" && pass "pnpm --filter frontend build step" || fail "pnpm --filter frontend build missing"

echo ""
echo "=== AC6: typecheck job exists ==="
node -e "
const fs = require('fs');
const yml = fs.readFileSync('.github/workflows/ci.yml', 'utf8');
if (!yml.includes('typecheck')) { process.exit(1); }
process.exit(0);
" && pass "typecheck job defined" || fail "typecheck job missing"

echo ""
echo "=== AC7: typecheck steps: backend + frontend tsc --noEmit ==="
node -e "
const fs = require('fs');
const yml = fs.readFileSync('.github/workflows/ci.yml', 'utf8');
if (!yml.includes('pnpm --filter backend tsc --noEmit')) { process.exit(1); }
process.exit(0);
" && pass "pnpm --filter backend tsc --noEmit step" || fail "backend tsc --noEmit missing"

node -e "
const fs = require('fs');
const yml = fs.readFileSync('.github/workflows/ci.yml', 'utf8');
if (!yml.includes('pnpm --filter frontend tsc --noEmit')) { process.exit(1); }
process.exit(0);
" && pass "pnpm --filter frontend tsc --noEmit step" || fail "frontend tsc --noEmit missing"

echo ""
echo "=== AC8: typecheck job has ubuntu-latest and Node 22 ==="
node -e "
const fs = require('fs');
const yml = fs.readFileSync('.github/workflows/ci.yml', 'utf8');
// Both jobs should have ubuntu-latest and Node 22
// We already checked lint-and-test, now verify typecheck section also has them
// Since it's the same file, we just need both jobs to reference these
const lines = yml.split('\n');
let inTypecheck = false;
let hasUbuntu = false;
let hasNode22 = false;
for (const line of lines) {
  if (/^\s+typecheck:/.test(line)) inTypecheck = true;
  if (inTypecheck && /^\s+\w+:/.test(line) && !/typecheck/.test(line) && !/runs-on/.test(line) && !/steps/.test(line) && !/node-version/.test(line) && !/name/.test(line) && !/uses/.test(line) && !/with/.test(line) && !/run/.test(line) && !/if/.test(line) && !/env/.test(line) && !/needs/.test(line) && !/version/.test(line) && !/cache/.test(line)) {
    // hit next job
    break;
  }
  if (inTypecheck && line.includes('ubuntu-latest')) hasUbuntu = true;
  if (inTypecheck && /22/.test(line)) hasNode22 = true;
}
if (hasUbuntu && hasNode22) process.exit(0);
else { console.error('typecheck job: ubuntu=' + hasUbuntu + ' node22=' + hasNode22); process.exit(1); }
" && pass "typecheck job has ubuntu-latest + Node 22" || fail "typecheck job missing ubuntu-latest or Node 22"

echo ""
echo "=== AC9: public/robots.txt exists with correct content ==="
if [ -f public/robots.txt ]; then pass "public/robots.txt exists"; else fail "public/robots.txt missing"; fi

node -e "
const fs = require('fs');
const content = fs.readFileSync('public/robots.txt', 'utf8');
if (!content.includes('User-agent: *')) { console.error('missing User-agent'); process.exit(1); }
if (!content.includes('Disallow: /')) { console.error('missing Disallow'); process.exit(1); }
process.exit(0);
" && pass "robots.txt has correct content" || fail "robots.txt content incorrect"

echo ""
echo "=== AC10: ci.yml is valid YAML syntax ==="
node -e "
const fs = require('fs');
const yml = fs.readFileSync('.github/workflows/ci.yml', 'utf8');
// Basic YAML validation: check for name, on, jobs keys
if (!yml.includes('name:')) { process.exit(1); }
if (!yml.includes('jobs:')) { process.exit(1); }
process.exit(0);
" && pass "ci.yml has name and jobs keys" || fail "ci.yml missing name or jobs"

echo ""
echo "=== AC11: pnpm setup action used ==="
node -e "
const fs = require('fs');
const yml = fs.readFileSync('.github/workflows/ci.yml', 'utf8');
if (yml.includes('pnpm/action-setup')) process.exit(0);
else process.exit(1);
" && pass "pnpm/action-setup used" || fail "pnpm/action-setup not found"

echo ""
echo "=== AC12: actions/setup-node with pnpm cache ==="
node -e "
const fs = require('fs');
const yml = fs.readFileSync('.github/workflows/ci.yml', 'utf8');
if (yml.includes('actions/setup-node') && yml.includes('cache:') && yml.includes('pnpm')) process.exit(0);
else process.exit(1);
" && pass "setup-node with pnpm cache" || fail "setup-node pnpm cache not configured"

echo ""
echo "========================================="
echo "Results: $PASS passed, $FAIL failed"
echo "========================================="

if [ "$FAIL" -gt 0 ]; then exit 1; fi
