---
stepsCompleted: [1, 2, 3, 4, 5, 6, 7, 8]
inputDocuments:
  - 'docs/prd.md'
  - 'docs/ux-design-specification.md'
  - 'docs/analysis/research/technical-web-code-editor-research-2026-03-11.md'
  - 'docs/analysis/research/market-competitive-analysis-research-2026-03-11.md'
workflowType: 'architecture'
lastStep: 8
status: 'complete'
completedAt: '2026-03-12'
project_name: 'codeLearnPlatform'
user_name: 'Stepan'
date: '2026-03-12'
---

# Architecture Decision Document — codeLearnPlatform

**Author:** Stepan
**Date:** 2026-03-12

---

## Project Context Analysis

### Requirements Overview

**Functional Requirements:**

51 функциональных требований в 9 категориях:

| Категория | FRs | Архитектурная сложность |
|-----------|-----|------------------------|
| Аутентификация и доступ | FR1-4 | Низкая — JWT + invite tokens |
| Каталог и навигация | FR5-8 | Низкая — CRUD + aggregations |
| Решение задач (ученик) | FR9-18 | **Высокая** — Monaco, Judge0, SSE |
| Создание задач (ментор) | FR19-29 | **Высокая** — AI async, валидация |
| Markdown-импорт / Pipeline | FR30-35 | **Высокая** — парсинг, очередь, SSE |
| Аналитика (ментор) | FR36-39, FR50 | Средняя — SQL aggregations |
| AI-интеграция | FR40-42, FR47 | **Высокая** — внешний CLI, async |
| Sandbox (Judge0) | FR43-46, FR48-49 | **Высокая** — очередь, изоляция, SSE |
| Управление контентом | FR51 | Низкая — CRUD topics |

**Non-Functional Requirements:**

| Категория | Ключевые требования |
|-----------|---------------------|
| Performance | Sandbox ≤ 5 сек P95, API ≤ 500 мс, Monaco ≤ 3 сек |
| Security | cgroups+namespaces, JWT, bcrypt, invite tokens, 64KB limit |
| Scalability | Горизонтальный Judge0, очередь при перегрузке, 10K+ submissions |
| Reliability | Uptime 99%, SSE reconnect ≤ 5 сек, no submission loss |
| Integration | AI-абстракция (смена провайдера без изменений), Monaco CDN |
| Observability | Логирование с контекстом, sandbox failures отдельно |

**Scale & Complexity:**

- Primary domain: Full-stack web SPA + async integrations
- Complexity level: **Medium-High** (две внешние системы, SSE, async queue)
- Component count: ~7 основных компонентов

### Technical Constraints & Dependencies

1. **Monaco Editor** — только через `@monaco-editor/react` CDN, no LSP на MVP
2. **Judge0** — self-hosted CE (Docker), изоляция cgroups+namespaces
3. **Gemini CLI** — CLI-инструмент, не HTTP API. Вызов через child process
4. **HTTP only** — HTTPS не требуется для MVP (внутреннее использование)
5. **Desktop-only** — ученик 1024px min, ментор 1280px min
6. **No mobile** — Monaco не работает на мобильных

### Cross-Cutting Concerns Identified

1. **Аутентификация и авторизация** — все защищённые эндпоинты, ролевое разделение
2. **SSE-соединения** — sandbox results + pipeline statuses, reconnect logic
3. **Async queue** — Judge0 submissions + AI generation (не блокировать HTTP)
4. **Error handling** — graceful degradation для Gemini CLI offline, Judge0 overload
5. **Logging** — контекст на каждом запросе (user, action), sandbox failures отдельно
6. **Data validation** — 64KB submission limit, markdown parse errors с номером строки

---

## Starter Template Evaluation

### Primary Technology Domain

**Full-stack web application:** React SPA (frontend) + Node.js REST API (backend). Monorepo.

PRD явно указывает: React + Monaco Editor на фронтенде. Бэкенд — TBD, определяется здесь.

### Starter Options Considered

**Frontend:**
- `create vite@latest` с React + TypeScript — минимальный, быстрый, гибкий
- `create-react-app` — устарел, исключён
- Next.js — избыточен (нет SSR-нужды, SPA)

**Backend:**
- Express.js + TypeScript — проверенный, минималистичный
- Fastify + TypeScript — быстрее Express, встроенная валидация, хорошая TypeScript поддержка
- NestJS — слишком тяжёлый для solo dev, overhead

**Выбор:** Vite + React (frontend) + Fastify (backend), monorepo.

### Selected Starter

**Monorepo:** один репозиторий, два самостоятельных пакета.

**Initialization Commands:**

```bash
# Monorepo root
mkdir codelearn-platform && cd codelearn-platform
git init
npm init -y

# Frontend
npm create vite@latest frontend -- --template react-ts

# Backend
mkdir backend && cd backend
npm init -y
npm install fastify @fastify/cors @fastify/jwt fastify-plugin
npm install -D typescript ts-node nodemon @types/node

# Database
npm install prisma @prisma/client
npx prisma init
```

