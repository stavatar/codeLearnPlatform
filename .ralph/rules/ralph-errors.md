---
globs: [**/*.ts, **/*.tsx, **/*.js, **/*.jsx]
---
# errors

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

