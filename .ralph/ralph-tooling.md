# Tooling Rules

## tooling: MINGW pwd vs Node.js path mismatch [test-monorepo-setup.sh:10] [freq:3] [stage:execute]
Bash `pwd` returns `/d/...`, Node expects `D:\...`. Fix: use `process.cwd()`/`__dirname` inside node, or `cygpath -w`. In tests: `JSON.parse(require('fs').readFileSync('file','utf8'))` with relative path.

## tooling: pnpm create vite — remove stub, restore scoped name [frontend/package.json] [freq:1] [stage:execute]
Delete existing workspace stub before scaffold. After: restore `"name": "@codelearn/frontend"` — Vite resets to directory name.

## tooling: ts-node@10 needs --esm flag with ESM+NodeNext [backend/nodemon.json:4] [freq:1] [stage:execute]
`ts-node src/server.ts` crashes with `ERR_REQUIRE_ESM`. Fix: `ts-node --esm` or replace with `tsx` which handles ESM natively.

## tooling: Judge0 PER_PROCESS_TIME_LIMIT=false allows child process bypass [docker/judge0/judge0.conf:8] [freq:1] [stage:review]
With `false`, child processes from `Runtime.exec()` bypass CPU_TIME_LIMIT. Document compensating control (MAX_PROCESSES) when setting false for JVM compatibility.

## tooling: pnpm workspaces field redundant but AC-required [package.json] [freq:1] [stage:execute]
pnpm resolves from pnpm-workspace.yaml, not package.json `workspaces`. When AC explicitly requires both, implement both — AC is the contract.