### Architectural Decisions Provided by Starter

**Language & Runtime:** TypeScript на обоих концах. Единый язык = меньше переключений контекста для solo dev.

**Styling Solution:** CSS custom properties (из UX-спецификации) + vanilla CSS. Без UI-фреймворков.

**Build Tooling:** Vite для frontend (быстрый HMR), ts-node/tsc для backend.

**Testing Framework:** Vitest (frontend, совместим с Vite), Jest (backend).

**Code Organization:** Feature-based структура в обоих пакетах.

**Development Experience:** Vite dev server (frontend :5173), Fastify dev server (backend :3000).

---

## Core Architectural Decisions

### Decision Priority Analysis

**Critical Decisions (Block Implementation):**
- Database: PostgreSQL + Prisma ✅
- Auth: JWT + bcrypt ✅
- API: REST + JSON ✅
- Real-time: SSE ✅
- Queue: PostgreSQL-based (no Redis) ✅
- AI integration: Child process абстракция ✅
- Judge0: Self-hosted CE via Docker ✅

**Important Decisions (Shape Architecture):**
- Monorepo structure ✅
- TypeScript everywhere ✅
- Feature-based code organization ✅
- Prisma ORM ✅

**Deferred Decisions (Post-MVP):**
- Redis (понадобится при масштабировании очереди)
- WebSocket (SSE достаточно для MVP)
- Microservices (монолит оптимален для solo dev)
- HTTPS / TLS termination
- CDN для static assets

### Data Architecture

**Database: PostgreSQL**
- Реляционные данные (пользователи, задачи, решения, тесты) — естественная нормализация
- Мощные агрегации для аналитики ментора без дополнительных инструментов
- JSON columns для хранения test results и AI-generated content

**ORM: Prisma**
- Type-safe queries — меньше runtime ошибок
- Automated migrations — удобно для solo dev
- Prisma Client генерирует типы из схемы

**Queue: PostgreSQL (без Redis)**
- Таблица `submission_queue` с polling каждые 1-2 сек
- Достаточно для MVP масштаба (≤ 30 одновременных)
- Redis добавляется в Growth фазе при необходимости
- Transient failures → retry с экспоненциальным backoff (NFR23)

**Caching:** Нет на MVP. Аналитика не требует real-time (обновление при загрузке страницы).

**Data Validation:** Zod схемы на входе каждого эндпоинта.

### Authentication & Security

**JWT Configuration:**
- Access token: 15 минут, содержит `userId`, `role`
- Refresh token: 7 дней, хранится в httpOnly cookie
- Invite token: одноразовый UUID, хранится в DB, инвалидируется после использования (NFR9)

**Password:** bcrypt с saltRounds=12 (NFR10)

**Role-Based Access Control:**
- Middleware `requireAuth` — проверка JWT на каждом защищённом роуте
- Middleware `requireRole('mentor')` — блокирует ученика на менторских эндпоинтах (NFR12)

**Submission Security:**
- Максимальный размер: 64KB на запрос (NFR14)
- Multipart/form-data для Markdown-файлов: максимум 200KB

**Judge0 Security:**
- Сетевая изоляция через Docker network (Judge0 не доступен снаружи)
- cgroups: memory_limit=256MB, cpu_time_limit=10сек, max_processes=64 (NFR7, NFR13)

### API & Communication Patterns

**API Style:** REST, JSON

**Versioning:** `/api/v1/` — все эндпоинты версионированы.

**Основные группы эндпоинтов:**
```
POST   /api/v1/auth/register       — регистрация по invite
POST   /api/v1/auth/login          — вход
POST   /api/v1/auth/refresh        — обновление токена

GET    /api/v1/topics              — список тем
GET    /api/v1/tasks               — каталог задач (с фильтром по теме)
GET    /api/v1/tasks/:id           — детали задачи

POST   /api/v1/submissions         — отправить код (ученик)
GET    /api/v1/submissions/sse     — SSE stream результатов (ученик)
GET    /api/v1/tasks/:id/solutions — анонимные решения (после решения)

POST   /api/v1/mentor/tasks        — создать задачу
PUT    /api/v1/mentor/tasks/:id    — обновить задачу
POST   /api/v1/mentor/tasks/:id/generate-solution   — AI генерация решения
POST   /api/v1/mentor/tasks/:id/generate-tests      — AI генерация тестов
POST   /api/v1/mentor/tasks/:id/validate            — валидация тестов
POST   /api/v1/mentor/tasks/:id/publish             — публикация

POST   /api/v1/mentor/import       — загрузить Markdown
GET    /api/v1/mentor/import/sse   — SSE stream pipeline статусов

GET    /api/v1/mentor/analytics/dashboard   — сводка
GET    /api/v1/mentor/analytics/students    — список учеников
GET    /api/v1/mentor/analytics/topic/:id   — матрица учеников × задачи
GET    /api/v1/mentor/analytics/solution/:submissionId — конкретное решение

GET    /api/v1/health              — health check (NFR18)
```

