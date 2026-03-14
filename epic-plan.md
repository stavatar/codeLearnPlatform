---
epics:
  - id: "project-setup"
    title: "Monorepo & Infrastructure Foundation"
    depends_on: []
    shared_files: []
  - id: "db-schema"
    title: "Database Schema & Prisma Setup"
    depends_on: ["project-setup"]
    shared_files: []
  - id: "auth-backend"
    title: "Authentication API"
    depends_on: ["db-schema"]
    shared_files: ["backend/src/app.ts"]
  - id: "core-api"
    title: "Tasks & Topics REST API"
    depends_on: ["auth-backend"]
    shared_files: ["backend/src/app.ts", "backend/src/features/tasks/tasks.routes.ts", "backend/src/features/tasks/tasks.service.ts"]
  - id: "sandbox-backend"
    title: "Code Execution & Submission Queue"
    depends_on: ["core-api"]
    shared_files: ["backend/src/app.ts", "backend/src/features/tasks/tasks.routes.ts"]
  - id: "ai-backend"
    title: "AI Generation Integration"
    depends_on: ["core-api"]
    shared_files: ["backend/src/app.ts", "backend/src/features/tasks/tasks.routes.ts", "backend/src/features/tasks/tasks.service.ts"]
  - id: "import-backend"
    title: "Markdown Import & Smart Pipeline"
    depends_on: ["ai-backend", "sandbox-backend"]
    shared_files: ["backend/src/app.ts"]
  - id: "analytics-backend"
    title: "Mentor Analytics API"
    depends_on: ["core-api", "sandbox-backend"]
    shared_files: ["backend/src/app.ts"]
  - id: "frontend-shell"
    title: "Frontend Application Shell"
    depends_on: ["project-setup"]
    shared_files: []
  - id: "auth-frontend"
    title: "Authentication UI"
    depends_on: ["frontend-shell", "auth-backend"]
    shared_files: ["frontend/src/router/index.tsx"]
  - id: "student-catalog-ui"
    title: "Student Catalog & Task Preview"
    depends_on: ["auth-frontend", "core-api"]
    shared_files: ["frontend/src/router/index.tsx"]
  - id: "student-editor-ui"
    title: "Student Editor & Submission Flow"
    depends_on: ["student-catalog-ui", "sandbox-backend"]
    shared_files: ["frontend/src/router/index.tsx"]
  - id: "mentor-task-ui"
    title: "Mentor Task Management UI"
    depends_on: ["auth-frontend", "core-api", "ai-backend"]
    shared_files: ["frontend/src/router/index.tsx"]
  - id: "mentor-import-ui"
    title: "Mentor Markdown Import UI"
    depends_on: ["mentor-task-ui", "import-backend"]
    shared_files: ["frontend/src/router/index.tsx"]
  - id: "mentor-analytics-ui"
    title: "Mentor Analytics & Dashboard UI"
    depends_on: ["auth-frontend", "analytics-backend"]
    shared_files: ["frontend/src/router/index.tsx"]
---

## project-setup: Monorepo & Infrastructure Foundation

Set up the pnpm monorepo with `frontend/` and `backend/` packages, Docker Compose for all local services, GitHub Actions CI skeleton, and shared project configuration.

**Files created:**
- `package.json` (root, pnpm workspaces), `pnpm-workspace.yaml`, `.gitignore`, `.env.example`
- `docker-compose.yml` — PostgreSQL 16, Judge0 CE, Judge0 workers (scalable replicas), inter-service networking
- `docker-compose.prod.yml` — Nginx serving Vite build + SPA fallback (`try_files $uri /index.html`) + `/api` proxy, `restart: always`
- `docker/judge0/judge0.conf` — `CPU_TIME_LIMIT=10`, `MEMORY_LIMIT=262144`, `MAX_PROCESSES=64`
- `docker/nginx/nginx.conf`
- `.github/workflows/ci.yml` — lint + test + build on every push
- `frontend/` — scaffolded via `pnpm create vite@latest --template react-ts`; core deps: `react-router@^7`, `@tanstack/react-query@^5`, `@monaco-editor/react`
- `backend/` — Fastify 5.x, Prisma 7.5, Zod, pino, TypeScript config, nodemon dev setup; `backend/src/server.ts` (listen + graceful shutdown), `backend/src/app.ts` (Fastify instance, plugins registered, no feature routes yet)
- `public/robots.txt` blocking all indexing

**Architectural decisions:**
- Node.js 22.x LTS, TypeScript everywhere (frontend + backend)
- Vite 7.x for frontend (HMR < 50ms); ts-node/nodemon for backend dev
- Judge0 only accessible within the Docker bridge network — not exposed on host
- pnpm `workspace:*` protocol for internal cross-package dependencies

