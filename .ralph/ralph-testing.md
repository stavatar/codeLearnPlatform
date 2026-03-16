# Testing Rules

## testing: ATDD build check must capture stderr [test-frontend-scaffold.sh:152] [freq:2] [stage:review]
`pnpm build > /dev/null 2>&1` discards failure diagnostics. Pattern: `OUT=$(cmd 2>&1); if [ $? -eq 0 ]; then pass; else fail; echo "$OUT"; fi`.

## testing: config assertions — check combined key-value [test-frontend-scaffold.sh:139] [freq:2] [stage:review]
`content.includes("outDir") && content.includes("dist")` allows false positives. Always check combined: `content.includes("outDir: 'dist'")`.

## testing: YAML service block extraction — line-by-line beats regex [test-docker-compose.sh:60-73] [freq:3] [stage:execute]
Split on `\r?\n`, capture lines from `^  serviceName:` until next `^  \S`. Avoids regex pitfalls: `$` with `/m` matching EOL not EOS, `\Z` being literal Z in JS, `\r\n` vs `\n` on Windows.

## testing: service-scoped YAML checks require block extraction [test-docker-compose.sh:27] [freq:3] [stage:review]
File-wide `grep -q 'healthcheck'` passes if ANY service has it. For structural assertions tied to a specific service, extract the block first.

## testing: depends_on — verify condition value, not just key [test-docker-compose.sh:35-44] [freq:2] [stage:review]
Checking `depends_on` contains `postgres` key is insufficient — must verify `condition: service_healthy` vs `service_started`.

## testing: docker-absent fallback must fail, not pass [test-nginx-prod-compose.sh:209-219] [freq:1] [stage:review]
When `docker compose config` cannot run, replacing with a weaker check + `pass` hides unvalidated ACs. Call `fail` explicitly.

## testing: ensure .env before docker compose config [test-nginx-prod-compose.sh:155] [freq:2] [stage:execute]
`docker compose config` fails with `env file .env not found`. Test should `cp .env.example .env` before validation, clean up with `trap 'rm -f .env' EXIT`.

## testing: guard node -e with existsSync [test-ci-robots.sh:17-23] [freq:2] [stage:execute]
`node -e "fs.readFileSync(...)"` on missing file throws ENOENT with ~15 lines of stack trace noise. Guard: `if (!fs.existsSync(path)) process.exit(1);`.

## testing: YAML anchors break text-based assertions [test-docker-compose.sh:59-64] [freq:3] [stage:both]
When services use `<<: *anchor`, naive block extraction misses inherited properties. Use `docker compose config` for expanded YAML, or check anchor definition directly.