**SSE Pattern:**
- Один `GET /api/v1/submissions/sse` соединяется при открытии страницы редактора
- Результат привязан к `userId` через JWT в query param или Authorization header
- Reconnect на клиенте через `EventSource` с обработкой `onerror`
- При reconnect: запрос последнего результата через `GET /api/v1/submissions/:id/result`
- Pipeline SSE аналогично — `GET /api/v1/mentor/import/sse`

**Error Response Format:**
```json
{
  "error": {
    "code": "VALIDATION_ERROR",
    "message": "Submission size exceeds 64KB limit",
    "details": {}
  }
}
```

**Success Response:**
```json
{
  "data": { ... },
  "meta": { "total": 10, "page": 1 }
}
```

### Frontend Architecture

**State Management:** React Query (TanStack Query) для server state. Минимум локального state через React hooks. Без Redux/Zustand на MVP.

**Routing:** React Router v7. Protected routes через wrapper компонент.

**Component Architecture:** Feature-based. Каждая фича (`catalog`, `editor`, `mentor-dashboard`, etc.) — самостоятельная директория.

**Monaco Editor:** `@monaco-editor/react` с lazy loading (только на странице редактора). Тема `vs-dark`, язык `java`.

**SSE на клиенте:**
```typescript
// Паттерн переподключения
const connectSSE = (url: string) => {
  const es = new EventSource(url);
  es.onerror = () => {
    es.close();
    setTimeout(() => connectSSE(url), 2000); // reconnect через 2 сек
  };
  return es;
};
```

**Code Splitting:** Monaco загружается только при переходе на страницу редактора (`React.lazy` + `Suspense`).

### Infrastructure & Deployment

**Docker Compose (MVP):**
```yaml
services:
  frontend:   Nginx serving Vite build
  backend:    Node.js Fastify
  db:         PostgreSQL 16
  judge0:     Judge0 CE
  judge0-workers: Judge0 workers (можно масштабировать replicas)
```

**CI/CD:** GitHub Actions — lint + test + build на push.

**Environment Config:**
- `.env` файлы (не коммитить)
- `.env.example` в репозитории
- Разные окружения: `development`, `production`

**Monitoring:** Структурированные JSON-логи → stdout. `GET /api/v1/health` для uptime мониторинга.

**Backup:** PostgreSQL dump через cron, минимум ежедневно.

---

## Implementation Patterns & Consistency Rules

### Naming Patterns

**Database Naming (snake_case):**
```sql
-- Таблицы: snake_case, plural
users, tasks, submissions, topics, invite_tokens, submission_queue

-- Колонки: snake_case
user_id, created_at, starter_code, reference_solution
is_published, attempt_count, viewed_reference

-- Foreign keys: {table_singular}_id
user_id, task_id, topic_id
```

**API Naming:**
```
-- Эндпоинты: /kebab-case, plural resources
GET  /api/v1/tasks
GET  /api/v1/tasks/:taskId
POST /api/v1/mentor/tasks

-- Route params: camelCase
:taskId, :submissionId, :userId

-- Query params: camelCase
?topicId=1&difficulty=easy&page=1
```

**TypeScript Naming:**
```typescript
// Interfaces/Types: PascalCase
interface Task { ... }
type TaskStatus = 'draft' | 'published'

// Variables/Functions: camelCase
const taskId = params.taskId
async function getTaskById(id: string): Promise<Task>

// Constants: SCREAMING_SNAKE_CASE
const MAX_SUBMISSION_SIZE = 64 * 1024
const JWT_EXPIRY = '15m'

// Files: kebab-case
task-service.ts, submission-controller.ts, use-task-data.ts

// React Components: PascalCase files
TaskCard.tsx, MonacoEditor.tsx
```

**Database Task Statuses (строго эти значения):**
```
draft | imported | generating_solution | solution_ready |
generating_tests | tests_ready | ready_for_review | published
```

**Task Types (строго эти значения):**
```
from_scratch | completion | bug_fix
```

**Difficulty Values:**
```
easy | medium | hard
```

### Structure Patterns

**Backend — Feature-based организация:**
```
src/
  features/
    auth/          — routes, service, types
    tasks/         — routes, service, types
    submissions/   — routes, service, types, queue
    analytics/     — routes, service
    ai/            — service (абстракция Gemini)
    sandbox/       — service (Judge0 client)
    import/        — service (Markdown parser), routes
  shared/
    middleware/    — auth, role, validate
    errors/        — AppError, error handler
    logger/        — structured logger
    database/      — Prisma client singleton
  app.ts           — Fastify instance setup
  server.ts        — listen
```