**Boundaries:** No business logic. No database schema. No routes. No UI components.

---

## db-schema: Database Schema & Prisma Setup

Define the complete PostgreSQL database schema via Prisma and establish the migration workflow used by all backend epics.

**Files created/modified:**
- `backend/prisma/schema.prisma` — all models: `User`, `RefreshToken`, `InviteToken`, `Topic`, `Task`, `Submission`, `SubmissionQueue`
- All enums: `Role` (STUDENT/MENTOR), `TaskType` (FROM_SCRATCH/COMPLETION/BUG_FIX), `Difficulty` (EASY/MEDIUM/HARD), `TaskStatus` (DRAFT → IMPORTED → GENERATING_SOLUTION → SOLUTION_READY → GENERATING_TESTS → TESTS_READY → READY_FOR_REVIEW → PUBLISHED), `SubmissionStatus` (PENDING/PROCESSING/COMPLETED/FAILED)
- `backend/prisma/migrations/` — initial migration via `prisma migrate dev --name init`
- `backend/src/shared/database/index.ts` — Prisma client singleton
- Dev seed script — one mentor user for local development

**Key architectural decisions:**
- `submission_queue` table with `@@index([status, createdAt])` replaces Redis/BullMQ (deferred to Growth phase); `SELECT ... FOR UPDATE SKIP LOCKED` enables worker polling
- `Submission.testResults` is a JSON column — no separate per-test table
- `Submission.viewedReference` boolean on Submission — tracks "Stuck?" use without extra table
- `Task.sortOrder` INT enables manual topic ordering (FR51)
- `RefreshToken.tokenHash` stores bcrypt hash of token, never the raw token
- All IDs are UUID (`@default(uuid())`)

**Boundaries:** No seed data beyond dev mentor. No views, stored procedures, or triggers. No index tuning beyond the queue index.

---

## auth-backend: Authentication API

Implement JWT-based auth: invite-link registration, login/logout, refresh tokens, and role-based middleware shared by all backend feature epics.

**Files created/modified:**
- `backend/src/features/auth/auth.routes.ts` — `POST /api/v1/auth/register`, `POST /api/v1/auth/login`, `POST /api/v1/auth/refresh`, `POST /api/v1/auth/logout`; `POST /api/v1/mentor/invites` (mentor-only, generates one-time invite token)
- `backend/src/features/auth/auth.service.ts` — `registerWithInvite()`, `login()`, `refreshTokens()`, `logout()`, `generateInvite()`
- `backend/src/features/auth/auth.types.ts` — Zod schemas for all request/response bodies
- `backend/src/shared/middleware/auth.middleware.ts` — JWT verify hook → `request.user = { userId, role }`
- `backend/src/shared/middleware/role.middleware.ts` — `requireRole('mentor')` preHandler guard
- `backend/src/shared/middleware/validate.middleware.ts` — Zod request validation hook
- `backend/src/shared/types/fastify.d.ts` — `FastifyRequest.user` type augmentation
- `backend/src/shared/errors/app-error.ts` — `AppError(code, message, statusCode, details?)`
- `backend/src/shared/errors/error-handler.ts` — Fastify `setErrorHandler` → `{ error: { code, message, details } }` format
- `backend/src/shared/logger/index.ts` — pino structured logger + `logger.child({ module })` pattern
- `backend/src/app.ts` — register `@fastify/jwt`, `@fastify/cors`, `@fastify/multipart`, auth plugin, Fastify handler-level timeout config

**JWT config:** access token 15 min containing `{ userId, role }`; refresh token 7 days stored as httpOnly cookie + bcrypt-hashed in `refresh_tokens` table. Invite tokens are one-time UUIDs invalidated after use (NFR9). Passwords hashed with bcrypt saltRounds=12 (NFR10).

**Error codes established here:** `UNAUTHORIZED`, `FORBIDDEN`, `INVALID_INVITE_TOKEN`, `VALIDATION_ERROR`, `CONFLICT` (used across all epics).

**Boundaries:** No user profile management. No password reset. No social/OAuth login. No email verification.

---

## core-api: Tasks & Topics REST API

Build CRUD endpoints for topics and tasks covering student read access and mentor management, including the anonymous solutions business rule.

