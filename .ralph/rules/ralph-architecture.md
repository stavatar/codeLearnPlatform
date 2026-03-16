---
globs: [**/*.ts, **/*.tsx, **/*.js, **/*.jsx]
---
# architecture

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