**Frontend — Feature-based:**
```
src/
  features/
    auth/          — pages, components, hooks, api
    catalog/       — pages, components, hooks, api
    editor/        — pages, components (Monaco), hooks, api, sse
    mentor/
      dashboard/
      task-create/
      task-list/
      import/
      analytics/
  components/
    shared/        — Button, Badge, Modal, ProgressBar
  lib/
    api.ts         — axios/fetch wrapper с auth header
    sse.ts         — SSE utility
    auth.ts        — token management
  router/          — React Router config, protected routes
  App.tsx
  main.tsx
```

**Тесты:**
- Backend: `__tests__/` рядом с файлом (co-located) или `tests/` в корне пакета
- Frontend: `*.test.tsx` co-located с компонентом
- E2E: `e2e/` в корне репозитория

### Format Patterns

**API Response Wrapper (обязательный):**
```typescript
// Успех
{ "data": T, "meta"?: { total: number, page: number } }

// Ошибка
{ "error": { "code": string, "message": string, "details"?: object } }
```

**Error Codes (строки, не числа):**
```
UNAUTHORIZED, FORBIDDEN, NOT_FOUND, VALIDATION_ERROR,
SUBMISSION_TOO_LARGE, AI_UNAVAILABLE, SANDBOX_TIMEOUT,
SANDBOX_QUEUE_FULL, INVALID_INVITE_TOKEN
```

**Timestamps:** ISO 8601 строки во всех JSON-ответах (`"2026-03-12T10:00:00.000Z"`). Prisma автоматически.

**Boolean fields:** `true`/`false`, никогда `0`/`1`.

**Pagination:** `?page=1&limit=20`. Response: `meta: { total, page, limit, totalPages }`.

### Communication Patterns

**SSE Event Format:**
```typescript
// Sandbox result event
event: sandbox_result
data: {"submissionId":"uuid","status":"accepted","passedTests":12,"totalTests":12,"compilationError":null,"testResults":[...]}

// Pipeline status event
event: pipeline_status
data: {"taskId":"uuid","status":"ready_for_review","title":"Task name"}

// Keep-alive (каждые 30 сек)
event: ping
data: {}
```

**AI Service Interface (абстракция):**
```typescript
interface AIService {
  generateSolution(taskDescription: string, taskType: TaskType, starterCode?: string): Promise<string>
  generateTests(taskDescription: string, referenceSolution: string): Promise<string>
  isAvailable(): Promise<boolean>
}
// Реализация: GeminiCLIService (вызов child process)
// При isAvailable() === false → ментор видит "AI недоступен, создайте вручную" (NFR19)
```

**Judge0 Client Interface:**
```typescript
interface SandboxService {
  submit(code: string, testCode: string): Promise<string>  // returns submissionToken
  getResult(token: string): Promise<SandboxResult>
  checkHealth(): Promise<boolean>
}
```

**Queue Pattern (submission_queue table):**
```sql
CREATE TABLE submission_queue (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  user_id UUID NOT NULL,
  task_id UUID NOT NULL,
  code TEXT NOT NULL,
  status VARCHAR(20) DEFAULT 'pending', -- pending | processing | completed | failed
  judge0_token VARCHAR(255),
  result JSONB,
  attempts INT DEFAULT 0,
  created_at TIMESTAMPTZ DEFAULT NOW(),
  updated_at TIMESTAMPTZ DEFAULT NOW()
);
```
- Worker polling каждые 1 сек (`SELECT ... WHERE status='pending' FOR UPDATE SKIP LOCKED`)
- Max retries: 3 с задержкой 2сек, 4сек, 8сек (exponential backoff)

### Process Patterns

**Error Handling:**
```typescript
// Все ошибки — через AppError класс
class AppError extends Error {
  constructor(
    public code: string,
    public message: string,
    public statusCode: number,
    public details?: object
  ) { super(message) }
}

// Fastify error handler ловит все → форматирует в стандартный ответ
// Неизвестные ошибки → 500, логируются со стек-трейсом
```

**Loading States (Frontend):**
```typescript
// React Query states: isLoading, isError, data
// SSE states: 'connecting' | 'connected' | 'reconnecting' | 'error'
// Submission states: 'idle' | 'submitting' | 'waiting' | 'done'
```

**Async AI Generation Pattern:**
```
POST /generate-solution → немедленный ответ 202 Accepted с jobId
Backend: child_process.spawn('gemini', [...]) в background
По завершении: обновление task в DB
SSE: событие pipeline_status с новым статусом
Frontend: React Query refetch при получении события
```

### Enforcement Guidelines

**All AI Agents MUST:**
- Использовать только указанные статусы задач, типы, сложности (строго из enum)
- Возвращать ответы строго в формате `{ data: T }` или `{ error: ... }`
- Использовать AppError для всех ожидаемых ошибок
- Проверять JWT middleware на ВСЕХ защищённых роутах
- Никогда не хранить пароли в открытом виде
- Всегда проверять роль перед менторскими операциями
- Логировать sandbox failures в отдельный logger namespace