**Files created/modified:**
- `backend/src/features/tasks/tasks.routes.ts` — student: `GET /api/v1/tasks`, `GET /api/v1/tasks/:taskId`, `GET /api/v1/tasks/:taskId/solutions`; mentor: `GET /api/v1/mentor/tasks` (all tasks including drafts, for task list management), `POST /api/v1/mentor/tasks`, `PUT /api/v1/mentor/tasks/:taskId`, `DELETE /api/v1/mentor/tasks/:taskId`, `POST /api/v1/mentor/tasks/:taskId/publish`
- `backend/src/features/tasks/tasks.service.ts` — `listTasks()`, `getTask()`, `listMentorTasks()` (returns all statuses), `createTask()`, `updateTask()`, `deleteTask()`, `publishTask()`, `getAnonymousSolutions()`
- `backend/src/features/tasks/tasks.types.ts` — Zod schemas
- `backend/src/features/topics/topics.routes.ts` — `GET /api/v1/topics`; mentor: `POST /api/v1/mentor/topics`, `PUT /api/v1/mentor/topics/:topicId`, `DELETE /api/v1/mentor/topics/:topicId`
- `backend/src/features/topics/topics.service.ts`
- `backend/src/app.ts` — register tasks + topics Fastify plugins
- `GET /api/v1/health` — uptime endpoint (NFR18)

**Anonymous solutions rule (FR17, NFR11):** `getAnonymousSolutions()` requires the requesting user to have a `status='completed'` OR `viewedReference=true` submission on that task. `userId` is stripped from every solution object before serialization — enforced in service layer, not route handler.

**Task visibility rule:** only `status=PUBLISHED` tasks appear in student `GET /api/v1/tasks` endpoint. `GET /api/v1/mentor/tasks` returns all statuses (DRAFT through PUBLISHED) for mentor task list management.

**Shared files (modified by later epics):** `tasks.routes.ts` receives AI generation, SSE, and validate endpoints (epics ai-backend, sandbox-backend); `tasks.service.ts` receives generation methods (epic ai-backend).

**Boundaries:** No AI generation. No sandbox execution. No submission creation. No import. No analytics aggregations.

---

## sandbox-backend: Code Execution & Submission Queue

Implement Judge0 HTTP client, transactional submission creation, PostgreSQL-backed queue worker, SSE result delivery, mentor reference-solution validation, and the `viewedReference` update endpoint.

**Files created/modified:**
- `backend/src/features/sandbox/judge0.service.ts` — `submitCode(sourceCode, testCode)`, `getResult(token)`, timeout/OOM/compile-error normalization, `logger.child({ module: 'sandbox' })` (NFR27)
- `backend/src/features/submissions/submissions.routes.ts` — `POST /api/v1/submissions` (≤64KB body guard, NFR14), `GET /api/v1/submissions/sse` (no Fastify timeout, JWT via `?token=`), `GET /api/v1/submissions/:id/result` (reconnect endpoint), `PATCH /api/v1/submissions/:id` (sets `viewedReference=true`; body: `{ viewedReference: true }`; student-auth required, ownership enforced)
- `backend/src/features/submissions/submissions.service.ts` — `createSubmission()` using `prisma.$transaction([submission, queue])` (NFR23); `getLastResult()` for SSE reconnect; `markReferenceViewed(submissionId, userId)` — verifies ownership, sets `viewedReference=true` on the submission row
- `backend/src/features/submissions/submissions.queue.ts` — worker: `isRunning` flag prevents parallel cycles, `SELECT ... FOR UPDATE SKIP LOCKED`, exponential backoff 2→4→8 sec (max 3 retries, NFR23), `SANDBOX_QUEUE_FULL` error when queue overloaded (NFR20)
- `backend/src/features/submissions/submissions.sse.ts` — per-user SSE connection manager, `sandbox_result` events, 30-sec `ping` keep-alive
- `backend/src/features/submissions/submissions.types.ts`
- `backend/src/features/tasks/tasks.routes.ts` — adds `POST /api/v1/mentor/tasks/:taskId/validate` calling `judge0.service.ts` to run `testCode` against `referenceSolution`
- `backend/src/app.ts` — register submissions and sandbox plugins

**SSE event format:** `event: sandbox_result`, data includes `submissionId`, `status`, `passedTests`, `totalTests`, `compilationError`, `testResults[]` (per-test name/passed/output).

**`PATCH /api/v1/submissions/:id` contract:** accepts `{ viewedReference: true }`, ignores other fields. Returns 200 with updated submission. Returns 403 if `userId` does not own the submission. This endpoint is required by the student editor's "Stuck?" flow and by `getAnonymousSolutions()` correctness (which checks the `viewedReference` flag).

**Boundaries:** No AI integration. No Markdown parsing. No analytics. Queue uses PostgreSQL polling at 1-second interval; Redis/BullMQ deferred to Growth phase.

---

## ai-backend: AI Generation Integration

Integrate `@mentorlearn/gemini-cli` with two Fastify-decorated executors for async solution/test generation with SSE status delivery and graceful AI-unavailable fallback.

