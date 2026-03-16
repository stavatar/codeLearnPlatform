## CATEGORY: cli
## cli: commit immediately after green tests [all tasks] [freq:15] [stage:execute] ANCHOR
VIOLATION: Chain `bash test.sh && git add files && git commit -m "msg"`. Never separate into individual tool calls. Commit is the only durable output. Review-fix sessions have identical urgency — apply fixes, test, commit in one sequence.

## cli: skip reads for pre-existing deliverables [all tasks] [freq:8] [stage:execute]
VIOLATION: When state is known, go straight to: mkdir → Write → test && commit. Do not re-read files before implementation.

## cli: git log early-exit + check orphaned changes [sprint-tasks.md] [freq:8] [stage:execute]
First action in every session: `git log --grep='task:ID'`. If commit exists AND `git diff -- <task-files>` is clean, exit immediately. If commit exists BUT task files are dirty, those are orphaned review fixes — run tests, commit them. Also parse `gitStatus:` from session prompt (zero-cost context).

## cli: parallel Write for independent files [config files] [freq:2] [stage:execute]
Create independent files in single parallel batch (e.g., ci.yml + robots.txt, or package.json + .gitignore + .env.example).

## cli: MINGW pwd vs Node.js path mismatch [test scripts] [freq:3] [stage:execute]
Bash `pwd` returns `/d/...`, Node expects `D:\...`. Use `process.cwd()`/`__dirname` inside node, or `cygpath -w`.

## cli: Write tool requires Read before overwrite [general] [freq:2] [stage:execute]
Write tool rejects overwrites of unread files. Always Read first before Write to existing files.

## cli: prioritize high-value minimal changes before refactoring [general] [freq:2] [stage:execute]
When budget is limited, apply schema/config fixes (3 line edits) → validate → commit FIRST. DRY refactoring is lower-risk follow-up.

## CATEGORY: testing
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

## CATEGORY: errors
## errors: git add — never suppress with 2>/dev/null [general] [freq:2] [stage:execute]
`git add file1 nonexistent 2>/dev/null` may silently skip ALL files. Never suppress; list only existing files; chain with `&&`.

## errors: Fastify signal handlers — before listen, idempotent, try/catch [backend/src/server.ts] [freq:3] [stage:review]
Register SIGTERM/SIGINT BEFORE `app.listen()`. Add `shuttingDown` guard for idempotency. Wrap `app.close()` in try/catch. Use async IIFE, not `.then().catch()`.

## errors: Number(process.env.PORT) silently produces NaN [backend/src/server.ts] [freq:1] [stage:review]
`Number("abc")` → NaN → random port. Validate: `Number.isInteger(port) && port >= 1 && port <= 65535`, exit(1) on invalid.

## errors: CMD exec form resolves vars from host, not container [docker-compose.yml] [freq:2] [stage:review]
CMD-SHELL resolves `$VAR` inside container. CMD exec form resolves at compose-time from HOST. Preserve `:-default` fallbacks.

## errors: JS regex \Z is literal Z, not end-of-string [test scripts] [freq:2] [stage:execute]
Unlike Ruby/Python, JavaScript `\Z` matches literal character Z. Use `$` (without `/m`) or string length check.

## errors: .cjs extension for CommonJS in ESM package [backend/] [freq:1] [stage:execute]
Backend has `"type": "module"`. Any `.js` file is ESM — `require()` fails. Use `.cjs` for CommonJS utility scripts.

## CATEGORY: security
## security: @fastify/cors — explicit origin, validate with URL constructor [backend/src/app.ts] [freq:3] [stage:review]
`origin: "*"` breaks with `credentials: true`. Pass explicit origin from env. Validate with `new URL(value)` at startup — `*` throws.

## security: Judge0 PER_PROCESS_TIME_LIMIT=false — document compensating control [docker/judge0/judge0.conf] [freq:1] [stage:review]
Child processes from `Runtime.exec()` bypass CPU_TIME_LIMIT. Document MAX_PROCESSES as compensating control. Avoid comments claiming "prevents bypass".

## CATEGORY: architecture
## architecture: Vite+TS path alias — use vite-tsconfig-paths [frontend/] [freq:1] [stage:execute]
TypeScript resolves `@/*` via tsconfig; Vite via resolve.alias. `vite-tsconfig-paths` plugin reads tsconfig automatically, eliminating duplication.

