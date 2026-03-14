#!/usr/bin/env bash
set -euo pipefail

# Prevent MINGW from converting "/" arguments to "C:/Program Files/Git/"
export MSYS_NO_PATHCONV=1

PASS=0
FAIL=0
WARN=0

pass() { PASS=$((PASS+1)); echo "  PASS: $1"; }
fail() { FAIL=$((FAIL+1)); echo "  FAIL: $1"; }
warn() { WARN=$((WARN+1)); echo "  WARN: $1"; }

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
echo "--- AC4: proxy_pass in location /api/ ---"
LOC_API=$(extract_nginx_block "/api/")
if [ -z "$LOC_API" ]; then
  # Fallback: try bare /api (pre-review state)
  LOC_API=$(extract_nginx_block "/api")
fi
if echo "$LOC_API" | grep -q 'proxy_pass.*http://backend:3000'; then
  pass "proxy_pass http://backend:3000 in location /api/"
else
  fail "proxy_pass not in location /api/"
fi

echo ""
echo "--- AC5: X-Real-IP header in location /api/ ---"
if echo "$LOC_API" | grep -q 'proxy_set_header.*X-Real-IP.*\$remote_addr'; then
  pass "X-Real-IP header in location /api/"
else
  fail "X-Real-IP header not in location /api/"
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
  warn "docker not available — validating YAML structure instead of full compose config"
  node -e "
    const fs = require('fs');
    const base = fs.readFileSync(process.argv[1], 'utf8');
    const prod = fs.readFileSync(process.argv[2], 'utf8');
    const errors = [];
    // Validate base compose has required services
    if (!base.includes('services:')) errors.push('base compose missing services:');
    if (!base.includes('postgres:')) errors.push('base compose missing postgres service');
    if (!base.includes('redis:')) errors.push('base compose missing redis service');
    // Validate prod compose has required services and keys
    if (!prod.includes('services:')) errors.push('prod compose missing services:');
    if (!prod.includes('nginx:')) errors.push('prod compose missing nginx service');
    if (!prod.includes('backend:')) errors.push('prod compose missing backend service');
    if (!prod.includes('depends_on')) errors.push('prod compose missing depends_on');
    if (!prod.includes('healthcheck')) errors.push('prod compose missing healthcheck');
    if (!prod.includes('service_healthy')) errors.push('prod compose missing service_healthy condition');
    if (errors.length > 0) { console.error(errors.join('; ')); process.exit(1); }
    process.exit(0);
  " "$BASE_COMPOSE" "$PROD_COMPOSE" && pass "YAML structure valid (docker unavailable, thorough check)" || fail "YAML structure invalid"
fi

echo ""
echo "--- REVIEW-1: SSE proxy settings in /api/ location ---"
LOC_API_SLASH=$(extract_nginx_block "/api/")
if echo "$LOC_API_SLASH" | grep -q 'proxy_buffering.*off'; then
  pass "proxy_buffering off in /api/ location"
else
  fail "proxy_buffering off not in /api/ location"
fi
if echo "$LOC_API_SLASH" | grep -q 'proxy_read_timeout'; then
  pass "proxy_read_timeout set in /api/ location"
else
  fail "proxy_read_timeout not in /api/ location"
fi
if echo "$LOC_API_SLASH" | grep -q 'proxy_http_version.*1\.1'; then
  pass "proxy_http_version 1.1 in /api/ location"
else
  fail "proxy_http_version 1.1 not in /api/ location"
fi

echo ""
echo "--- REVIEW-2: backend depends_on postgres and redis with service_healthy ---"
BACKEND_PROD_SVC=$(extract_service_block "$PROD_COMPOSE" "backend")
if echo "$BACKEND_PROD_SVC" | grep -q 'depends_on'; then
  pass "backend has depends_on"
else
  fail "backend missing depends_on"
fi
if echo "$BACKEND_PROD_SVC" | grep -q 'postgres'; then
  pass "backend depends_on includes postgres"
else
  fail "backend depends_on missing postgres"
fi
if echo "$BACKEND_PROD_SVC" | grep -q 'redis'; then
  pass "backend depends_on includes redis"
else
  fail "backend depends_on missing redis"
fi
node -e "
  const fs = require('fs');
  const yml = fs.readFileSync(process.argv[1], 'utf8');
  const lines = yml.split(/\r?\n/);
  let inBackend = false, inDeps = false, conditions = [];
  for (const line of lines) {
    if (/^  backend:/.test(line)) { inBackend = true; continue; }
    if (inBackend && /^\s{2}\S/.test(line) && !/^\s{4}/.test(line)) { inBackend = false; break; }
    if (inBackend && /depends_on/.test(line)) { inDeps = true; continue; }
    if (inBackend && inDeps && /^\s{4}\S/.test(line) && !/^\s{6}/.test(line) && !/condition/.test(line) && !/postgres/.test(line) && !/redis/.test(line)) { inDeps = false; }
    if (inBackend && inDeps && /condition:\s*service_healthy/.test(line)) conditions.push(line.trim());
  }
  process.exit(conditions.length >= 2 ? 0 : 1);
" "$PROD_COMPOSE" && pass "backend depends_on uses service_healthy conditions" || fail "backend depends_on missing service_healthy conditions"

echo ""
echo "--- REVIEW-3: nginx depends_on backend with service_healthy condition ---"
node -e "
  const fs = require('fs');
  const yml = fs.readFileSync(process.argv[1], 'utf8');
  const lines = yml.split(/\r?\n/);
  let inNginx = false, inDeps = false, foundHealthy = false;
  for (const line of lines) {
    if (/^  nginx:/.test(line)) { inNginx = true; continue; }
    if (inNginx && /^\s{2}\S/.test(line) && !/^\s{4}/.test(line)) { inNginx = false; break; }
    if (inNginx && /depends_on/.test(line)) { inDeps = true; continue; }
    if (inNginx && inDeps && /condition:\s*service_healthy/.test(line)) foundHealthy = true;
  }
  process.exit(foundHealthy ? 0 : 1);
" "$PROD_COMPOSE" && pass "nginx depends_on backend with service_healthy" || fail "nginx depends_on backend missing service_healthy condition"

echo ""
echo "--- REVIEW-3b: backend has healthcheck defined ---"
if echo "$BACKEND_PROD_SVC" | grep -q 'healthcheck'; then
  pass "backend service has healthcheck"
else
  fail "backend service missing healthcheck"
fi

echo ""
echo "--- REVIEW-5: location uses /api/ with trailing slash (not bare /api) ---"
node -e "
  const fs = require('fs');
  const conf = fs.readFileSync(process.argv[1], 'utf8');
  const hasBareApi = /location\s+\/api\s*\{/.test(conf);
  const hasSlashedApi = /location\s+\/api\/\s*\{/.test(conf);
  if (hasSlashedApi && !hasBareApi) process.exit(0);
  process.exit(1);
" "$NGINX_CONF" && pass "location /api/ uses trailing slash" || fail "location /api without trailing slash (too broad)"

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
echo "Results: $PASS passed, $FAIL failed, $WARN warnings"
echo "==========================="

if [ "$FAIL" -gt 0 ]; then
  exit 1
fi