**Files created/modified:**
- `backend/src/features/ai/ai.executors.ts` — `manualExecutor`: `createGeminiExecutor({ model: 'gemini-2.0-flash', transport: 'auto', maxConcurrent: 2, timeout: 55000 })`; `pipelineExecutor`: same model, `maxConcurrent: 1`, `maxQueueSize: 100`
- `backend/src/features/ai/ai.plugin.ts` — Fastify plugin: `fastify.decorate('manualAI', manualExecutor)`, `fastify.decorate('pipelineAI', pipelineExecutor)`, `onClose` hook calls `dispose()` on both (graceful shutdown)
- `backend/src/features/ai/ai.sse.ts` — per-mentor SSE connection manager for `pipeline_status` events during manual (non-import) task generation; `addConnection(mentorId, reply)`, `emit(mentorId, event)`, `removeConnection(mentorId)`, 30-sec `ping` keep-alive
- `backend/src/features/tasks/tasks.routes.ts` — adds `POST /api/v1/mentor/tasks/:taskId/generate-solution` (202 Accepted), `POST /api/v1/mentor/tasks/:taskId/generate-tests` (202 Accepted); `GET /api/v1/mentor/tasks/generation-sse` (no Fastify timeout, JWT via `?token=`, streams `pipeline_status` events to the connected mentor); all generation routes have 60-sec Fastify handler timeout
- `backend/src/features/tasks/tasks.service.ts` — adds `generateSolution(taskId, mentorId)`: fires `manualExecutor.generate(prompt)` in background, on completion updates `task.referenceSolution` + `status=SOLUTION_READY`, emits `pipeline_status` event via `ai.sse.ts` for the requesting mentor; `generateTests(taskId, mentorId)`: same pattern for `testCode` + `TESTS_READY`
- `backend/src/app.ts` — register ai plugin (before tasks plugin so decorators are available)

**Async pattern:** generation routes return 202 immediately; background generation updates DB and pushes `pipeline_status` SSE event to the mentor's `GET /api/v1/mentor/tasks/generation-sse` connection; frontend invalidates TanStack Query on receiving SSE. `GeminiAllTransportsFailed` → `AppError('AI_UNAVAILABLE', 503)` (NFR19).

**`pipeline_status` event format:** `event: pipeline_status`, data includes `taskId`, `status` (one of the `TaskStatus` enum values), `field` (`referenceSolution` or `testCode`), `error?` (present on failure).

**Two executors rationale:** `manualExecutor` allows solution + tests in parallel for single-task creation; `pipelineExecutor` enforces strict sequential processing required by import pipeline (FR33). Executors are application-level singletons, not per-request. `ai.sse.ts` in this epic handles only manual generation events; import pipeline SSE is handled separately by `import.sse.ts` in `import-backend`.

**Boundaries:** No Markdown parsing. No import pipeline logic. AI prompts are implementation details inside service methods, not specified in this epic's interfaces.

---

## import-backend: Markdown Import & Smart Pipeline

Implement Markdown file parsing, bulk draft creation, sequential AI pipeline using `pipelineExecutor`, and SSE pipeline status delivery to mentor.

**Files created/modified:**
- `backend/src/features/import/import.routes.ts` — `POST /api/v1/mentor/import` (multipart, max 200KB body); `GET /api/v1/mentor/import/sse` (no Fastify timeout, JWT via `?token=`)
- `backend/src/features/import/import.service.ts` — `parseMarkdown(buffer)`: parses structured task blocks, returns `{ tasks[], errors[{ line, message }] }` (NFR6 ≤5 sec for 50 tasks, FR32); `runPipeline(taskIds)`: iterates tasks sequentially — for each: `pipelineAI.generate(solutionPrompt)` → UPDATE status → emit SSE → `pipelineAI.generate(testsPrompt)` → UPDATE status → emit SSE
- `backend/src/features/import/import.sse.ts` — SSE manager for `pipeline_status` events to mentor connection (separate from `ai.sse.ts`; scoped to import sessions only)
- One-active-import constraint in `ImportService`: checks for in-progress pipeline on new upload → `AppError('IMPORT_ALREADY_ACTIVE', 409)` (FR35 constraint, prevents `pipelineExecutor` queue overflow)
- Task creation on parse: all N tasks created atomically with `status=IMPORTED` before pipeline starts; parse errors returned as warnings (not blocking) when some tasks are valid
- `backend/src/app.ts` — register import plugin

**Markdown format contract:** tasks delimited by `---`, fields as `## FieldName:` headers for title, type, difficulty, topic, description, optionally starterCode. Parser returns line numbers for all format errors.

**Deviation from architecture document:** The architecture document describes `ImportService` as using both `pipelineAI` and `Judge0Service`. This epic intentionally excludes Judge0 sandbox validation from the import pipeline. Per PRD FR34, the import status-flow ends at `READY_FOR_REVIEW` — there is no automatic validation step; the mentor triggers validation manually via the existing `POST /api/v1/mentor/tasks/:taskId/validate` endpoint after reviewing generated content. Including Judge0 in the pipeline would block sequential processing and violate the one-active-import constraint under normal Judge0 latency. The architecture document description is incorrect with respect to the PRD; this epic follows the PRD.

