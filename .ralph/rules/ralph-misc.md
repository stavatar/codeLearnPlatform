# Miscellaneous Rules

## security

## security: @fastify/cors — explicit origin, validate with URL constructor [backend/src/app.ts] [freq:3] [stage:review]
`origin: "*"` breaks with `credentials: true`. Pass explicit origin from env. Validate with `new URL(value)` at startup — `*` throws.

## security: Judge0 PER_PROCESS_TIME_LIMIT=false — document compensating control [docker/judge0/judge0.conf] [freq:1] [stage:review]
Child processes from `Runtime.exec()` bypass CPU_TIME_LIMIT. Document MAX_PROCESSES as compensating control. Avoid comments claiming "prevents bypass".

## misc

→ Promoted to ralph-critical.md (freq:20)

## misc: pnpm workspaces field redundant but AC-required [package.json] [freq:1] [stage:execute]
pnpm resolves from pnpm-workspace.yaml. When AC requires both, implement both — AC is the contract.

