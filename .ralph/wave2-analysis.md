# Wave 2 Analysis — Ralph Interleaved на codeLearnPlatforrm

Дата анализа: 2026-03-15
Период: 14 марта 20:00 — 15 марта 08:16 (включает wave 1 run + wave 2 generation/run)

---

## A. Общая сводка

| Параметр | Значение |
|----------|----------|
| Старт генерации wave 2 | 15 марта ~07:53 (wave generate) |
| Старт run wave 2 | 15 марта 07:53:17 |
| Остановка (вручную) | 15 марта ~08:16 (stuck loop, attempt 6/10) |
| Длительность wave 2 run | ~23 мин |
| Длительность полного цикла (с wave 1) | ~12 часов (20:00 → 08:16) |
| Общая стоимость (session logs) | **$16.85** (36 сессий ralph) |
| Задач выполнено | 2 из 4 запущенных (wave 1: CI+robots, RefreshToken+InviteToken) |
| Задач застряло (stuck) | 2 (Topic+Task, Submission) |
| Коммитов создано | 10 |
| Review циклов всего | 8 (review сессий) |
| Execute сессий всего | 19 |
| Resume/extract сессий | 9 |
| Auto-distill попыток | 4 (все failed) |
| LEARNINGS записей добавлено | ~84 строки (125→209) |
| sprint-tasks.md | 0 done, 16 open (wave 2 epic + wave 3 epic) |

**Ключевой факт:** Ни одна задача из sprint-tasks.md не отмечена `[x]` (Mutation Asymmetry баг — execute сессии не могут отметить задачу выполненной). Фактически 4 задачи выполнены (есть коммиты), но runner не продвигается.

---

## B. Задачи — таблица

### Wave 1 (единственный run: e1233ff0, 14 марта 20:17–20:25)

| # | Задача | Execute (s) | Review циклы | Findings | Коммиты | Стоимость | Статус |
|---|--------|-------------|--------------|----------|---------|-----------|--------|
| 1 | CI + robots.txt | 94s | 1 (clean) | 0 | 1 (6e3b849) | $1.41 | **DONE** |

### Отдельный run (без ID, 14 марта 20:55–23:16)

| # | Задача | Execute (s) | Review циклы | Findings | Коммиты | Стоимость | Статус |
|---|--------|-------------|--------------|----------|---------|-----------|--------|
| 2 | Prisma init | 100s | 1 (прерван — новый run) | ? | 1 (ee44f39) | ~$0.51 | **DONE** (review не завершился) |
| 3 | Enums + User model | 104s | 1 (прерван — новый run) | ? | 1 (319fe45) | ~$0.56 | **DONE** (review не завершился) |

### Run 22:21–23:16

| # | Задача | Execute (s) | Review циклы | Findings | Коммиты | Стоимость | Статус |
|---|--------|-------------|--------------|----------|---------|-----------|--------|
| 4 | RefreshToken + InviteToken | 90+128+106+60 = 384s | 4 (3 с findings, 1 clean) | 7→5, 6→5, 1, 0 | 4 (6dc9741, c9df300, 9ed61bd, d199f75) | ~$5.52 | **DONE** |
| 5 | Topic + Task models | 88+169+97+32+28+62+73 = 549s | 3 (2x clean=false findings=false, 1 с findings=false) | 0 (clean=false bug) | 2 (4d193bd, 94ab611) | ~$5.49 | **STUCK** |

### Wave 2 Run (15 марта 07:53–08:16)

| # | Задача | Execute (s) | Review циклы | Findings | Коммиты | Стоимость | Статус |
|---|--------|-------------|--------------|----------|---------|-----------|--------|
| 6 | Submission model | 90+124+64+37+39+80 = 434s | 2 (1 no-output, 1 с findings 5) | 8→5 | 1 (dfd4613) + orphaned fixes | ~$3.77 | **STUCK** |

---

## C. Паттерны и проблемы

### Задачи с 1 цикла
- **CI + robots.txt** — 1 execute + 1 clean review. Идеальный прогон. $1.41.

### Задачи застрявшие

**Topic + Task (задача 5):**
- Причина: `clean=false findings=false` баг. Review находит findings, записывает в LEARNINGS, но возвращает `findings=false`. Runner запускает новый execute, который не видит что нужно фиксить (findings файла нет). Execute не делает commit (нечего менять). Stuck loop.
- 3 review цикла, 7 execute попыток, 4 stuck detections.
- Задача фактически сделана (commit 94ab611 содержит все review fixes), но runner не может это понять.

**Submission model (задача 6):**
- Причина: Review нашел 5 findings (4 MEDIUM, 1 LOW). Execute fix session применила все правки и прогнала тесты GREEN, но **не закоммитила**. Классический "session interrupted after green tests, before commit" (LEARNINGS line 2-3, freq:16).
- Далее 5 повторных execute сессий видят orphaned review fixes на диске, но не коммитят их (задача уже имеет commit dfd4613 по git log, поэтому early-exit pattern срабатывает).
- Результат: review fixes (judge0Token @unique, updatedAt, composite @@index, CI wiring) остаются uncommitted.