**Boundaries:** No sandbox validation during import (mentor triggers validate separately via existing endpoint). No frontend. No analytics.

---

## analytics-backend: Mentor Analytics API

Implement read-only SQL-aggregation endpoints serving all mentor analytics views: dashboard summary, student list, topic matrix, task statistics, and individual code viewer.

**Files created/modified:**
- `backend/src/features/analytics/analytics.routes.ts` — all protected by `requireAuth` + `requireRole('mentor')`: `GET /api/v1/mentor/analytics/dashboard`, `GET /api/v1/mentor/analytics/students`, `GET /api/v1/mentor/analytics/topic/:topicId`, `GET /api/v1/mentor/analytics/task/:taskId`, `GET /api/v1/mentor/analytics/solution/:submissionId`
- `backend/src/features/analytics/analytics.service.ts`:
  - `getDashboard()` — active users last 7 days, total submissions, users inactive > 5 days
  - `getStudentList()` — per-student: `lastVisit`, `tasksSolved`, `avgAttempts`
  - `getTopicMatrix(topicId)` — student × task cross-table: solved/attempted/not-started, attemptCount, viewedReference; uses `$queryRaw` for efficient pivot
  - `getTaskStats(taskId)` — solverCount, avgAttempts, referenceViewCount
  - `getSubmissionCode(submissionId)` — full submission including user name and code (mentor-only endpoint)
- `backend/src/app.ts` — register analytics plugin

**Key decisions:**
- No server-side caching on MVP (PRD explicitly states analytics updates on page load only)
- Prisma `groupBy` with `_count`/`_avg` for simple aggregations; `$queryRaw` for the student×task matrix
- `userId` and student name ARE returned in analytics responses (mentor has permission — NFR11 restricts only student-to-student access)
- `GET /api/v1/mentor/analytics/dashboard` is the first page mentor sees after login — query must respond within 500ms (NFR4)

**Boundaries:** No real-time updates (no SSE). No data export. No cross-topic rollup analytics. No student-facing analytics endpoints.

---

## frontend-shell: Frontend Application Shell

Create the React SPA skeleton: routing infrastructure, design token system, shared UI components, API/SSE client utilities, and auth context plumbing.

**Files created:**
- `frontend/src/styles/tokens.css` — all CSS custom properties: `--bg-base: #1a1b26`, `--bg-surface: #24253a`, `--bg-elevated: #2a2b3f`, `--accent: #4a78e0`, `--success: #34d399`, `--error: #f87171`, topic colors (`--topic-collections: #f59e0b`, etc.), typography (`--font-ui`, `--font-code`), spacing (8px base unit), border-radius, sidebar widths, breakpoints
- `frontend/src/styles/global.css` — CSS reset, base styles, mobile block overlay (`@media (max-width: 1023px)` → fullscreen "Откройте на компьютере"), `prefers-reduced-motion` disable animations
- `frontend/src/main.tsx` — `ReactDOM.createRoot` + providers
- `frontend/src/App.tsx` — `QueryClientProvider` wrapping `RouterProvider`
- `frontend/src/lib/query-client.ts` — TanStack Query v5 singleton
- `frontend/src/lib/api.ts` — fetch wrapper with Authorization header injection, `{ data }` / `{ error }` unwrapping, 401 → auto-refresh token interceptor
- `frontend/src/lib/auth.ts` — access token in memory (not localStorage); httpOnly cookie for refresh token; `getAccessToken()`, `setAccessToken()`, `clearTokens()`
- `frontend/src/lib/sse.ts` — `EventSource` wrapper: 2-sec reconnect on `onerror`, `onMessage(type, handler)` subscription, `close()`, exposes reconnect state for UI ("Переподключаемся...")
- `frontend/src/lib/constants.ts` — `MAX_SUBMISSION_SIZE = 64 * 1024`, `API_BASE_URL`
- `frontend/src/router/index.tsx` — `createBrowserRouter` with root layout and placeholder routes (all filled by feature epics); 404 fallback
- `frontend/src/router/ProtectedRoute.tsx` — redirects to `/login` if no token; `RequireMentor` variant redirects student to `/catalog`
- `frontend/src/components/shared/Button.tsx` — primary/secondary/ghost/danger variants; loading spinner inside button; disabled `opacity: 0.5 cursor: not-allowed`
- `frontend/src/components/shared/Badge.tsx` — task type, difficulty, pipeline status badges; topic-color variant
- `frontend/src/components/shared/Modal.tsx` — `rgba(0,0,0,0.7)` backdrop, focus trap (`focus-trap-react`), Escape + outside-click close; focus returns to trigger on close
- `frontend/src/components/shared/ProgressBar.tsx` — colored fill accepting `--topic-*` CSS variable prop + "X/N" label
- `frontend/src/components/shared/TopNav.tsx` — student top bar with active underline + logout
- `frontend/src/components/shared/Sidebar.tsx` — mentor collapsible sidebar 220px/60px with icon+text expanded / icon-only collapsed; active item accent background; state persisted in `localStorage`
- `frontend/src/test-utils/render.tsx` — custom render wrapper with `QueryClientProvider` + `MemoryRouter`