---

## Project Structure & Boundaries

### Complete Project Directory Structure

```
codelearn-platform/
├── README.md
├── package.json              # monorepo root scripts
├── docker-compose.yml        # все сервисы для разработки
├── docker-compose.prod.yml   # production overrides
├── .env.example
├── .gitignore
├── .github/
│   └── workflows/
│       └── ci.yml            # lint + test + build
│
├── frontend/
│   ├── package.json
│   ├── vite.config.ts
│   ├── tsconfig.json
│   ├── index.html
│   ├── .env.example
│   ├── public/
│   │   └── favicon.ico
│   └── src/
│       ├── main.tsx
│       ├── App.tsx
│       ├── router/
│       │   ├── index.tsx           # Router config
│       │   └── ProtectedRoute.tsx  # Auth wrapper
│       ├── features/
│       │   ├── auth/
│       │   │   ├── pages/
│       │   │   │   ├── LoginPage.tsx
│       │   │   │   └── RegisterPage.tsx
│       │   │   ├── components/
│       │   │   │   └── AuthForm.tsx
│       │   │   ├── hooks/
│       │   │   │   └── useAuth.ts
│       │   │   └── api.ts
│       │   ├── catalog/
│       │   │   ├── pages/
│       │   │   │   └── CatalogPage.tsx
│       │   │   ├── components/
│       │   │   │   ├── TaskCard.tsx
│       │   │   │   ├── TopicSection.tsx
│       │   │   │   └── TopicProgressBar.tsx
│       │   │   ├── hooks/
│       │   │   │   └── useCatalog.ts
│       │   │   └── api.ts
│       │   ├── editor/
│       │   │   ├── pages/
│       │   │   │   ├── PreviewPage.tsx
│       │   │   │   └── EditorPage.tsx
│       │   │   ├── components/
│       │   │   │   ├── MonacoEditorWrapper.tsx  # lazy loaded
│       │   │   │   ├── TaskPanel.tsx
│       │   │   │   ├── TestResultPanel.tsx
│       │   │   │   ├── StuckOverlay.tsx
│       │   │   │   └── SolutionsTab.tsx
│       │   │   ├── hooks/
│       │   │   │   ├── useSubmission.ts
│       │   │   │   └── useSSE.ts
│       │   │   └── api.ts
│       │   └── mentor/
│       │       ├── dashboard/
│       │       │   ├── pages/DashboardPage.tsx
│       │       │   └── components/
│       │       │       ├── StatCards.tsx
│       │       │       └── ActivityFeed.tsx
│       │       ├── task-create/
│       │       │   ├── pages/TaskCreatePage.tsx
│       │       │   └── components/
│       │       │       ├── TaskForm.tsx
│       │       │       └── AIGenerationStatus.tsx
│       │       ├── task-list/
│       │       │   ├── pages/TaskListPage.tsx
│       │       │   └── components/TaskListTable.tsx
│       │       ├── import/
│       │       │   ├── pages/ImportPage.tsx
│       │       │   └── components/
│       │       │       ├── DropZone.tsx
│       │       │       └── PipelineView.tsx
│       │       └── analytics/
│       │           ├── pages/AnalyticsPage.tsx
│       │           └── components/
│       │               ├── StudentTable.tsx
│       │               └── CodeViewerModal.tsx
│       ├── components/
│       │   └── shared/
│       │       ├── Button.tsx
│       │       ├── Badge.tsx
│       │       ├── Modal.tsx
│       │       ├── ProgressBar.tsx
│       │       ├── Sidebar.tsx       # mentor sidebar
│       │       └── TopNav.tsx        # student topnav
│       └── lib/
│           ├── api.ts                # fetch wrapper + auth headers
│           ├── sse.ts                # SSE с reconnect
│           ├── auth.ts               # token storage/management
│           └── constants.ts
│
├── backend/
│   ├── package.json
│   ├── tsconfig.json
│   ├── .env.example
│   ├── prisma/
│   │   ├── schema.prisma
│   │   └── migrations/
│   └── src/
│       ├── server.ts               # listen + graceful shutdown
│       ├── app.ts                  # Fastify instance, plugins, routes
│       ├── features/
│       │   ├── auth/
│       │   │   ├── auth.routes.ts
│       │   │   ├── auth.service.ts
│       │   │   └── auth.types.ts
│       │   ├── tasks/
│       │   │   ├── tasks.routes.ts
│       │   │   ├── tasks.service.ts
│       │   │   └── tasks.types.ts
│       │   ├── topics/
│       │   │   ├── topics.routes.ts
│       │   │   └── topics.service.ts
│       │   ├── submissions/
│       │   │   ├── submissions.routes.ts   # POST submit + GET SSE
│       │   │   ├── submissions.service.ts
│       │   │   ├── submissions.queue.ts    # queue worker (polling)
│       │   │   └── submissions.sse.ts      # SSE manager
│       │   ├── analytics/
│       │   │   ├── analytics.routes.ts
│       │   │   └── analytics.service.ts
│       │   ├── ai/
│       │   │   ├── ai.interface.ts         # AIService interface
│       │   │   └── gemini-cli.service.ts   # child_process реализация
│       │   ├── sandbox/
│       │   │   ├── sandbox.interface.ts    # SandboxService interface
│       │   │   └── judge0.service.ts       # HTTP client для Judge0
│       │   └── import/
│       │       ├── import.routes.ts        # POST + GET SSE
│       │       ├── import.service.ts       # Markdown parser + pipeline
│       │       └── import.sse.ts           # SSE manager
│       └── shared/
│           ├── middleware/
│           │   ├── auth.middleware.ts      # JWT verify
│           │   ├── role.middleware.ts      # requireRole('mentor')
│           │   └── validate.middleware.ts  # Zod validation
│           ├── errors/
│           │   ├── app-error.ts
│           │   └── error-handler.ts        # Fastify error hook
│           ├── logger/
│           │   └── index.ts               # Pino logger (structured JSON)
│           └── database/
│               └── index.ts               # Prisma client singleton
│
└── docker/
    ├── judge0/
    │   └── judge0.conf               # Judge0 configuration
    └── nginx/
        └── nginx.conf                # Static serving + proxy
```

