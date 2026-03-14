#!/usr/bin/env bash
# ATDD tests for: Scaffold frontend package
# source: architecture.md#frontend-vite7-react-ts
set -e

PASS=0
FAIL=0

pass() { echo "  PASS: $1"; PASS=$((PASS + 1)); }
fail() { echo "  FAIL: $1"; FAIL=$((FAIL + 1)); }

echo "=== AC: Frontend scaffolded with Vite react-ts template ==="

# AC1: frontend/package.json exists and has vite as devDependency
if node -e "
const pkg = JSON.parse(require('fs').readFileSync('frontend/package.json','utf8'));
const hasVite = pkg.devDependencies && pkg.devDependencies['vite'];
if (!hasVite) process.exit(1);
"; then
  pass "frontend/package.json has vite devDependency"
else
  fail "frontend/package.json missing or no vite devDependency"
fi

# AC2: frontend/package.json has react and react-dom
if node -e "
const pkg = JSON.parse(require('fs').readFileSync('frontend/package.json','utf8'));
const deps = pkg.dependencies || {};
if (!deps['react'] || !deps['react-dom']) process.exit(1);
"; then
  pass "react and react-dom in dependencies"
else
  fail "react or react-dom missing"
fi

echo ""
echo "=== AC: Additional dependencies installed ==="

# AC3: react-router@^7
if node -e "
const pkg = JSON.parse(require('fs').readFileSync('frontend/package.json','utf8'));
const deps = pkg.dependencies || {};
const ver = deps['react-router'];
if (!ver || !ver.startsWith('^7')) process.exit(1);
"; then
  pass "react-router@^7 installed"
else
  fail "react-router@^7 not in dependencies"
fi

# AC4: @tanstack/react-query@^5
if node -e "
const pkg = JSON.parse(require('fs').readFileSync('frontend/package.json','utf8'));
const deps = pkg.dependencies || {};
const ver = deps['@tanstack/react-query'];
if (!ver || !ver.startsWith('^5')) process.exit(1);
"; then
  pass "@tanstack/react-query@^5 installed"
else
  fail "@tanstack/react-query@^5 not in dependencies"
fi

# AC5: @monaco-editor/react
if node -e "
const pkg = JSON.parse(require('fs').readFileSync('frontend/package.json','utf8'));
const deps = pkg.dependencies || {};
if (!deps['@monaco-editor/react']) process.exit(1);
"; then
  pass "@monaco-editor/react installed"
else
  fail "@monaco-editor/react not in dependencies"
fi

echo ""
echo "=== AC: tsconfig.json configured ==="

# AC6: strict mode enabled
if node -e "
const strip = s => s.replace(/\/\*[\s\S]*?\*\/|\/\/.*/g, '');
const ts = JSON.parse(strip(require('fs').readFileSync('frontend/tsconfig.json','utf8')));
const appTs = (() => {
  try { return JSON.parse(strip(require('fs').readFileSync('frontend/tsconfig.app.json','utf8'))); }
  catch(e) { return null; }
})();
const strict = (ts.compilerOptions && ts.compilerOptions.strict) ||
               (appTs && appTs.compilerOptions && appTs.compilerOptions.strict);
if (!strict) process.exit(1);
"; then
  pass "tsconfig strict mode enabled"
else
  fail "tsconfig strict mode not enabled"
fi

# AC7: paths alias configured
if node -e "
const strip = s => s.replace(/\/\*[\s\S]*?\*\/|\/\/.*/g, '');
const ts = JSON.parse(strip(require('fs').readFileSync('frontend/tsconfig.json','utf8')));
const appTs = (() => {
  try { return JSON.parse(strip(require('fs').readFileSync('frontend/tsconfig.app.json','utf8'))); }
  catch(e) { return null; }
})();
const paths = (ts.compilerOptions && ts.compilerOptions.paths) ||
              (appTs && appTs.compilerOptions && appTs.compilerOptions.paths);
if (!paths || !paths['@/*']) process.exit(1);
"; then
  pass "tsconfig paths alias @/* configured"
else
  fail "tsconfig paths alias @/* not configured"
fi

echo ""
echo "=== AC: vite.config.ts configured ==="

# AC8: vite.config.ts exists
if [ -f "frontend/vite.config.ts" ]; then
  pass "vite.config.ts exists"
else
  fail "vite.config.ts not found"
fi

# AC9: base '/' configured in vite.config.ts
if node -e "
const content = require('fs').readFileSync('frontend/vite.config.ts','utf8');
if (!content.includes(\"base: '/'\") && !content.includes('base: \"/\"') && !content.includes(\"base: '/'\")) {
  // Vite default is '/', so check if it's explicitly set or default
  // If no base is set, Vite uses '/' by default — that's acceptable
  // But let's require explicit setting per task description
  process.exit(1);
}
"; then
  pass "vite.config.ts has base '/'"
else
  fail "vite.config.ts missing explicit base '/'"
fi

# AC10: outDir 'dist' configured
if node -e "
const content = require('fs').readFileSync('frontend/vite.config.ts','utf8');
if (!content.includes(\"outDir\") || !content.includes(\"dist\")) {
  process.exit(1);
}
"; then
  pass "vite.config.ts has outDir 'dist'"
else
  fail "vite.config.ts missing outDir 'dist'"
fi

echo ""
echo "=== AC: Build verification ==="

# AC11: pnpm --filter frontend build exits 0
if pnpm --filter frontend build > /dev/null 2>&1; then
  pass "pnpm --filter frontend build exits 0"
else
  fail "pnpm --filter frontend build failed"
fi

# AC12: dist directory created after build
if [ -d "frontend/dist" ]; then
  pass "frontend/dist directory created"
else
  fail "frontend/dist directory not created after build"
fi

# AC13: index.html in dist
if [ -f "frontend/dist/index.html" ]; then
  pass "frontend/dist/index.html exists"
else
  fail "frontend/dist/index.html not found"
fi

echo ""
echo "================================"
echo "Results: $PASS passed, $FAIL failed"
[ "$FAIL" -eq 0 ] && echo "ALL TESTS PASSED" || echo "SOME TESTS FAILED"
exit $FAIL