## architecture: nginx SSE proxy — buffering off + extended timeout [docker/nginx/nginx.conf] [freq:1] [stage:review]
SSE is long-lived. Set `proxy_read_timeout 300s;` and `proxy_buffering off;` in SSE location blocks. Default 60s kills connections.

## architecture: prod compose overlay — explicit depends_on with service_healthy [docker-compose.prod.yml] [freq:1] [stage:review]
Overlay services don't inherit depends_on from base. Use `condition: service_healthy`, not `service_started`.

## architecture: YAML anchors for DRY + include start_period [docker-compose.yml] [freq:2] [stage:review]
Extract shared config to `x-name: &anchor`, merge with `<<: *anchor`. Include `start_period` — Docker defaults to 0s, causing false unhealthy.

## architecture: compose credentials via .env substitution, never literals [docker-compose.yml] [freq:2] [stage:review]
Use `${POSTGRES_PASSWORD}` substitution. Literals embed credentials in git history. `.env.example` for structure, `.env` (gitignored) for secrets.

## architecture: Prisma FK — explicit @@index + explicit onDelete [backend/prisma/schema.prisma] [freq:2] [stage:review]
PostgreSQL does not auto-index FK columns. Add `@@index([fkField])` for high-frequency lookups. Optional nullable FKs default to `SetNull` — always declare `onDelete` explicitly for self-documenting behavior.

## architecture: frontend tsc -b --noEmit for project references [frontend/tsconfig.json] [freq:1] [stage:execute]
`tsconfig.json` with `"files": []` + references — plain `tsc --noEmit` finds no files. Need `tsc -b --noEmit`.

## CATEGORY: misc
## misc: stuck-loop canonical — Mutation Asymmetry + runner dispatch [sprint-tasks.md] [freq:20] [stage:both] ANCHOR
VIOLATION: Commit exists with `[task:ID]` marker but sprint-tasks.md shows `- [ ]`. Execute sessions cannot mark `- [x]` (Mutation Asymmetry). Runner dispatches redundantly (confirmed: 6+ on b49c34, 3+ on 4df237). Resolution: review session, runner auto-detect, or manual edit. Mitigation: `git log --grep` early-exit (working, ~30 sec per redundant dispatch vs 5-10 min without).

## misc: pnpm workspaces field redundant but AC-required [package.json] [freq:1] [stage:execute]
pnpm resolves from pnpm-workspace.yaml. When AC requires both, implement both — AC is the contract.

## CATEGORY: architecture
## architecture: Prisma 7.5 "prisma-client" generator — entry point is client.ts, not index.ts [backend/src/generated/prisma/] [freq:1] [stage:execute] [needs-formatting]
Prisma 7.5 with `provider = "prisma-client"` generates `client.ts` as the main entry point (not `index.ts`). Import as `from '../../generated/prisma/client.js'` (with .js extension for NodeNext module resolution). The `client.ts` file contains the comment "This file should be your main import to use Prisma."

## errors: Prisma 7.5 "client" engine requires adapter or accelerateUrl [backend/src/shared/database/index.ts:12] [freq:1] [stage:execute] [needs-formatting]
`new PrismaClient({ log: [...] })` with Prisma 7.5 `provider = "prisma-client"` throws `PrismaClientConstructorValidationError: Using engine type "client" requires either "adapter" or "accelerateUrl"`. The new "client" engine (default in Prisma 7.x) does not use the binary engine — it requires a driver adapter (e.g. `@prisma/adapter-pg`) or Prisma Accelerate URL. For unit tests that only need duck-type checking (not actual DB connection), the PrismaClient constructor itself cannot be instantiated without satisfying this requirement. Options: (1) install `@prisma/adapter-pg` and pass it as `adapter` in constructor, (2) mock PrismaClient in tests, (3) use `engineType: "binary"` in generator config (deprecated path).

## testing: Prisma singleton unit test — cannot instantiate PrismaClient 7.5 without adapter [backend/src/shared/database/index.test.ts:5] [freq:1] [stage:execute] [needs-formatting]
Test imports `./index.js` which triggers `new PrismaClient(...)` at module scope. With Prisma 7.5 "client" engine, this throws before the test can assert duck-type. Solutions: (1) provide a real adapter in the singleton module (requires `@prisma/adapter-pg` dependency), (2) use `vi.mock()` to mock the generated PrismaClient, (3) lazy-init the client (function export instead of module-level instance) so tests can mock before first call. The `globalThis.__prisma ??= new PrismaClient(...)` pattern executes eagerly on import — incompatible with engine-type "client" without adapter.

