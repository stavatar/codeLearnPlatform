# Error Rules

## errors: git add — never suppress errors with 2>/dev/null [backend/] [freq:2] [stage:execute]
`git add file1 nonexistent 2>/dev/null` fails silently. On some git versions may skip ALL files. Never suppress; list only existing files; use `&&` not `;`.

## errors: Fastify signal handlers — before listen, idempotent, try/catch [backend/src/server.ts] [freq:3] [stage:review]
Register SIGTERM/SIGINT BEFORE `app.listen()`. Add `shuttingDown` boolean guard for idempotency. Wrap `app.close()` in try/catch — without it, throwing produces UnhandledPromiseRejection (terminates in Node >= 15).

## errors: Number(process.env.PORT) silently produces NaN [backend/src/server.ts:3] [freq:1] [stage:review]
`Number("abc")` → NaN → Fastify binds random port silently. Validate: `Number.isInteger(port) && port >= 1 && port <= 65535`, exit(1) on invalid.

## errors: CMD exec form resolves vars from host, not container [docker-compose.yml:30] [freq:2] [stage:review]
CMD-SHELL resolves `$VAR` inside container. CMD exec form resolves `${VAR}` at compose-time from HOST. Preserve all `:-default` fallbacks when converting.

## errors: JS regex \Z is literal Z, not end-of-string [test-docker-compose.sh:62] [freq:2] [stage:execute]
Unlike Ruby/Python, JavaScript `\Z` matches literal character Z. Use `$` (without `/m`) or string length check.

## errors: @fastify/cors — explicit origin required [backend/src/app.ts] [freq:2] [stage:review]
Default `origin: "*"` breaks with `credentials: true` (CORS spec forbids wildcard+credentials). Pass explicit origin from env var. Validate with `new URL(value)` at startup — `*` throws.

## errors: Write tool requires Read before overwrite [general] [freq:2] [stage:execute]
Write tool rejects overwrites of unread files. Always Read first before Write to existing files.
