# Ralph Issues — codeLearnPlatforrm прогон 2026-03-14

Зафиксировано после анализа прогона (9 run, 18 коммитов, 7/8 задач).

**Все 4 проблемы исправлены 2026-03-14. Изменения в bmad-ralph:**
- `runner/prompts/execute.md` — Issues 1, 2
- `runner/runner.go:InjectFeedback` — Issue 6
- `runner/runner.go` (auto-distill at startup) — Issue 3

---

## Issue 1: Claude тратит ходы на чтение вместо реализации [КРИТИЧНО]

**Статус:** ✅ Реализовано 2026-03-14
**Стоимость:** $4.25 за 5 попыток на задачу 8, 0 deliverables

**Симптом:** Каждый execute-сессия тратит 10–15 tool calls (50–75% бюджета) на повторное
чтение sprint-tasks.md, architecture.md, package.json, tsconfig — файлов, которые не
менялись между попытками. На реализацию (mkdir + Write + commit) ходов не остаётся.

**Задача 8 (ci.yml + robots.txt):** нужно 5 tool calls, потрачено 19–24 за попытку.
Паттерн: Read(sprint-tasks) → Read(arch) → Read(packages) × 3 → Write(тест) → LEARNINGS → прерывание.

**Корневая причина:** execute.md строка 5 явно говорит "Read sprint-tasks.md", хотя Runner
уже нашёл задачу и передал её через `__TASK_CONTENT__`. Claude читает файл чтобы найти
задачу, которую Ralph уже нашёл. Задачу помечает выполненной не Claude, а Runner через
reconcile по маркеру [task:HASH] в коммите — так что Claude вообще не нужен sprint-tasks.md.

**Согласованный фикс (6 изменений в execute.md):**
1. `__TASK_CONTENT__` → в строку 1-3 (сейчас строка 72 из 131 — «мёртвая зона» внимания)
2. Удалить "Read the file sprint-tasks.md" — корневая причина
3. Заменить Self-Directing Instructions на 4-5 шаговый numbered workflow
4. D3 переписать позитивно: "Первый tool call = Write/Edit. Читай только файлы из задачи."
5. Удалить `__FORMAT_CONTRACT__` (агенту не нужен формат файла чтобы реализовать задачу)
6. Добавить budget awareness: "У тебя ~N tool calls. Трать их на написание и тестирование."

**Источники:** Lost in the Middle (TACL 2024), Pink Elephant / 16x Engineer, Anthropic best practices,
Cognition/Devin "context anxiety". Deep-research отчёт: C:/Users/Stepan/Documents/RalphExecutePrompt_Research_20260314/

---

## Issue 2: LEARNINGS.md не применяется на следующей попытке [КРИТИЧНО]

**Статус:** ✅ Реализовано 2026-03-14

**Симптом:** Claude в попытке #4 написал в LEARNINGS.md:
> "Session 5 must skip all reads and go directly to mkdir → Write → test → commit"

Попытка #5 повторила тот же паттерн с 15 tool calls на чтение. Инсайты собираются,
но никогда не применяются.

**Причина:** `__LEARNINGS_CONTENT__` сейчас на строке 19-21 (мёртвая зона внимания),
отформатирован как advisory prose (низкий авторитет) — проигрывает структурным
инструкциям выше ("Read sprint-tasks.md").

**Согласованный фикс (простой):**
Переместить `__LEARNINGS_CONTENT__` сразу после `__TASK_CONTENT__` — до всех инструкций.
Тогда learnings читаются в primacy-зоне и видны агенту до того как он видит workflow.

**Growth (не сейчас):** Динамически встраивать релевантные learnings прямо в шаги
workflow — например, "Session 5 must skip RED" → Step 2: "Если тест уже существует —
пропусти RED". Требует автоматического парсинга LEARNINGS и модификации промпта.
Зафиксировано в bmad-ralph CLAUDE.md как Growth-идея.

---

## Issue 3: LEARNINGS.md раздулся (409 строк, бюджет 200) [ВАЖНО]

**Статус:** ✅ Реализовано 2026-03-14

**Симптом:** Файл в 2× бюджет, содержит ~40% дублирующихся описаний одной и той же
проблемы (5 сессий задачи 8 писали одно и то же). Деградирует качество retrieval.

**Фикс:** При старте run если `OverBudget` → вызвать `AutoDistill` автоматически (WARN + continue при ошибке). Реализовано в runner.go.

---

## Issue 4: Resume-сессии продолжали реализацию вместо извлечения [РЕШЕНО ✅]

**Статус:** Пофикшено в bmad-ralph (коммит fed6321)

**Симптом:** `claude --resume` после max_turns продолжал имплементацию вместо извлечения
инсайтов. Каждый resume стоил $1+.

**Фикс:** Убран `--max-turns` для resume-сессий + усилен промпт (явный запрет на
написание кода, только запись в LEARNINGS.md).

---

## Issue 5: Hydra-loop не самоограничивался [РЕШЕНО ✅]

**Статус:** Пофикшено в bmad-ralph (коммит fed6321)

**Симптом:** При hydra-детекте (findings не уменьшаются) фильтрация оставалась
постепенной → бесконечные execute→review циклы.

**Фикс:** При hydra-детекте effectiveCycle принудительно = MaxReviewIterations,
переключение сразу на CRITICAL-порог.

---

## Issue 6: USER FEEDBACK накапливается без дедупликации [УМЕРЕННО]

**Статус:** ✅ Реализовано 2026-03-14

**Симптом:** При stuck runner добавляет строку "No commit in last N attempts" в
sprint-tasks.md. После 5 попыток накопилось 4 строки USER FEEDBACK без замены старых.
При следующем запуске ralph снова будет считать с 1.

**Корневая причина:** `InjectFeedback` в `runner/runner.go:639` всегда вставляет новую
строку в indented-блок под задачей. Проверки на существующий `FeedbackPrefix` нет.

**Согласованный фикс:** В `InjectFeedback` перед вставкой пройтись по indented-блоку:
- Если строка содержит `config.FeedbackPrefix` → заменить её на месте и выйти
- Если не найдена → вставить в конец блока (поведение как сейчас)

---

## Порядок разбора

1. [x] Issue 3 — auto-distill при OverBudget на старте run (реализовано)
2. [x] Issue 1 — execute.md переструктурирован: task first, workflow, source:, budget awareness, FORMAT_CONTRACT удалён
3. [x] Issue 2 — __LEARNINGS_CONTENT__ перемещён в primacy-зону (сразу после задачи)
4. [x] Issue 6 — InjectFeedback теперь заменяет существующую строку, не накапливает
