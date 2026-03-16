---
globs: [**/*.ts, **/*.tsx, **/*.js, **/*.jsx]
---
# testing

## testing: scope assertions to target block — YAML service or Prisma model [test scripts] [freq:6] [stage:both]
File-wide `grep -q 'pattern'` false-positives when multiple models/services share field names. Extract the specific model/service block first, then assert within it. For Prisma: `content.match(/model Name\s*\{([\s\S]*?)\}/)`. For YAML: line-by-line from `^  serviceName:` to next `^  \S`.

## testing: YAML — line-by-line extraction, expand anchors before assertions [test-docker-compose.sh] [freq:6] [stage:both]
`<<: *anchor` causes naive block extraction to miss inherited properties. Use `docker compose config` for expanded YAML, or check anchor definition directly. `$` with `/m` matches EOL not EOS; `\r\n` vs `\n` on Windows.

## testing: ATDD build check must capture stderr [test-frontend-scaffold.sh] [freq:2] [stage:review]
`cmd > /dev/null 2>&1` discards failure diagnostics. Pattern: `OUT=$(cmd 2>&1); if [ $? -eq 0 ]; then pass; else fail; echo "$OUT"; fi`.

## testing: config assertions — check combined key-value [test-frontend-scaffold.sh] [freq:2] [stage:review]
`content.includes("outDir") && content.includes("dist")` allows false positives. Check combined: `content.includes("outDir: 'dist'")`.

## testing: depends_on — verify condition value, not just key [test-docker-compose.sh] [freq:2] [stage:review]
Must verify `condition: service_healthy` vs `service_started`, not just key presence.

## testing: guard node -e — existsSync + avoid set -e abort [test scripts] [freq:4] [stage:execute]
Guard with `fs.existsSync()` before `readFileSync`. `process.exit(1)` inside `set -euo pipefail` aborts shell before summary. Wrap with `|| fail "label"` to prevent propagation.

## testing: new ATDD scripts must be wired into CI in same commit [ci.yml] [freq:2] [stage:review]
Test without CI registration is invisible to automation. Each new `test-*.sh` must be added to ci.yml in the same PR/commit.

## testing: check() helper + check-model.cjs for assertion DRY [backend/prisma/] [freq:2] [stage:execute]
Define `check(re,msg)` at top of node blocks. For Prisma: `node check-model.cjs <schema> <model> 'regex1' 'label1' ...` extracts model block + runs checks. Source shared harness with `$(dirname "$0")/test-harness.sh`.

## testing: ensure .env before docker compose config [test-nginx-prod-compose.sh] [freq:2] [stage:execute]
`docker compose config` fails without `.env`. Test should `cp .env.example .env` + `trap 'rm -f .env' EXIT`.

## testing: status models — @unique lookup tokens, updatedAt, composite indexes [backend/prisma/schema.prisma] [freq:4] [stage:review]
Token fields used for lookup (judge0Token) need `@unique`. Models with status transitions need `updatedAt @updatedAt` for stuck-record detection. Query patterns like `WHERE userId=X AND taskId=Y` need `@@index([userId, taskId])`.

## testing: regex scope must match assertion target [test-docker-compose.sh] [freq:2] [stage:review]
Scoping regex to entire service block causes false positives. Extract only the target line. `\\\$` in bash-embedded JS regex never matches YAML `$` — use `includes()`.

