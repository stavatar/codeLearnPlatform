#!/usr/bin/env bash
set -euo pipefail

# Prevent MINGW from converting "/" arguments to "C:/Program Files/Git/"
export MSYS_NO_PATHCONV=1

PASS=0
FAIL=0

pass() { PASS=$((PASS+1)); echo "  PASS: $1"; }
fail() { FAIL=$((FAIL+1)); echo "  FAIL: $1"; }

# Trap-protected temp .env cleanup (review finding 1)
CREATED_ENV=false
cleanup_env() {
  if [ "$CREATED_ENV" = true ] && [ -f .env ]; then
    rm -f .env
  fi
}
trap cleanup_env EXIT

echo "=== ATDD: nginx.conf + docker-compose.prod.yml ==="

NGINX_CONF="docker/nginx/nginx.conf"
PROD_COMPOSE="docker-compose.prod.yml"
BASE_COMPOSE="docker-compose.yml"

# --- DRY helper: extract nginx location block (review findings 3, 4) ---
extract_nginx_block() {
  node -e "
    const fs = require('fs');
    const conf = fs.readFileSync(process.argv[1], 'utf8');
    const target = process.argv[2];
    const lines = conf.split(/\r?\n/);
    let depth = 0, inBlock = false, block = '';
    for (const line of lines) {
      if (!inBlock) {
        const m = line.match(/location\s+(\S+)\s*\{/);
        if (m && m[1] === target) { inBlock = true; depth = 1; block = line + '\n'; continue; }
      }
      if (inBlock) {
        block += line + '\n';
        for (const ch of line) { if (ch === '{') depth++; if (ch === '}') depth--; }
        if (depth <= 0) break;
      }
    }
    process.stdout.write(block);
  " "$NGINX_CONF" "$1"
}

# --- DRY helper: extract YAML service block (review findings 3, 5) ---
extract_service_block() {
  node -e "
    const fs = require('fs');
    const yml = fs.readFileSync(process.argv[1], 'utf8');
    const svc = process.argv[2];
    const lines = yml.split(/\r?\n/);
    let inSvc = false, block = '';
    const re = new RegExp('^  ' + svc + ':');
    for (const line of lines) {
      if (re.test(line)) { inSvc = true; block = line + '\n'; continue; }
      if (inSvc) {
        if (/^\s{2}\S/.test(line) && !/^\s{4}/.test(line)) break;
        block += line + '\n';
      }
    }
    process.stdout.write(block);
  " "$1" "$2"
}

# --- nginx.conf tests ---

echo ""
echo "--- AC1: nginx.conf exists ---"
if [ -f "$NGINX_CONF" ]; then
  pass "nginx.conf exists"
else
  fail "nginx.conf does not exist"
fi

echo ""
echo "--- AC2: root directive at server level (not inside location blocks) ---"
node -e "
  const fs = require('fs');
  const conf = fs.readFileSync(process.argv[1], 'utf8');
  const lines = conf.split(/\r?\n/);
  let depth = 0, inLocation = false;
  for (const line of lines) {
    if (/location\s+/.test(line) && line.includes('{')) { inLocation = true; depth = 1; continue; }
    if (inLocation) {
      for (const ch of line) { if (ch === '{') depth++; if (ch === '}') depth--; }
      if (depth <= 0) inLocation = false;
      continue;
    }
    if (/root\s+\/usr\/share\/nginx\/html/.test(line)) process.exit(0);
  }
  process.exit(1);
" "$NGINX_CONF" && pass "root /usr/share/nginx/html (server-level)" || fail "root /usr/share/nginx/html not at server level"

echo ""
echo "--- AC3: SPA fallback try_files in location / ---"
LOC_SLASH=$(extract_nginx_block "/")
if echo "$LOC_SLASH" | grep -q 'try_files.*\$uri.*\$uri/.*\/index\.html'; then
  pass "try_files SPA fallback in location /"
else
  fail "try_files SPA fallback not in location /"
fi

echo ""
echo "--- AC4: proxy_pass in location /api ---"
LOC_API=$(extract_nginx_block "/api")
if echo "$LOC_API" | grep -q 'proxy_pass.*http://backend:3000'; then
  pass "proxy_pass http://backend:3000 in location /api"
else
  fail "proxy_pass not in location /api"
fi

echo ""
echo "--- AC5: X-Real-IP header in location /api ---"
if echo "$LOC_API" | grep -q 'proxy_set_header.*X-Real-IP.*\$remote_addr'; then
  pass "X-Real-IP header in location /api"
else
  fail "X-Real-IP header not in location /api"
fi

# --- docker-compose.prod.yml tests ---

echo ""
echo "--- AC6: docker-compose.prod.yml exists ---"
if [ -f "$PROD_COMPOSE" ]; then
  pass "docker-compose.prod.yml exists"
else
  fail "docker-compose.prod.yml does not exist"
fi

NGINX_SVC=$(extract_service_block "$PROD_COMPOSE" "nginx")

echo ""
echo "--- AC7: nginx service with image nginx:alpine ---"
if echo "$NGINX_SVC" | grep -q 'image:.*nginx:alpine'; then
  pass "nginx service with nginx:alpine image"
else
  fail "nginx service or nginx:alpine image not found"
fi

echo ""
echo "--- AC8: nginx bind-mount nginx.conf ---"
if echo "$NGINX_SVC" | grep -q 'docker/nginx/nginx.conf'; then
  pass "nginx.conf bind-mount in nginx service"
else
  fail "nginx.conf bind-mount not in nginx service"
fi

echo ""
echo "--- AC9: nginx bind-mount frontend/dist ---"
if echo "$NGINX_SVC" | grep -q 'frontend/dist'; then
  pass "frontend/dist bind-mount in nginx service"
else
  fail "frontend/dist bind-mount not in nginx service"
fi

echo ""
echo "--- AC10: nginx restart: always ---"
if echo "$NGINX_SVC" | grep -q 'restart:.*always'; then
  pass "nginx restart: always"
else
  fail "nginx restart: always not found"
fi

echo ""
echo "--- AC11: nginx depends_on backend ---"
if echo "$NGINX_SVC" | grep -q 'depends_on' && echo "$NGINX_SVC" | grep -q 'backend'; then
  pass "nginx depends_on backend"
else
  fail "nginx depends_on backend not found"
fi

BACKEND_SVC=$(extract_service_block "$PROD_COMPOSE" "backend")

echo ""
echo "--- AC12: backend restart: always ---"
if echo "$BACKEND_SVC" | grep -q 'restart:.*always'; then
  pass "backend restart: always"
else
  fail "backend restart: always not found"
fi

echo ""
echo "--- AC13: backend env_file .env ---"
if echo "$BACKEND_SVC" | grep -q 'env_file' && echo "$BACKEND_SVC" | grep -q '\.env'; then
  pass "backend env_file .env"
else
  fail "backend env_file .env not found"
fi

echo ""
echo "--- AC14: docker compose config validates (overlay on base) ---"
if command -v docker &>/dev/null; then
  if [ ! -f .env ] && [ -f .env.example ]; then
    cp .env.example .env
    CREATED_ENV=true
  fi
  # Validate as overlay on base compose (review finding 2)
  if docker compose -f "$BASE_COMPOSE" -f "$PROD_COMPOSE" config > /dev/null 2>&1; then
    pass "docker compose overlay config validates"
  else
    fail "docker compose overlay config validation failed"
  fi
else
  echo "  SKIP: docker not available, checking YAML syntax only"
  node -e "
    const fs = require('fs');
    const yml = fs.readFileSync(process.argv[1], 'utf8');
    if (yml.includes('services:') && yml.includes('nginx:') && yml.includes('backend:')) {
      process.exit(0);
    } else {
      process.exit(1);
    }
  " "$PROD_COMPOSE" && pass "YAML structure valid (docker unavailable)" || fail "YAML structure invalid"
fi

echo ""
echo "--- AC15: prod compose is overlay (no standalone network definition) ---"
node -e "
  const fs = require('fs');
  const yml = fs.readFileSync(process.argv[1], 'utf8');
  const hasTopLevelNetworks = yml.split(/\r?\n/).some(l => /^networks:/.test(l));
  process.exit(hasTopLevelNetworks ? 1 : 0);
" "$PROD_COMPOSE" && pass "prod compose is overlay (no duplicate networks)" || fail "prod compose has standalone network definition"

echo ""
echo "==========================="
echo "Results: $PASS passed, $FAIL failed"
echo "==========================="

if [ "$FAIL" -gt 0 ]; then
  exit 1
fi