### Prisma Database Schema

```prisma
// Ключевые модели (сокращённо)

model User {
  id           String     @id @default(uuid())
  name         String     @unique
  passwordHash String
  role         Role       @default(STUDENT)
  createdAt    DateTime   @default(now())
  submissions  Submission[]
  @@map("users")
}

model InviteToken {
  id        String   @id @default(uuid())
  token     String   @unique
  usedAt    DateTime?
  createdAt DateTime @default(now())
  @@map("invite_tokens")
}

model Topic {
  id           String @id @default(uuid())
  name         String @unique
  colorToken   String  // e.g. "collections", "streams"
  sortOrder    Int
  tasks        Task[]
  @@map("topics")
}

model Task {
  id                String     @id @default(uuid())
  title             String
  description       String
  type              TaskType   // FROM_SCRATCH | COMPLETION | BUG_FIX
  difficulty        Difficulty // EASY | MEDIUM | HARD
  status            TaskStatus @default(DRAFT)
  starterCode       String?
  referenceSolution String?
  testCode          String?
  topicId           String
  topic             Topic      @relation(fields: [topicId], references: [id])
  sortOrder         Int        @default(0)
  createdAt         DateTime   @default(now())
  updatedAt         DateTime   @updatedAt
  submissions       Submission[]
  @@map("tasks")
}

model Submission {
  id                String           @id @default(uuid())
  userId            String
  taskId            String
  code              String
  status            SubmissionStatus @default(PENDING) // PENDING|PROCESSING|COMPLETED|FAILED
  passedTests       Int?
  totalTests        Int?
  compilationError  String?
  testResults       Json?
  viewedReference   Boolean          @default(false)
  attemptNumber     Int
  judge0Token       String?
  createdAt         DateTime         @default(now())
  user              User             @relation(fields: [userId], references: [id])
  task              Task             @relation(fields: [taskId], references: [id])
  @@map("submissions")
}

enum Role         { STUDENT MENTOR }
enum TaskType     { FROM_SCRATCH COMPLETION BUG_FIX }
enum Difficulty   { EASY MEDIUM HARD }
enum TaskStatus   { DRAFT IMPORTED GENERATING_SOLUTION SOLUTION_READY GENERATING_TESTS TESTS_READY READY_FOR_REVIEW PUBLISHED }
enum SubmissionStatus { PENDING PROCESSING COMPLETED FAILED }
```

### Architectural Boundaries

**API Boundaries:**

| Граница | Метод | Описание |
|---------|-------|---------|
| Student → API | HTTP REST + SSE | Все операции ученика |
| Mentor → API | HTTP REST + SSE | Все менторские операции |
| API → Database | Prisma Client | Только через сервисный слой |
| API → Judge0 | HTTP (internal Docker network) | Только через `SandboxService` |
| API → Gemini CLI | child_process.spawn | Только через `AIService` |
| Frontend → Monaco | CDN script | @monaco-editor/react |

**Component Boundaries:**

- `AuthService` — регистрация, логин, токены. Не знает о задачах.
- `TaskService` — CRUD задач, не знает о submissions и AI.
- `SubmissionService` — постановка в очередь, не знает о UI.
- `AIService` — генерация через Gemini CLI. Не знает о задачах и submissions.
- `SandboxService` — Judge0 клиент. Не знает о бизнес-логике.
- `ImportService` — парсинг Markdown + запуск pipeline. Использует AIService и SandboxService.

**Data Flow:**