### `clean=false findings=false` баг
- Срабатывал: **2 раза** (обе на задаче Topic+Task, review seq=9 и seq=13)
- Это критический баг: review сессия тратит 260-474 секунд на анализ, записывает learnings, но не возвращает findings файл.

### Stuck detection
- **Wave 1:** 3 stuck detections (задача Topic+Task)
- **Wave 2:** 5 stuck detections (задача Submission — all no_commit)
- Всего: **8 stuck detections** за весь период

### Review no-output
- **1 раз** (Submission, review seq=1 на wave 2, 15 марта 07:59)
- Retry сработал корректно (review seq=2 выдал findings)

### Средняя длительность
- Execute сессия: ~83s (19 сессий, 1579s total)
- Review сессия: ~352s (8 сессий, 2813s total)
- Resume/extract: ~47s (9 сессий, 426s total)
- **Review в 4.2x дороже по времени чем execute**

### LEARNINGS записей
- До distill: 409 строк (накоплено за предыдущие прогоны)
- После distill: 125 строк (дистилляция прошла, хоть и через несколько попыток)
- После wave 1: 170 строк (+45)
- Текущий файл: 209 строк (+39 за wave 2, все с [needs-formatting])
- **Итого добавлено за период: ~84 строки**

---

## D. Стоимость по фазам

### Из session log файлов (точные данные)

| Фаза | Сессий | Стоимость | Время | Модель |
|------|--------|-----------|-------|--------|
| Execute | 19 | $6.65 | 1,579s (26 мин) | claude-opus-4-6 |
| Review | 8 | $7.89 | 2,813s (47 мин) | claude-sonnet-4-6 |
| Resume/extract | 9 | $2.31 | 426s (7 мин) | claude-opus-4-6 |
| **Subtotal (ralph sessions)** | **36** | **$16.85** | **4,818s (80 мин)** | |

### Не учтённые в session logs

| Фаза | Оценка |
|------|--------|
| Auto-distill (4 попытки, все failed) | ~$0 (timeout/parse errors) |
| JSONL distill sessions (10 шт, вне ralph) | не поддаётся оценке из JSONL |
| Wave generate | ~$0 (шаблонная генерация, без LLM) |
| **Итого оценка** | **~$16.85+** |

### Стоимость по задачам (оценка)

| Задача | Стоимость | Полезная стоимость | Впустую |
|--------|-----------|-------------------|---------|
| CI + robots.txt | ~$1.41 | $1.41 | $0 |
| Prisma init | ~$0.51 | $0.51 | $0 |
| Enums + User | ~$0.56 | $0.56 | $0 |
| RefreshToken + InviteToken | ~$5.52 | ~$3.00 | ~$2.52 (3 review fix cycles) |
| Topic + Task (stuck) | ~$5.49 | ~$2.50 | ~$2.99 (stuck loop) |
| Submission (stuck) | ~$3.77 | ~$1.40 | ~$2.37 (stuck loop) |
| **Итого** | **~$17.26** | **~$9.38** | **~$7.88 (46%)** |

---

## E. Рекомендации

### P0 — Критические (без них автономный режим не работает)

1. **Починить `clean=false findings=false` баг**
   - Review сессия возвращает clean=false но findings файл не создаётся/пуст.
   - Runner интерпретирует как "не чисто, но нечего фиксить" → запускает execute → нет коммита → stuck.
   - Минимальный фикс: если clean=false && findings=false → трактовать как clean=true.

2. **Mutation Asymmetry — execute должен отмечать `- [x]` в sprint-tasks.md**
   - Сейчас только review может это делать. Execute session создаёт коммит, но sprint-tasks.md остаётся `- [ ]`.
   - Результат: runner перезапускает уже выполненную задачу бесконечно.
   - Фикс: после успешного commit в execute, runner сам должен отмечать `- [x]` и добавлять в коммит.

3. **Orphaned review fixes — commit перед early-exit**
   - Когда `git log --grep='task:ID'` находит коммит, но `git status` показывает uncommitted changes в файлах задачи — нужно commit эти changes, а не выходить.
   - Текущий early-exit pattern оставляет review fixes навечно uncommitted.

### P1 — Важные (значительная экономия)

4. **Stuck loop break — максимум 2-3 no-commit retry, потом skip задачу**
   - Сейчас runner может делать до 10 retry на одну задачу.
   - Topic+Task: 7 execute попыток впустую. Submission: 6 execute попыток впустую.
   - Фикс: после 3 consecutive no-commit → skip задачу и перейти к следующей.

5. **Auto-distill fix — 4 из 4 попыток failed**
   - Ошибки: "timeout after 120s", "distill: parse: bad format"
   - LEARNINGS раздулся до 409 строк, distill не работает.
   - Нужно: увеличить timeout, исправить парсинг формата.