## testing: Prisma singleton test — vi.mock of generated client is the correct resolution [backend/src/shared/database/index.test.ts] [freq:1] [stage:execute] [needs-formatting]
For unit-testing the singleton pattern without a real DB adapter, use `vi.mock('../../generated/prisma/client.js', () => ({ PrismaClient: class { constructor(opts) { this._opts = opts; } $connect() { return Promise.resolve(); } $disconnect() { return Promise.resolve(); } } }))` before the dynamic import. This lets the module-level `new PrismaClient(...)` succeed, and duck-type + singleton assertions work. Do NOT add `@prisma/adapter-pg` just for unit tests — that's an integration concern. Do NOT change the generator to `prisma-client-js` — that's outside task scope.

## errors: existing files from prior interrupted session — always check before creating [backend/src/shared/database/] [freq:1] [stage:execute] [needs-formatting]
Session found `index.ts` and `index.test.ts` already existed (from a prior interrupted session) but with broken code (missing adapter). When files pre-exist, read them first to understand current state rather than blindly overwriting. The "skip reads" heuristic (line 6) applies to known-good state; when state is unknown or potentially broken, reading is mandatory.

## patterns: solution documented in LEARNINGS but never applied across 2+ sessions [backend/src/shared/database/index.test.ts] [freq:2] [stage:execute] [needs-formatting]
The vi.mock solution for PrismaClient 7.5 adapter requirement was documented at LEARNINGS.md line 122-123 across 2 prior sessions, but each session re-discovered the problem instead of reading LEARNINGS.md first and applying the known fix. For task:75aaa9, the implementation state is: `index.ts` is CORRECT (line 1-16), `index.test.ts` is BROKEN (missing vi.mock). Next session: don't re-diagnose — apply vi.mock from line 122-123 directly, run test, commit.

## cli: task:75aaa9 current state — index.ts correct, test needs vi.mock, then commit [backend/src/shared/database/] [freq:3] [stage:execute] [needs-formatting]
`backend/src/shared/database/index.ts` (16 lines): correct — imports from `../../generated/prisma/client.js`, globalThis pattern, log config. `backend/src/shared/database/index.test.ts` (16 lines): BROKEN — missing `vi.mock('../../generated/prisma/client.js', ...)` before dynamic import. Fix: add vi.mock with fake PrismaClient class that has `$connect`/`$disconnect` methods. Then: `pnpm --filter backend test -- --run src/shared/database/index.test.ts && git add backend/src/shared/database/ && git commit`. No other files need changes. 3rd session with this state — apply the documented fix immediately. Do NOT mkdir (dir exists), do NOT run prisma generate (already generated), do NOT Write without Read (file exists — Read first, then Edit).

## patterns: pre-existing files require Read-before-Write — 3 violations on task:75aaa9 [backend/src/shared/database/index.test.ts] [freq:3] [stage:execute] [needs-formatting]
Session attempted `Write` on `index.test.ts` without `Read` — rejected by tool. Prior session `ls` output showed `database` directory already existed under `shared/`. Despite LEARNINGS.md line 17 documenting this exact constraint, sessions keep hitting it. Correct sequence for pre-existing files: Read → Edit (not Write). The "skip reads" heuristic (line 6) is only valid when creating NEW files. For this task: files exist from prior interrupted sessions — always Read first.

## cli: task:75aaa9 optimal session plan — 4 tool calls total [backend/src/shared/database/] [freq:1] [stage:execute] [needs-formatting]
1. Read `index.test.ts` (1 call)
2. Edit `index.test.ts` — add vi.mock block before tests (1 call)
3. Chain: `cd backend && npx prisma generate && cd .. && pnpm --filter backend test -- --run src/shared/database/index.test.ts && git add backend/src/shared/database/ && git commit -m "feat(database): add Prisma client singleton with tests [task:75aaa9]"` (1 call)
4. Done. No other files need changes. Total: 3 tool calls if tests pass on first try.