```
Student submit code:
  EditorPage → POST /submissions → SubmissionService → submission_queue (DB)
             → Queue Worker → SandboxService → Judge0
             → Judge0 result → Update submission → SSE event → EditorPage

Mentor AI generate:
  TaskCreatePage → POST /generate-solution → AIService.generateSolution()
                → child_process Gemini CLI → Update task.referenceSolution
                → SSE pipeline_status → TaskCreatePage refetch

Markdown import:
  ImportPage → POST /import (multipart) → ImportService.parseMarkdown()
             → Create N tasks (status=IMPORTED) → SSE: N задач созданы
             → Pipeline Worker → For each task: AIService.generate() → SSE updates
             → Mentor reviews in parallel
```

### Integration Points

**External Integrations:**

| Сервис | Тип интеграции | Graceful Degradation |
|--------|----------------|---------------------|
| Judge0 CE | HTTP API (Docker internal) | Очередь при перегрузке, retry 3x |
| Gemini CLI | child_process.spawn | AI-флаг недоступен, ручное создание |
| Monaco Editor | CDN script tag | Блокирующая загрузка только редактора |

---

## Architecture Validation Results

### Coherence Validation ✅

**Decision Compatibility:**
- TypeScript на обоих концах — консистентные типы через shared types при необходимости
- Prisma + PostgreSQL — все аналитические запросы покрываются SQL агрегациями
- SSE + PostgreSQL queue — решают real-time без Redis и WebSocket
- Fastify + Pino — производительность и структурированные логи без overhead

**Pattern Consistency:**
- snake_case в DB, camelCase в TypeScript — стандарт, Prisma обрабатывает автоматически
- REST endpoints соответствуют ресурсам + роли
- AppError → стандартный error handler → единый формат ответа везде

**Structure Alignment:**
- Feature-based структура на обоих концах снижает coupling
- Docker Compose объединяет все сервисы для разработки
- AI и Sandbox — отдельные сервисные модули с interface абстракцией

### Requirements Coverage Validation ✅

**Functional Requirements:**

| Категория FR | Архитектурная поддержка |
|-------------|------------------------|
| FR1-4 Auth | JWT + InviteToken model + middleware |
| FR5-8 Catalog | Task/Topic endpoints + Prisma aggregations |
| FR9-18 Student solve | Monaco CDN + Judge0 queue + SSE + Submission model |
| FR19-29 Task create | Task CRUD + AIService + SandboxService |
| FR30-35 Import | ImportService + ParseMarkdown + Pipeline SSE |
| FR36-39, FR50 Analytics | Analytics routes + SQL aggregations |
| FR40-42, FR47 AI | AIService interface + GeminiCLI + graceful degradation |
| FR43-49 Sandbox | SandboxService + Judge0 + queue + SSE + retry |
| FR51 Topics | Topic CRUD |

**Non-Functional Requirements:**

| NFR | Решение |
|-----|---------|
| NFR1 Sandbox ≤5сек | Judge0 workers + queue не блокирует |
| NFR2 FCP ≤2сек | Vite build + CDN + code splitting |
| NFR3 Monaco ≤3сек | lazy load только на editor page |
| NFR4 API ≤500мс | Fastify + Prisma (indexed queries) |
| NFR5 AI <30сек async | child_process + SSE notification |
| NFR6 MD parse ≤5сек | Synchronous parser в ImportService |
| NFR7 Sandbox isolation | Judge0 Docker + cgroups config |
| NFR8-10 Auth/Passwords | JWT + bcrypt(12) + httpOnly cookie |
| NFR11-12 Access control | RequireAuth + RequireRole middleware |
| NFR13 Timeout | Judge0 cpu_time_limit=10 |
| NFR14 64KB limit | Fastify body limit config |
| NFR15-16 Scale | Docker replicas для workers |
| NFR17 DB capacity | PostgreSQL + индексы на hot paths |
| NFR18 Uptime 99% | Health endpoint + Docker restart: always |
| NFR19 AI fallback | isAvailable() check + UI fallback |
| NFR20 Queue | submission_queue table + worker |
| NFR21 No data loss | PostgreSQL транзакции |
| NFR22 SSE reconnect ≤5сек | EventSource reconnect + result refetch |
| NFR23 Transient failures | Retry 3x с backoff |
| NFR24 AI abstraction | AIService interface |
| NFR25 Monaco CDN | @monaco-editor/react default CDN |
| NFR26-27 Logging | Pino structured + sandbox namespace |

### Gap Analysis Results

**Нет критических пробелов.** Все 51 FR и 27 NFR имеют архитектурную поддержку.

**Minor gaps (не блокируют MVP):**
1. Детальная схема Prisma для RefreshToken — нужна при реализации auth
2. Конкретный формат промпта для Gemini CLI — в AIService.generateSolution()
3. Конкретный Judge0 API endpoint конфигурация — в judge0.service.ts

Эти детали определяются при имплементации соответствующих stories.