**Accessibility foundation:** `outline: 2px solid var(--accent)` on all `:focus-visible`, `aria-live` region placeholders, semantic HTML base (`<main>`, `<nav>`, `<section>`), min touch target 44×44px on interactive elements.

**Boundaries:** No feature pages. No API calls from components (only `lib/` infra). Router has empty route slots only — no real routes until feature epics.

---

## auth-frontend: Authentication UI

Implement login and registration pages, token management hooks, and role-based post-login redirect.

**Files created/modified:**
- `frontend/src/features/auth/pages/LoginPage.tsx` — name + password form; on success stores access token via `lib/auth.ts`, redirects student → `/catalog`, mentor → `/mentor/dashboard`
- `frontend/src/features/auth/pages/RegisterPage.tsx` — reads `?token=` from URL as invite token; name + password form; same post-register redirect; `INVALID_INVITE_TOKEN` error displayed inline
- `frontend/src/features/auth/components/AuthForm.tsx` — shared form: inline validation on blur (not on typing), no required asterisks, primary submit button, loading state during mutation
- `frontend/src/features/auth/hooks/useAuth.ts` — `useLogin()`, `useRegister()`, `useLogout()`, `useCurrentUser()` (TanStack Query with user decoded from JWT in memory); `useLogout()` clears tokens + redirects to `/login`
- `frontend/src/features/auth/api.ts` — `login()`, `register()`, `refreshToken()`, `logout()` wrapping `lib/api.ts`
- `frontend/src/router/index.tsx` — adds `/login`, `/register` public routes; root redirect based on role

**Token refresh:** `lib/api.ts` interceptor automatically calls `refreshToken()` on 401, retries original request once, then redirects to `/login` on second failure.

**Boundaries:** No profile page. No password reset. No social login. No email verification.

---

## student-catalog-ui: Student Catalog & Task Preview

Build the topic/task catalog with per-topic progress visualization, topic filtering, and the task preview page.

**Files created/modified:**
- `frontend/src/features/catalog/pages/CatalogPage.tsx` — topic sections with progress bars, task cards, topic filter tabs (FR5, FR6, FR8); skeleton screens on first load; "Начни с первой задачи →" featured card for zero-progress topics
- `frontend/src/features/catalog/components/TaskCard.tsx` — three states: not-started (neutral), in-progress (accent border), solved (success badge); type badge, difficulty badge, topic-color left-border accent; featured variant with arrow CTA
- `frontend/src/features/catalog/components/TopicSection.tsx` — topic header with color dot + `TopicProgressBar` + task card grid
- `frontend/src/features/catalog/components/TopicProgressBar.tsx` — colored fill bar + "X/N решено" count; color pulled from `--topic-{colorToken}` CSS variable
- `frontend/src/features/catalog/hooks/useCatalog.ts` — `useTopics()`, `useTasks(topicId?)`, `useTaskProgress(taskId)` via TanStack Query
- `frontend/src/features/catalog/api.ts` — `getTopics()`, `getTasks(params)`, `getTask(taskId)`
- `frontend/src/features/editor/pages/PreviewPage.tsx` — task description (markdown rendered), type/difficulty/topic metadata badges, "Начать решать →" primary button, "← Назад" ghost link, breadcrumb "Каталог > {Topic} > {Title}"
- `frontend/src/router/index.tsx` — adds `/catalog` (student default), `/tasks/:taskId` (preview) routes

**Empty states:** topic with no tasks → "Ментор скоро добавит задачи" placeholder. Catalog with no topics → "Задачи появятся совсем скоро".

**Boundaries:** No Monaco editor. No submission or result display. No solutions tab. No mentor routes.

---

## student-editor-ui: Student Editor & Submission Flow

Implement Monaco editor, code submission, SSE-delivered results, "Stuck?" overlay, autosave, and peer solutions tab completing the student core loop.

