#!/usr/bin/env bash
set -euo pipefail

PASS=0
FAIL=0

pass() { PASS=$((PASS+1)); echo "  PASS: $1"; }
fail() { FAIL=$((FAIL+1)); echo "  FAIL: $1"; }

echo "=== ATDD: nginx.conf + docker-compose.prod.yml ==="

# --- nginx.conf tests ---

NGINX_CONF="docker/nginx/nginx.conf"

echo ""
echo "--- AC1: nginx.conf exists ---"
if [ -f "$NGINX_CONF" ]; then
  pass "nginx.conf exists"
else
  fail "nginx.conf does not exist"
fi

echo ""
echo "--- AC2: server block with root directive ---"
if grep -q 'root\s\+/usr/share/nginx/html' "$NGINX_CONF" 2>/dev/null; then
  pass "root /usr/share/nginx/html"
else
  fail "root /usr/share/nginx/html not found"
fi

echo ""
echo "--- AC3: SPA fallback try_files ---"
if grep -q 'try_files.*\$uri.*\$uri/.*\/index\.html' "$NGINX_CONF" 2>/dev/null; then
  pass "try_files SPA fallback"
else
  fail "try_files SPA fallback not found"
fi

echo ""
echo "--- AC4: /api proxy_pass to backend:3000 ---"
if grep -q 'location.*/api' "$NGINX_CONF" 2>/dev/null && grep -q 'proxy_pass.*http://backend:3000' "$NGINX_CONF" 2>/dev/null; then
  pass "location /api with proxy_pass http://backend:3000"
else
  fail "location /api proxy_pass not found"
fi

echo ""
echo "--- AC5: X-Real-IP header ---"
if grep -q 'proxy_set_header.*X-Real-IP.*\$remote_addr' "$NGINX_CONF" 2>/dev/null; then
  pass "proxy_set_header X-Real-IP"
else
  fail "proxy_set_header X-Real-IP not found"
fi

# --- docker-compose.prod.yml tests ---

PROD_COMPOSE="docker-compose.prod.yml"

echo ""
echo "--- AC6: docker-compose.prod.yml exists ---"
if [ -f "$PROD_COMPOSE" ]; then
  pass "docker-compose.prod.yml exists"
else
  fail "docker-compose.prod.yml does not exist"
fi

echo ""
echo "--- AC7: nginx service with image nginx:alpine ---"
if grep -q 'nginx' "$PROD_COMPOSE" 2>/dev/null && grep -q 'image:.*nginx:alpine' "$PROD_COMPOSE" 2>/dev/null; then
  pass "nginx service with nginx:alpine image"
else
  fail "nginx service or nginx:alpine image not found"
fi

echo ""
echo "--- AC8: nginx bind-mount nginx.conf ---"
if grep -q 'docker/nginx/nginx.conf' "$PROD_COMPOSE" 2>/dev/null; then
  pass "nginx.conf bind-mount"
else
  fail "nginx.conf bind-mount not found"
fi

echo ""
echo "--- AC9: nginx bind-mount frontend/dist ---"
if grep -q 'frontend/dist' "$PROD_COMPOSE" 2>/dev/null; then
  pass "frontend/dist bind-mount"
else
  fail "frontend/dist bind-mount not found"
fi

echo ""
echo "--- AC10: nginx restart: always ---"
# Extract nginx service block and check restart
node -e "
const fs = require('fs');
const yml = fs.readFileSync('$PROD_COMPOSE','utf8');
const lines = yml.split(/\r?\n/);
let inNginx = false;
let nginxBlock = '';
for (const line of lines) {
  if (/^\s{2}nginx:/.test(line)) { inNginx = true; nginxBlock = line + '\n'; continue; }
  if (inNginx) {
    if (/^\s{2}\S/.test(line) && !/^\s{4}/.test(line)) break;
    nginxBlock += line + '\n';
  }
}
if (nginxBlock.includes('restart:') && nginxBlock.includes('always')) {
  process.exit(0);
} else {
  process.exit(1);
}
" && pass "nginx restart: always" || fail "nginx restart: always not found"

