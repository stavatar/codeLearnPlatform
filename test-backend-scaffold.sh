#!/usr/bin/env bash
# ATDD test script for: Scaffold backend package
set -e

cd "$(dirname "$0")"
PASS=0
FAIL=0

pass() { PASS=$((PASS+1)); echo "  PASS: $1"; }
fail() { FAIL=$((FAIL+1)); echo "  FAIL: $1"; }

echo "=== AC1: backend/package.json exists with required scripts ==="
if [ -f backend/package.json ]; then pass "backend/package.json exists"; else fail "backend/package.json missing"; fi

# Check scripts
node -e "const p=JSON.parse(require('fs').readFileSync('backend/package.json','utf8')); if(p.scripts && p.scripts.dev==='nodemon') process.exit(0); else process.exit(1)" \
  && pass "scripts.dev = nodemon" || fail "scripts.dev != nodemon"

node -e "const p=JSON.parse(require('fs').readFileSync('backend/package.json','utf8')); if(p.scripts && p.scripts.build==='tsc') process.exit(0); else process.exit(1)" \
  && pass "scripts.build = tsc" || fail "scripts.build != tsc"

node -e "const p=JSON.parse(require('fs').readFileSync('backend/package.json','utf8')); if(p.scripts && p.scripts.start==='node dist/server.js') process.exit(0); else process.exit(1)" \
  && pass "scripts.start = node dist/server.js" || fail "scripts.start != node dist/server.js"

echo ""
echo "=== AC2: Required dependencies installed ==="
DEPS="fastify @prisma/client zod pino"
DEV_DEPS="prisma typescript ts-node nodemon @types/node"

for dep in $DEPS; do
  node -e "const p=JSON.parse(require('fs').readFileSync('backend/package.json','utf8')); if(p.dependencies && p.dependencies['$dep']) process.exit(0); else process.exit(1)" \
    && pass "dep: $dep" || fail "dep: $dep missing"
done

for dep in $DEV_DEPS; do
  node -e "const p=JSON.parse(require('fs').readFileSync('backend/package.json','utf8')); if(p.devDependencies && p.devDependencies['$dep']) process.exit(0); else process.exit(1)" \
    && pass "devDep: $dep" || fail "devDep: $dep missing"
done

# Check version constraints
node -e "const p=JSON.parse(require('fs').readFileSync('backend/package.json','utf8')); const v=(p.dependencies||{}).fastify; if(v && v.startsWith('^5')) process.exit(0); else process.exit(1)" \
  && pass "fastify version ^5.x" || fail "fastify version not ^5.x"

node -e "const p=JSON.parse(require('fs').readFileSync('backend/package.json','utf8')); const v=(p.dependencies||{})['@prisma/client']; if(v && v.startsWith('^')) process.exit(0); else process.exit(1)" \
  && pass "@prisma/client has caret version" || fail "@prisma/client version issue"

echo ""
echo "=== AC3: backend/tsconfig.json ==="
if [ -f backend/tsconfig.json ]; then pass "backend/tsconfig.json exists"; else fail "backend/tsconfig.json missing"; fi

node -e "
const ts=JSON.parse(require('fs').readFileSync('backend/tsconfig.json','utf8'));
const co=ts.compilerOptions;
let ok=true;
if(co.target!=='ES2022') { console.log('    target:', co.target); ok=false; }
if(co.module!=='NodeNext') { console.log('    module:', co.module); ok=false; }
if(co.outDir!=='dist' && co.outDir!=='./dist') { console.log('    outDir:', co.outDir); ok=false; }
if(co.strict!==true) { console.log('    strict:', co.strict); ok=false; }
process.exit(ok?0:1);
" && pass "tsconfig compilerOptions correct" || fail "tsconfig compilerOptions incorrect"

echo ""
echo "=== AC4: backend/nodemon.json ==="
if [ -f backend/nodemon.json ]; then pass "backend/nodemon.json exists"; else fail "backend/nodemon.json missing"; fi

node -e "
const nm=JSON.parse(require('fs').readFileSync('backend/nodemon.json','utf8'));
let ok=true;
if(!nm.watch || !nm.watch.includes('src')) { console.log('    watch missing src'); ok=false; }
if(!nm.ext || !nm.ext.includes('ts')) { console.log('    ext missing ts'); ok=false; }
if(!nm.exec || !nm.exec.includes('ts-node')) { console.log('    exec missing ts-node'); ok=false; }
process.exit(ok?0:1);
" && pass "nodemon.json config correct" || fail "nodemon.json config incorrect"

echo ""
echo "=== AC5: pnpm install resolves ==="
pnpm install --frozen-lockfile 2>/dev/null || pnpm install
if [ $? -eq 0 ]; then pass "pnpm install succeeds"; else fail "pnpm install fails"; fi

echo ""
echo "=== AC6: backend/src directory exists ==="
if [ -d backend/src ]; then pass "backend/src/ exists"; else fail "backend/src/ missing (optional but expected)"; fi

echo ""
echo "==============================="
echo "Results: $PASS passed, $FAIL failed"
echo "==============================="
[ "$FAIL" -eq 0 ] && exit 0 || exit 1