**Files created/modified:**
- `frontend/src/features/editor/pages/EditorPage.tsx` — split-panel layout (TaskPanel ~400px left, editor + TestResultPanel right); Ctrl+Enter → submit; Alt+1 → toggle TaskPanel; breadcrumb; "Следующая задача →" in success banner; Tab switching (Задание | Решения) after success
- `frontend/src/features/editor/components/MonacoEditorWrapper.tsx` — `React.lazy` + `Suspense` (CDN jsdelivr loads on demand); `@monaco-editor/react` config: `vs-dark`, `java`, minimap off, fontSize 14, tabSize 4; `submitting` prop disables editor; `errorLine` prop highlights compilation error line; autosave to `localStorage` every 2 sec (keyed by `taskId + userId`)
- `frontend/src/features/editor/components/TaskPanel.tsx` — renders task description; pre-fills Monaco with `starterCode` for completion/bug-fix types (FR14); `aria-label` for screen readers
- `frontend/src/features/editor/components/TestResultPanel.tsx` — states: `loading` (animated progress bar "Компилируем..."), `success` (green banner + confetti), `partial` (red "N из 12" + expandable per-test accordion with expected/actual), `compile-error` (error message + line reference), `sse-reconnecting` ("Переподключаемся..."); `aria-live="polite"` on result container (FR11, FR12)
- `frontend/src/features/editor/components/StuckOverlay.tsx` — Modal with reference solution in read-only code block (Prism highlight, not Monaco), soft header "Вот один из способов решить это", close affordances; shown after ≥1 failed attempt (FR15); calls `PATCH /api/v1/submissions/:id` with `{ viewedReference: true }` before rendering the reference solution (sets the flag used by `getAnonymousSolutions()` gating)
- `frontend/src/features/editor/components/SolutionsTab.tsx` — anonymous peer solutions list (code blocks) after task completion; fallback to reference solution when no peers (cold start, FR17)
- `frontend/src/features/editor/hooks/useSubmission.ts` — state machine: `idle → submitting → waiting_result → done/error`; tracks attempt count client-side (shows "Застрял?" button after attempt ≥ 1); `mutate()` not `mutateAsync()`
- `frontend/src/features/editor/hooks/useSSE.ts` — subscribes to `GET /api/v1/submissions/sse?token=` via `lib/sse.ts`; on reconnect calls `getLastResult(submissionId)` to recover missed result (NFR22)
- `frontend/src/features/editor/api.ts` — `submitCode()`, `getLastResult()`, `markReferenceViewed(submissionId)` (calls `PATCH /api/v1/submissions/:id`), `getPeerSolutions()`
- `frontend/src/router/index.tsx` — adds `/tasks/:taskId/solve` route
- `canvas-confetti` — triggered on all-tests-pass, gated by `prefers-reduced-motion`

**Boundaries:** No LSP/autocomplete (Growth phase). No task editing. No mentor-only components. Autosave uses localStorage only (no backend draft endpoint for student code).

---

## mentor-task-ui: Mentor Task Management UI

Build mentor interfaces for creating and editing tasks with inline AI generation, task list management, topic administration, and invite link generation.

**Files created/modified:**
- `frontend/src/features/mentor/task-create/pages/TaskCreatePage.tsx` — multi-step form flow: fill metadata → generate solution → review → generate tests → review → validate → publish; debounced 2-sec autosave to draft (FR29)
- `frontend/src/features/mentor/task-create/components/TaskForm.tsx` — type selector at top (FROM_SCRATCH/COMPLETION/BUG_FIX); type change shows/hides `starterCode` Monaco field (FR20); fields: title, topic dropdown, difficulty radio, description textarea, starterCode (conditional); AI-generated fields (`referenceSolution`, `testCode`) have subtle AI-border + AI icon + "Перегенерировать" secondary button (FR24, FR26); submit disabled until required fields filled; single primary action per form state
- `frontend/src/features/mentor/task-create/components/AIGenerationStatus.tsx` — inline non-blocking indicator (not full-screen): `idle` (button only), `generating` (spinner inside button text), `done` (green checkmark, fields populated), `error` (red message + retry); subscribes to `GET /api/v1/mentor/tasks/generation-sse?token=` (provided by `ai-backend`) via `lib/sse.ts` for `pipeline_status` events to trigger TanStack Query invalidate (FR42)
- `frontend/src/features/mentor/task-list/pages/TaskListPage.tsx` — all tasks (drafts + published) fetched from `GET /api/v1/mentor/tasks`; displays status badge, topic, difficulty; edit/delete/publish-if-validated actions
- `frontend/src/features/mentor/task-list/components/TaskListTable.tsx` — sortable columns, status color-coded badges, action buttons per row
- `frontend/src/features/mentor/topics/pages/TopicsPage.tsx` — CRUD for topics; inline edit
- `frontend/src/features/mentor/topics/components/TopicForm.tsx` — name input, color token selector (predefined swatches matching CSS variables), sort order number input
- Invite generation: button in dashboard/sidebar that calls `POST /api/v1/mentor/invites`, displays generated URL with copy-to-clipboard (FR1)
- `frontend/src/features/mentor/task-list/api.ts` — `getMentorTasks()` calling `GET /api/v1/mentor/tasks`
- `frontend/src/router/index.tsx` — adds `/mentor/tasks`, `/mentor/tasks/create`, `/mentor/tasks/:taskId/edit`, `/mentor/topics` routes

