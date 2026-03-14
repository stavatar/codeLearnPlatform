#!/usr/bin/env bash
# ATDD test for docker-compose.yml task
# source: architecture.md#judge0-docker-bridge-network
set -euo pipefail

PASS=0
FAIL=0

pass() { PASS=$((PASS+1)); echo "  PASS: $1"; }
fail() { FAIL=$((FAIL+1)); echo "  FAIL: $1"; }

FILE="docker-compose.yml"

echo "=== docker-compose.yml ATDD Tests ==="

# AC1: File exists
echo "--- AC1: docker-compose.yml exists ---"
[ -f "$FILE" ] && pass "docker-compose.yml exists" || fail "docker-compose.yml missing"

# AC2: postgres service
echo "--- AC2: postgres service ---"
grep -q 'postgres:16-alpine' "$FILE" && pass "postgres image is postgres:16-alpine" || fail "postgres image not postgres:16-alpine"
grep -q 'POSTGRES_USER' "$FILE" && pass "POSTGRES_USER env defined" || fail "POSTGRES_USER env missing"
grep -q 'POSTGRES_PASSWORD' "$FILE" && pass "POSTGRES_PASSWORD env defined" || fail "POSTGRES_PASSWORD env missing"
grep -q 'POSTGRES_DB' "$FILE" && pass "POSTGRES_DB env defined" || fail "POSTGRES_DB env missing"
grep -q 'pgdata' "$FILE" && pass "pgdata volume referenced" || fail "pgdata volume missing"

