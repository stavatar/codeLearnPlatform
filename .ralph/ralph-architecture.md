# Architecture Rules

## architecture: Vite+TS path alias — use vite-tsconfig-paths [tsconfig.app.json, vite.config.ts] [freq:1] [stage:execute]
TypeScript resolves `@/*` via tsconfig paths; Vite via resolve.alias. Both must match. `vite-tsconfig-paths` plugin reads tsconfig automatically, eliminating duplication.

## architecture: Redis needs healthcheck for depends_on ordering [docker-compose.yml:19-22] [freq:1] [stage:review]
`service_started` only guarantees container launched. Add `healthcheck: test: ["CMD", "redis-cli", "ping"]` + `condition: service_healthy`.

## architecture: nginx SSE proxy requires buffering off + extended timeout [docker/nginx/nginx.conf:14-20] [freq:1] [stage:review]
Default `proxy_read_timeout` is 60s. SSE is long-lived. Set `proxy_read_timeout 300s;` and `proxy_buffering off;` in SSE location blocks.

## architecture: prod compose overlay must declare explicit depends_on [docker-compose.prod.yml:16-23] [freq:1] [stage:review]
New services in overlay don't inherit depends_on from base. Backend requiring PostgreSQL must add `depends_on: postgres: condition: service_healthy`.

## architecture: YAML anchors for DRY + include start_period [docker-compose.yml] [freq:2] [stage:review]
Extract shared config to `x-name: &anchor`, merge with `<<: *anchor`. Include `start_period` (e.g. 30s) — Docker defaults to 0s, causing false unhealthy during init.

## architecture: frontend tsc --noEmit needs -b with project references [frontend/tsconfig.json:1-7] [freq:1] [stage:execute]
Frontend tsconfig has `"files": []` with references. Plain `tsc --noEmit` finds no files. Need `tsc -b --noEmit` to follow project references.

## architecture: compose credentials via .env substitution, never literals [docker-compose.yml] [freq:2] [stage:review]
Use `${POSTGRES_PASSWORD}` substitution. Literals embed credentials in git history permanently. `.env.example` for structure, `.env` (gitignored) for secrets.