**Validation flow (FR27-FR28):** "Запустить валидацию" → `POST /mentor/tasks/:id/validate` → inline pass/fail result → "Опубликовать" button enabled only after passing validation.

**Boundaries:** No import pipeline view (epic mentor-import-ui). No analytics tables (epic mentor-analytics-ui). No batch task operations from this epic.

---

## mentor-import-ui: Mentor Markdown Import UI

Build the import page with drag-and-drop Markdown upload, parse error display, and real-time pipeline status visualization via SSE.

**Files created/modified:**
- `frontend/src/features/mentor/import/pages/ImportPage.tsx` — drag-and-drop zone + click-to-browse for `.md` files (max 200KB client-side size check); upload triggers `POST /api/v1/mentor/import`; displays parse error table (line + message) when returned; renders `PipelineView` after successful parse
- `frontend/src/features/mentor/import/components/DropZone.tsx` — drag-over visual state, file type + size validation feedback, "Drop .md file here or click to browse"
- `frontend/src/features/mentor/import/components/PipelineView.tsx` — ordered list of imported task cards each with animated status badge: pending (grey), generating-solution (spinner), solution-ready (half-green), generating-tests (spinner), ready-for-review (green checkmark), error (red); clicking a ready card navigates to `/mentor/tasks/:id/edit`; "Опубликовать все готовые" batch action button
- SSE subscription to `GET /api/v1/mentor/import/sse?token=` via `lib/sse.ts`; each `pipeline_status` event updates the matching task card state in local state + invalidates TanStack Query for that task
- `IMPORT_ALREADY_ACTIVE` (409) handling: informational message with link to current in-progress import
- `frontend/src/router/index.tsx` — adds `/mentor/import` route

**Parallel review UX:** while pipeline processes task N, mentor can click any `ready-for-review` card and edit/validate/publish it in a separate tab — the pipeline continues in background (FR35).

**Boundaries:** No Markdown parsing in browser (all server-side). No inline task editing (redirects to TaskCreatePage). No analytics.

---

## mentor-analytics-ui: Mentor Analytics & Dashboard UI

Build the mentor dashboard landing page, student activity analytics, topic/task drill-downs, and the code viewer modal for reviewing individual student solutions.

**Files created/modified:**
- `frontend/src/features/mentor/dashboard/pages/DashboardPage.tsx` — mentor landing page post-login: stat cards + activity feed + quick action buttons ("Создать задачу", "Импортировать из Markdown", "Поделиться invite-ссылкой")
- `frontend/src/features/mentor/dashboard/components/StatCards.tsx` — 4 cards: active students/week, submissions today, tasks published, inactive students > 5 days (FR36); skeleton loaders on first fetch
- `frontend/src/features/mentor/dashboard/components/ActivityFeed.tsx` — recent submissions list: student name + task title + relative time; max 10 items
- `frontend/src/features/mentor/analytics/pages/AnalyticsPage.tsx` — topic selector dropdown → renders `StudentTable` for selected topic; task stats panel below (FR37, FR39)
- `frontend/src/features/mentor/analytics/components/StudentTable.tsx` — rows are students, columns are tasks in topic; cell states: solved (green check), attempted (yellow dash + attempt count), not-started (empty), viewed-reference (asterisk overlay); expandable rows show per-task attempt detail; hover on solved/attempted cell opens `CodeViewerModal` (FR37, FR50)
- `frontend/src/features/mentor/analytics/components/CodeViewerModal.tsx` — student name + task title header; code in read-only Monaco (`java`, `vs-dark`, no editing); attempt count + "смотрел эталон" badge; close via X / Escape / outside-click (FR38)
- Student list page at `/mentor/students` — table: name, last visit (relative time), tasks solved, avg attempts; skeleton on load (FR50)
- Task stats panel — renders inline on AnalyticsPage: solver count, avg attempts, reference view count (FR39)
- `frontend/src/router/index.tsx` — adds `/mentor/dashboard`, `/mentor/analytics`, `/mentor/students` routes

**Empty states:** no students registered → "Поделитесь invite-ссылкой →" with generated link. No submissions for topic → placeholder row. Dashboard with no tasks → "Создайте первую задачу →".

**Analytics data is not real-time:** all data fetched on page load via TanStack Query (no SSE, per PRD specification). Stale-while-revalidate is acceptable.

**Boundaries:** No export/download. No cross-topic rollup charts. No real-time submission monitoring. Monaco in CodeViewerModal is read-only — no editing from analytics view.