# [HIGH] Credentials must NOT be hardcoded — must use env var interpolation (${VAR:-default})
echo "--- REVIEW: No hardcoded credentials ---"
node -e "
  const fs = require('fs');
  const yml = fs.readFileSync('$FILE','utf8');
  const pgBlock = yml.match(/^  postgres:.*?(?=^  \w|\Z)/ms);
  if (!pgBlock) { process.exit(1); }
  const envLines = pgBlock[0].match(/POSTGRES_(USER|PASSWORD|DB):\s*.+/g) || [];
  const allInterpolated = envLines.every(l => /\\$\\{/.test(l));
  process.exit(allInterpolated ? 0 : 1);
" && pass "postgres credentials use env var interpolation" || fail "postgres credentials are hardcoded"

# [MEDIUM] Healthcheck must be scoped to postgres service block
echo "--- REVIEW: Postgres healthcheck is service-scoped ---"
node -e "
  const fs = require('fs');
  const yml = fs.readFileSync('$FILE','utf8');
  const pgBlock = yml.match(/^  postgres:.*?(?=^  \w|\Z)/ms);
  if (pgBlock && pgBlock[0].includes('healthcheck') && pgBlock[0].includes('pg_isready')) {
    process.exit(0);
  } else {
    process.exit(1);
  }
" && pass "postgres healthcheck is service-scoped" || fail "postgres healthcheck not in postgres block"

# AC3: judge0-server service
echo "--- AC3: judge0-server service ---"
grep -q 'judge0-server' "$FILE" && pass "judge0-server service defined" || fail "judge0-server service missing"
grep -q 'judge0/judge0' "$FILE" && pass "judge0 image used" || fail "judge0 image missing"
grep -q 'judge0.conf:/judge0.conf' "$FILE" && pass "judge0.conf bind-mount present" || fail "judge0.conf bind-mount missing"
# judge0-server depends_on — use docker compose config (merged YAML) when available
if command -v docker &>/dev/null && docker compose -f "$FILE" config > /dev/null 2>&1; then
  node -e "
    const merged = require('child_process').execSync('docker compose -f $FILE config', {encoding:'utf8'});
    const lines = merged.split(/\r?\n/);
    let capture = false, block = '';
    for (const line of lines) {
      if (/^  judge0-server:/.test(line)) { capture = true; }
      else if (capture && /^  \S/.test(line)) { break; }
      if (capture) block += line + '\n';
    }
    if (block.includes('depends_on') && block.includes('postgres') && block.includes('redis')) {
      process.exit(0);
    } else {
      process.exit(1);
    }
  " && pass "judge0-server depends_on postgres and redis (merged config)" || fail "judge0-server depends_on missing (merged config)"
else
  # Fallback: parse source YAML with anchor resolution
  node -e "
    const fs = require('fs');
    const yml = fs.readFileSync('$FILE','utf8');
    const serverBlock = yml.match(/^  judge0-server:.*?(?=^  \w|\Z)/ms);
    const anchorBlock = yml.match(/^x-judge0-common:.*?(?=^[a-z]|\Z)/ms);
    const block = (serverBlock && serverBlock[0].includes('<<:') && anchorBlock)
      ? anchorBlock[0] : (serverBlock ? serverBlock[0] : '');
    if (block.includes('depends_on') && block.includes('postgres') && block.includes('redis')) {
      process.exit(0);
    } else {
      process.exit(1);
    }
  " && pass "judge0-server depends_on postgres and redis (source YAML)" || fail "judge0-server depends_on missing"
fi

# AC4: No judge0 host port mapping
echo "--- AC4: No judge0 host port exposed ---"
# Use node to parse YAML blocks and check for ports
node -e "
  const fs = require('fs');
  const yml = fs.readFileSync('$FILE','utf8');
  const lines = yml.split('\n');
  let inService = '';
  let hasPortsInJudge0 = false;
  for (const line of lines) {
    // Top-level service definition (2 spaces + name + colon)
    if (/^  \w/.test(line) && !/^    /.test(line)) {
      inService = line.trim().replace(':','');
    }
    if ((inService === 'judge0-server' || inService === 'judge0-worker') && /^\s+ports:/.test(line)) {
      hasPortsInJudge0 = true;
    }
  }
  process.exit(hasPortsInJudge0 ? 1 : 0);
" && pass "no judge0 ports exposed on host" || fail "judge0 services expose ports"

# AC5: judge0-worker service
echo "--- AC5: judge0-worker service ---"
grep -q 'judge0-worker' "$FILE" && pass "judge0-worker service defined" || fail "judge0-worker service missing"
grep -q './scripts/workers' "$FILE" && pass "judge0-worker command includes ./scripts/workers" || fail "judge0-worker command missing ./scripts/workers"
grep -qE 'replicas.*2|replicas: 2' "$FILE" && pass "judge0-worker replicas: 2" || fail "judge0-worker replicas not 2"

# AC6: redis service
echo "--- AC6: redis service ---"
grep -q 'redis:7-alpine' "$FILE" && pass "redis image is redis:7-alpine" || fail "redis image not redis:7-alpine"

# [MEDIUM] Redis must have healthcheck
echo "--- REVIEW: Redis healthcheck ---"
node -e "
  const fs = require('fs');
  const yml = fs.readFileSync('$FILE','utf8');
  const redisBlock = yml.match(/^  redis:.*?(?=^  \w|\Z)/ms);
  if (redisBlock && redisBlock[0].includes('healthcheck') && redisBlock[0].includes('redis-cli')) {
    process.exit(0);
  } else {
    process.exit(1);
  }
" && pass "redis has healthcheck" || fail "redis missing healthcheck"

# [MEDIUM] judge0 depends_on redis must use service_healthy (not service_started)
echo "--- REVIEW: judge0 depends_on redis with service_healthy ---"
if command -v docker &>/dev/null && docker compose -f "$FILE" config > /dev/null 2>&1; then
  node -e "
    const merged = require('child_process').execSync('docker compose -f $FILE config', {encoding:'utf8'});
    const lines = merged.split(/\r?\n/);
    let capture = false, block = '';
    for (const line of lines) {
      if (/^  judge0-server:/.test(line)) { capture = true; }
      else if (capture && /^  \S/.test(line)) { break; }
      if (capture) block += line + '\n';
    }
    const hasRedisHealthy = /redis:\s*\n\s+condition:\s*service_healthy/.test(block);
    process.exit(hasRedisHealthy ? 0 : 1);
  " && pass "judge0-server depends_on redis with service_healthy (merged config)" || fail "judge0-server depends_on redis not using service_healthy (merged config)"
else
  node -e "
    const fs = require('fs');
    const yml = fs.readFileSync('$FILE','utf8');
    const serverBlock = yml.match(/^  judge0-server:.*?(?=^  \w|\Z)/ms);
    const anchorBlock = yml.match(/^x-judge0-common:.*?(?=^[a-z]|\Z)/ms);
    const block = (serverBlock && serverBlock[0].includes('<<:') && anchorBlock)
      ? anchorBlock[0] : (serverBlock ? serverBlock[0] : '');
    const hasRedisHealthy = /redis:\s*\n\s+condition:\s*service_healthy/.test(block);
    process.exit(hasRedisHealthy ? 0 : 1);
  " && pass "judge0-server depends_on redis with service_healthy (source YAML)" || fail "judge0-server depends_on redis not using service_healthy"
fi

# AC7: backend-net bridge network
echo "--- AC7: backend-net bridge network ---"
grep -q 'backend-net' "$FILE" && pass "backend-net network defined" || fail "backend-net network missing"
grep -q 'driver: bridge' "$FILE" && pass "backend-net uses bridge driver" || fail "backend-net bridge driver missing"

# [MEDIUM] DRY — judge0 common config should use YAML anchor (x-judge0-common)
echo "--- REVIEW: DRY — judge0 YAML anchor ---"
grep -q 'x-judge0-common' "$FILE" && pass "x-judge0-common YAML anchor defined" || fail "x-judge0-common YAML anchor missing"

# [MEDIUM] Postgres healthcheck must use CMD exec form (not CMD-SHELL)
echo "--- REVIEW: Postgres healthcheck uses CMD exec form ---"
node -e "
  const fs = require('fs');
  const yml = fs.readFileSync('$FILE','utf8');
  const pgBlock = yml.match(/^  postgres:.*?(?=^  \w|\Z)/ms);
  if (!pgBlock) { process.exit(1); }
  if (pgBlock[0].includes('CMD-SHELL')) { process.exit(1); }
  if (/\[\"CMD\",\s*\"pg_isready\"/.test(pgBlock[0])) { process.exit(0); }
  process.exit(1);
" && pass "postgres healthcheck uses CMD exec form" || fail "postgres healthcheck uses CMD-SHELL (unsafe)"

# [MEDIUM] Postgres healthcheck must pass -U and -d via env vars with fallback defaults
echo "--- REVIEW: Postgres healthcheck uses env vars with fallback for -U/-d ---"
node -e "
  const fs = require('fs');
  const yml = fs.readFileSync('$FILE','utf8');
  const pgBlock = yml.match(/^  postgres:.*?(?=^  \w|\Z)/ms);
  if (!pgBlock) { process.exit(1); }
  const hc = pgBlock[0];
  // Must have -U and -d flags with env var references including fallback defaults
  const hasUserFlag = hc.includes('\${POSTGRES_USER');
  const hasDbFlag = hc.includes('\${POSTGRES_DB');
  // Must have fallback defaults (:-value) to avoid blank strings when host env is unset
  const hasUserFallback = /POSTGRES_USER:-/.test(hc) && /pg_isready/.test(hc);
  const hasDbFallback = /POSTGRES_DB:-/.test(hc) && /pg_isready/.test(hc);
  process.exit((hasUserFlag && hasDbFlag && hasUserFallback && hasDbFallback) ? 0 : 1);
" && pass "postgres healthcheck uses env vars with fallback for -U/-d" || fail "postgres healthcheck missing -U/-d env vars or fallback defaults"

# [LOW] DRY — healthcheck timings should use YAML anchor (x-healthcheck-defaults)
echo "--- REVIEW: DRY — healthcheck-defaults YAML anchor ---"
grep -q 'x-healthcheck-defaults' "$FILE" && pass "x-healthcheck-defaults YAML anchor defined" || fail "x-healthcheck-defaults YAML anchor missing"

# [LOW] Restart policy on services
echo "--- REVIEW: Restart policy ---"
node -e "
  const fs = require('fs');
  const yml = fs.readFileSync('$FILE','utf8');
  const anchorBlock = yml.match(/^x-judge0-common:.*?(?=^[a-z]|\Z)/ms);
  const services = ['postgres', 'redis', 'judge0-server', 'judge0-worker'];
  let ok = true;
  for (const svc of services) {
    const re = new RegExp('^  ' + svc.replace('-','.') + ':.*?(?=^  \\\\w|\\\\Z)', 'ms');
    const block = yml.match(re);
    if (!block) { ok = false; break; }
    const hasRestart = block[0].includes('restart:');
    const usesAnchor = block[0].includes('<<:') && anchorBlock && anchorBlock[0].includes('restart:');
    if (!hasRestart && !usesAnchor) {
      ok = false;
      break;
    }
  }
  process.exit(ok ? 0 : 1);
" && pass "all services have restart policy" || fail "some services missing restart policy"

# AC8: docker compose config validates (optional — requires docker)
echo "--- AC8: docker compose config validates ---"
if command -v docker &>/dev/null; then
  if docker compose -f "$FILE" config > /dev/null 2>&1; then
    pass "docker compose config validates"
  else
    fail "docker compose config validation failed"
  fi
else
  echo "  SKIP: docker not available, skipping config validation"
fi

echo ""
echo "=== Results: $PASS passed, $FAIL failed ==="
[ "$FAIL" -eq 0 ] && echo "ALL TESTS PASSED" || echo "SOME TESTS FAILED"
exit $FAIL
