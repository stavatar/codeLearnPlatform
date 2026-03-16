- [ ] [SETUP][GATE] Initialize pnpm monorepo root: create `package.json` with `"workspaces": ["frontend", "backend"]` and `engines: {node: ">=22"}`, `pnpm-workspace.yaml` listing both packages, `.gitignore` (node_modules, dist, .env, prisma migrations), `.env.example` with placeholder vars (DATABASE_URL, JWT_SECRET, JUDGE0_BASE_URL, PORT); verify `pnpm install` resolves workspace links
  source: architecture.md#monorepo-pnpm-workspaces

- [ ] [SETUP] Scaffold frontend package: run `pnpm create vite@latest frontend --template react-ts` then install `react-router@^7`, `@tanstack/react-query@^5`, `@monaco-editor/react`; configure `frontend/tsconfig.json` (strict, paths), `frontend/vite.config.ts` (base `/`, outDir `dist`); verify `pnpm --filter frontend build` exits 0
  source: architecture.md#frontend-vite7-react-ts

- [ ] [SETUP] Scaffold backend package: create `backend/package.json` with scripts (`dev: nodemon`, `build: tsc`, `start: node dist/server.js`); install `fastify@^5.8.2`, `@prisma/client@^7.5`, `prisma@^7.5`, `zod`, `pino`, `typescript`, `ts-node`, `nodemon`, `@types/node`; create `backend/tsconfig.json` (target ES2022, module NodeNext, outDir dist, strict); create `backend/nodemon.json` watching `src/**/*.ts` via `ts-node`
  source: architecture.md#backend-fastify5-prisma7

- [ ] Create Fastify app factory in `backend/src/app.ts` exporting `createApp(): FastifyInstance` that registers `@fastify/sensible`, `@fastify/cors`, and a `GET /api/v1/health` route returning `{status:"ok"}`; create `backend/src/server.ts` calling `createApp()`, listening on `process.env.PORT ?? 3000`, and handling `SIGTERM`/`SIGINT` with `fastify.close()`; write `backend/src/app.test.ts` using `fastify.inject()` to assert `/api/v1/health` returns 200 with `{status:"ok"}`
  source: architecture.md#backend-server-entrypoint

- [ ] Create `docker/judge0/judge0.conf` with values: `CPU_TIME_LIMIT=10`, `CPU_EXTRA_TIME=1`, `WALL_TIME_LIMIT=15`, `MEMORY_LIMIT=262144`, `STACK_LIMIT=65536`, `MAX_PROCESSES=64`, `MAX_FILE_SIZE=1024`, `ENABLE_PER_PROCESS_AND_THREAD_TIME_LIMIT=false`; document each limit with inline comments referencing architecture decisions
  source: architecture.md#judge0-sandbox-limits

- [ ] Create `docker-compose.yml` with services: `postgres` (image postgres:16-alpine, env POSTGRES_USER/PASSWORD/DB, volume `pgdata`, health-check), `judge0-server` (image judge0/judge0:latest, bind-mount `./docker/judge0/judge0.conf:/judge0.conf`, depends_on postgres and redis, internal bridge network only — no host port mapping), `judge0-worker` (same image, command `./scripts/workers`, `deploy.replicas: 2`), `redis` (image redis:7-alpine); define bridge network `backend-net`; verify no judge0 port exposed on host
  source: architecture.md#judge0-docker-bridge-network

- [ ] Create `docker/nginx/nginx.conf` with server block: `root /usr/share/nginx/html`, `try_files $uri $uri/ /index.html` for SPA fallback, `location /api { proxy_pass http://backend:3000; proxy_set_header X-Real-IP $remote_addr; }`; create `docker-compose.prod.yml` extending with `nginx` service (image nginx:alpine, bind-mounts `./docker/nginx/nginx.conf` and `./frontend/dist`, `restart: always`, depends_on backend), `backend` service (`restart: always`, env_file `.env`); verify compose config with `docker compose -f docker-compose.prod.yml config`
  source: architecture.md#nginx-spa-fallback-api-proxy

- [ ] Create `.github/workflows/ci.yml` with trigger `on: [push, pull_request]`; define jobs: `lint-and-test` (ubuntu-latest, Node 22, pnpm cache, steps: install → `pnpm --filter backend test` → `pnpm --filter frontend build`) and `typecheck` (steps: `pnpm --filter backend tsc --noEmit` + `pnpm --filter frontend tsc --noEmit`); create `public/robots.txt` with `User-agent: *\nDisallow: /`
  source: architecture.md#ci-github-actions-skeleton