echo ""
echo "--- AC11: nginx depends_on backend ---"
node -e "
const fs = require('fs');
const yml = fs.readFileSync('$PROD_COMPOSE','utf8');
const lines = yml.split(/\r?\n/);
let inNginx = false;
let nginxBlock = '';
for (const line of lines) {
  if (/^\s{2}nginx:/.test(line)) { inNginx = true; nginxBlock = line + '\n'; continue; }
  if (inNginx) {
    if (/^\s{2}\S/.test(line) && !/^\s{4}/.test(line)) break;
    nginxBlock += line + '\n';
  }
}
if (nginxBlock.includes('depends_on') && nginxBlock.includes('backend')) {
  process.exit(0);
} else {
  process.exit(1);
}
" && pass "nginx depends_on backend" || fail "nginx depends_on backend not found"

echo ""
echo "--- AC12: backend service with restart: always ---"
node -e "
const fs = require('fs');
const yml = fs.readFileSync('$PROD_COMPOSE','utf8');
const lines = yml.split(/\r?\n/);
let inBackend = false;
let backendBlock = '';
for (const line of lines) {
  if (/^\s{2}backend:/.test(line)) { inBackend = true; backendBlock = line + '\n'; continue; }
  if (inBackend) {
    if (/^\s{2}\S/.test(line) && !/^\s{4}/.test(line)) break;
    backendBlock += line + '\n';
  }
}
if (backendBlock.includes('restart:') && backendBlock.includes('always')) {
  process.exit(0);
} else {
  process.exit(1);
}
" && pass "backend restart: always" || fail "backend restart: always not found"

echo ""
echo "--- AC13: backend env_file .env ---"
node -e "
const fs = require('fs');
const yml = fs.readFileSync('$PROD_COMPOSE','utf8');
const lines = yml.split(/\r?\n/);
let inBackend = false;
let backendBlock = '';
for (const line of lines) {
  if (/^\s{2}backend:/.test(line)) { inBackend = true; backendBlock = line + '\n'; continue; }
  if (inBackend) {
    if (/^\s{2}\S/.test(line) && !/^\s{4}/.test(line)) break;
    backendBlock += line + '\n';
  }
}
if (backendBlock.includes('env_file') && backendBlock.includes('.env')) {
  process.exit(0);
} else {
  process.exit(1);
}
" && pass "backend env_file .env" || fail "backend env_file .env not found"

echo ""
echo "--- AC14: docker compose config validates ---"
if command -v docker &>/dev/null; then
  # Create temporary .env from .env.example if .env doesn't exist (env_file requires it)
  CREATED_ENV=false
  if [ ! -f .env ] && [ -f .env.example ]; then
    cp .env.example .env
    CREATED_ENV=true
  fi
  if docker compose -f docker-compose.prod.yml config > /dev/null 2>&1; then
    pass "docker compose -f docker-compose.prod.yml config validates"
  else
    fail "docker compose config validation failed"
  fi
  # Clean up temporary .env
  if [ "$CREATED_ENV" = true ]; then
    rm -f .env
  fi
else
  echo "  SKIP: docker not available, checking YAML syntax only"
  # Basic YAML structure check with node
  node -e "
    const fs = require('fs');
    const yml = fs.readFileSync('$PROD_COMPOSE','utf8');
    if (yml.includes('services:') && yml.includes('nginx:') && yml.includes('backend:')) {
      process.exit(0);
    } else {
      process.exit(1);
    }
  " && pass "YAML structure valid (docker unavailable)" || fail "YAML structure invalid"
fi

echo ""
echo "==========================="
echo "Results: $PASS passed, $FAIL failed"
echo "==========================="

if [ "$FAIL" -gt 0 ]; then
  exit 1
fi