6. **Review session timeout/turns — review тратит 47 мин (59% времени) на 8 сессий**
   - Средняя review сессия: $0.99, 352s. Средняя execute: $0.35, 83s.
   - Review в 2.8x дороже и 4.2x длиннее.
   - Рассмотреть: уменьшить max_turns для review, или использовать более быструю модель.

### P2 — Улучшения

7. **Session cost logging — отсутствует для большинства runs**
   - `session cost` записи есть только в run e1233ff0 и 598d701e.
   - Все остальные runs (без run_id) не логируют стоимость.
   - Нужно: всегда логировать session cost.

8. **Resume/extract overhead — 9 сессий, $2.31**
   - Resume sessions запускаются после каждого execute/review cycle.
   - На stuck задачах это чистый waste — resume пытается извлечь learnings из сессии которая ничего не сделала.

9. **Wave generate должен проверять sprint-tasks.md перед генерацией**
   - Wave 2 сгенерировала задачи для epic-2 (db-schema) и epic-3 (frontend-shell).
   - Но wave 1 задачи (Topic+Task, Submission) ещё не завершены в sprint-tasks.md.
   - Результат: wave 2 начинает задачу Submission (из epic-2), которая зависит от незавершённой Topic+Task.

### P3 — Мониторинг

10. **JSONL сессии не содержат costUSD**
    - Единственный источник стоимости — `total_cost_usd` в result JSON в `.ralph/logs/sessions/*.log`.
    - JSONL файлы Claude Code не имеют поля cost.
    - Для полного аудита нужен парсинг session log файлов.

---

## F. Хронология событий

```
14 марта:
  20:17  Run e1233ff0 start (auto-distill failed: timeout)
  20:20  Task: CI+robots → execute (94s, $0.49)
  20:22  Commit 6e3b849
  20:22  Review → clean=true ($0.91)
  20:25  Task completed. Run finished OK
  20:31  Run 7e90c910 → instant finish (no tasks)
  20:41  Run 1aca32a8 → distill failed → instant finish
  20:55  Run (no ID) → distill failed
  20:57  Task: Prisma init → execute (100s) → commit ee44f39
  20:59  Review started (interrupted by new run at 21:06)
  21:06  New run → distill failed
  21:12  Task: Enums+User → execute (104s) → commit 319fe45
  21:13  Review started (interrupted, runs out of scope)
  22:21  New run
  22:21  Task: RefreshToken+InviteToken → execute (90s) → commit 6dc9741
  22:23  Review → findings 7→5 (HIGH 1, MEDIUM 4)
  22:28  Execute fix (128s) → commit c9df300
  22:30  Review → findings 6→5 (MEDIUM 5)
  22:38  Execute fix (106s) → commit 9ed61bd
  22:40  Review → findings 1 (MEDIUM 1)
  22:46  Execute fix (60s) → commit d199f75
  22:47  Review → clean=true
  22:50  Task completed!
  22:50  Task: Topic+Task → execute (88s) → commit 4d193bd
  22:51  Review → clean=false findings=false (BUG)
  22:59  Execute (169s) → no commit
  23:02  Execute (97s) → commit 94ab611
  23:05  Review → clean=false findings=false (BUG again)
  23:10  Execute → stuck loop begins (32s, 28s, 62s, 73s)
  23:16  Run crashed: resume extract failed

15 марта:
  07:53  Wave 2 generated (epic-2-db-schema, epic-3-frontend-shell)
  07:53  Run start (LEARNINGS 170/200 near_limit)
  07:53  Task: Submission model → execute (90s) → commit dfd4613
  07:54  Review → no output (retry 1/3)
  07:59  Review retry → findings 8→5 (MEDIUM 4, LOW 1)
  08:07  Execute fix (124s) → no commit (review fixes applied but not committed)
  08:09  Execute retry → no commit
  08:10  Stuck detected (2x no-commit)
  08:11  Execute retry → no commit
  08:11  Stuck detected (3x)
  08:12  Execute retry → no commit
  08:13  Stuck detected (4x)
  08:14  Execute retry → no commit (80s)
  08:16  Stuck detected (5x). Прогон остановлен вручную.
```

---

## G. Итоги

**Что работает:**
- Execute сессии надёжно создают код и коммиты (100% success rate на первом execute)
- Review находит реальные проблемы (indexes, onDelete, CI wiring)
- LEARNINGS система накапливает полезные паттерны
- Early-exit по git log предотвращает повторную реализацию

**Что не работает:**
- `clean=false findings=false` баг блокирует прогресс на задачах с review
- Mutation Asymmetry не позволяет runner продвигаться после execute
- Orphaned review fixes никогда не коммитятся
- Auto-distill не работает (4/4 failed)
- Stuck loop тратит $7.88 (46% бюджета) впустую

**Эффективность:**
- $9.38 полезных из $16.85 → **56% efficiency**
- 4 задачи выполнены за 10 коммитов, но sprint-tasks показывает 0 done
- 2 задачи с orphaned uncommitted fixes
