# UX Design — Plan & Status

**Date:** 2026-03-11
**Phase:** Phase 1 Planning → UX Design
**Input:** docs/prd.md (51 FR, 27 NFR), docs/ux-design-directions.html (student prototype), docs/mentor-prototype.html (mentor prototype)

---

## Current Status

Этап 1 (ученик) и Этап 2 (ментор) завершены. Оба прототипа готовы. Следующий шаг — Этап 3: UX-документация.

---

## Gap-анализ: Ученический прототип vs PRD

### Покрыто (OK)

| FR | Описание | Экран |
|----|----------|-------|
| FR5 | Каталог по темам | pageCatalog |
| FR6 | Прогресс-бар по теме | pageCatalog + pageProfile |
| FR7 | Описание, тип, сложность | pagePreview + task-panel |
| FR9 | IDE-подобный редактор с подсветкой | pageEditor (textarea + custom highlight) |
| FR10 | Отправка + результат 3-5 сек | submitCode + queue overlay |
| FR11 | Количество пройденных/непройденных тестов | testBadge, test items |
| FR17 | Анонимные решения после решения | pageSolutions |

### Частично покрыто

| FR | Описание | Проблема |
|----|----------|----------|
| FR8 | Фильтрация по теме | Поиск disabled, фильтр по теме отсутствует |
| FR12 | Ошибки компиляции | Только "Компиляция успешна", нет состояния ошибки |
| FR13 | 3 типа задач | Бейджи в каталоге есть, но editor одинаковый для всех типов |
| FR15 | "Застрял?" после 1 попытки | stuckHint есть, но ведёт в каталог вместо показа решения |
| FR18 | Отслеживание попыток | Внутренне есть submitState, не показывается ученику |
| FR48 | Очередь sandbox | Overlay есть, но нет реального состояния "позиция в очереди" |

### Отсутствует

| FR | Описание | Критичность |
|----|----------|-------------|
| FR1-3 | Login / Регистрация по invite / Вход | Критично |
| FR4 | Разделение ролей (ментор/ученик) | Критично |
| FR14 | Стартовый код для дополнение/исправление | Важно |
| FR16 | Просмотр эталонного решения через "Застрял?" | Важно |

### Менторский интерфейс — полностью отсутствует

| FR | Описание |
|----|----------|
| FR1 | Генерация invite-ссылки |
| FR19-29 | Создание задачи (адаптивная форма, AI-генерация, валидация, публикация) |
| FR30-35 | Markdown-импорт, smart pipeline, статусы черновиков |
| FR36-39, FR50 | Аналитика (сводка, таблица, просмотр решений, список учеников) |
| FR40-42, FR47 | AI-интеграция UI |
| FR51 | Управление темами |

---

## Plan

### Этап 1: Доработка ученического прототипа

**Новые экраны:**
- [x] Login — вход по имени/паролю (FR3)
- [x] Register — регистрация по invite-ссылке (FR2)

**Доработка существующих экранов:**
- [x] pageEditor — состояние ошибки компиляции (FR12) — функция showCompilationError()
- [ ] pageEditor — стартовый код для типов "дополнение"/"исправление" (FR14)
- [x] pageEditor — "Застрял?" → показать эталонное решение (FR15-16) — модальное окно
- [x] pageEditor — счётчик попыток видимый (FR18)
- [ ] pageCatalog — фильтр по теме (FR8)

### Этап 2: Создание менторского прототипа

**Файл:** docs/mentor-prototype.html (2156 строк, 7 страниц)

**Экраны:**
- [x] Dashboard/аналитика — сводка активности, лента, quick actions (FR36)
- [x] Таблица ученики × задачи по теме (FR37) — в pageStudents expandable detail
- [x] Список учеников с датой визита и статистикой (FR50) — pageStudents
- [x] Просмотр конкретного решения ученика (FR38) — code viewer modal
- [ ] Статистика по задаче (FR39) — частично в pageTaskList (solve count, avg attempts)
- [x] Создание задачи — адаптивная форма по типу (FR19-22) — pageTaskCreate
- [x] AI-генерация решения + тестов с состояниями (FR23-26, FR40-42) — pageTaskCreate
- [x] Валидация + публикация (FR27-28) — pageTaskCreate
- [x] Черновики + статусы (FR29, FR34) — pageTaskList + pageImport
- [x] Markdown-импорт + smart pipeline (FR30-35) — pageImport
- [x] Управление темами (FR51) — pageTopics
- [x] Генерация invite-ссылки (FR1) — pageInvite
- [ ] Graceful degradation UI (FR47) — AI unavailable state (minor, post-MVP UX)

### Этап 3: UX-документация

- [ ] UX-спецификация на основе финальных прототипов (workflow create-ux-design)
- [ ] Information architecture
- [ ] Screen inventory с FR-маппингом
- [ ] Interaction patterns
- [ ] Design tokens (из прототипа уже есть :root variables)
- [ ] Edge cases и error states

---

## Design Tokens (из прототипа)

Прототип уже определяет дизайн-систему в CSS variables:
- Цвета: dark theme (bg-base: #1a1b26, accent: #4a78e0, success: #34d399, error: #f87171)
- Типографика: UI — system-ui sans-serif, Code — JetBrains Mono
- Топики по цветам: Collections(orange), Streams(teal), OOP(purple), Exceptions(red), Generics(blue)
- Радиусы, тени, transitions определены

Менторский прототип должен использовать те же токены для консистентности.