### Architecture Completeness Checklist

**✅ Requirements Analysis**
- [x] Проект контекст проанализирован
- [x] Масштаб и сложность оценены (Medium-High)
- [x] Технические ограничения определены
- [x] Cross-cutting concerns задокументированы

**✅ Architectural Decisions**
- [x] Критические решения документированы (DB, Auth, API, Queue, AI, Sandbox)
- [x] Tech stack полностью определён
- [x] Integration patterns определены
- [x] Performance требования учтены

**✅ Implementation Patterns**
- [x] Naming conventions установлены (DB, API, TypeScript)
- [x] Structure patterns определены
- [x] Communication patterns специфицированы
- [x] Process patterns задокументированы

**✅ Project Structure**
- [x] Полная директорная структура определена
- [x] Component boundaries установлены
- [x] Integration points замаплены
- [x] Requirements → Structure mapping завершён

### Architecture Readiness Assessment

**Overall Status:** READY FOR IMPLEMENTATION ✅

**Confidence Level:** High

**Key Strengths:**
1. Boring technology stack — PostgreSQL, REST, TypeScript. Надёжно, знакомо, без сюрпризов
2. Чёткая абстракция AI и Sandbox — смена провайдера не ломает систему
3. SSE + DB queue — minimal complexity для real-time без Redis/WebSocket на MVP
4. Monorepo с TypeScript — solo dev работает эффективно
5. Feature-based structure — каждая фича изолирована, AI-агенты не конфликтуют

**Areas for Future Enhancement:**
1. Redis для очереди при росте > 50 одновременных пользователей
2. Java LSP (Eclipse JDT LS) для автокомплита в Growth фазе
3. HTTPS/TLS при выходе в продакшн
4. Metrics (Prometheus/Grafana) для production мониторинга

### Implementation Handoff

**For AI Agents:**
Этот документ — единственный источник истины для технических решений. Следовать всем решениям, паттернам и структуре точно как задокументировано. При конфликте между requirements и этим документом — обращаться к Stepan.

**First Implementation Priority:**
```bash
# 1. Инициализация monorepo
mkdir codelearn-platform && cd codelearn-platform
git init

# 2. Создание frontend
npm create vite@latest frontend -- --template react-ts

# 3. Создание backend
mkdir backend && cd backend && npm init -y

# 4. Установка backend зависимостей
npm install fastify @fastify/cors @fastify/jwt fastify-plugin zod prisma @prisma/client pino
npm install -D typescript ts-node @types/node nodemon

# 5. Docker Compose с PostgreSQL и Judge0
# → docker-compose.yml
```

**Development Sequence:**
1. Monorepo + Docker Compose setup (PostgreSQL + Judge0)
2. Prisma schema + migrations
3. Auth (register/login/JWT)
4. Topics + Tasks CRUD (ментор)
5. Catalog (ученик)
6. Submissions + Judge0 queue + SSE
7. Monaco Editor integration
8. AI generation (Gemini CLI)
9. Markdown import + pipeline
10. Analytics

---

## Architecture Completion Summary

### Workflow Completion

**Architecture Decision Workflow:** COMPLETED ✅
**Total Steps Completed:** 8
**Date Completed:** 2026-03-12
**Document Location:** docs/architecture.md

### Final Architecture Deliverables

**📋 Complete Architecture Document**
- Все технические решения задокументированы
- Implementation patterns предотвращают конфликты между AI-агентами
- Полная структура проекта — все файлы и директории
- Mapping requirements → архитектурные компоненты
- Валидация подтверждает cohesion и completeness

**🏗️ Implementation Ready Foundation**
- ~25 архитектурных решений принято
- 8 категорий паттернов определено
- 7 основных компонентов специфицировано
- 51 FR + 27 NFR полностью покрыты

**📚 AI Agent Implementation Guide**
- TypeScript везде — единый стек
- Naming conventions предотвращают конфликты
- Feature-based structure — изолированные зоны ответственности
- Interface abstractions для AI и Sandbox

### Quality Assurance Checklist

**✅ Architecture Coherence**
- [x] Все решения работают вместе без конфликтов
- [x] Technology choices совместимы
- [x] Patterns поддерживают архитектурные решения
- [x] Structure соответствует всем выборам

**✅ Requirements Coverage**
- [x] Все functional requirements поддержаны
- [x] Все non-functional requirements учтены
- [x] Cross-cutting concerns обработаны
- [x] Integration points определены

**✅ Implementation Readiness**
- [x] Решения конкретны и actionable
- [x] Patterns предотвращают agent conflicts
- [x] Structure полная и однозначная
- [x] Примеры предоставлены для ключевых паттернов

---

**Architecture Status:** READY FOR IMPLEMENTATION ✅

**Next Phase:** Create Epics & Stories → Sprint Planning → Implementation

**Document Maintenance:** Обновлять этот документ при крупных технических решениях в процессе реализации.
