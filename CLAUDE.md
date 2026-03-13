# codeLearnPlatform

## Project Description
Веб-платформа для практики Java-программирования. Ментор создаёт задачи (3 типа: код с нуля, дополнение, исправление), AI (Gemini CLI) генерирует эталонное решение и JUnit-тесты. Ученики решают в Monaco Editor, проверка через Judge0 sandbox за 3-5 сек.

## Tech Stack (planned)
- Frontend: SPA, React, Monaco Editor (@monaco-editor/react, CDN loader)
- Backend: TBD (определяется на этапе архитектуры)
- Sandbox: Judge0 (cgroups + namespaces, 10 sec timeout, 256 MB)
- AI: Gemini CLI (async, <30 sec)
- Auth: JWT + refresh tokens, invite-link registration
- Real-time: SSE (sandbox results + smart pipeline statuses)
- Desktop-only: student min 1024px, mentor 1280px

## Development Model
Solo developer (Stepan) + AI (Claude Code Opus 4.6). No team.

## Communication
- Language: Русский
- Documents: Русский

## BMM Workflow Progress
### Completed
- Phase 0 Discovery: brainstorm, research (technical + market), product brief
- Phase 1 Planning: PRD (docs/prd.md) — 51 FR, 27 NFR, 5 user journeys

### In Progress
- Phase 1 Planning: UX Design — gap analysis done, prototypes need work
  - See docs/ux-work-plan.md for detailed plan

### Not Started
- Phase 2: Architecture, Epics & Stories, Test Design, Implementation Readiness
- Phase 3: Sprint Planning, Implementation

## Key Documents
- PRD: docs/prd.md
- Product Brief: docs/analysis/product-brief-codeLearnPlatform-2026-03-11.md
- Research: docs/analysis/research/
- Student Prototype: docs/ux-design-directions.html
- Workflow Status: docs/bmm-workflow-status.yaml
- UX Work Plan: docs/ux-work-plan.md
