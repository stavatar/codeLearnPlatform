# Ralph Issues — Wave 2 Analysis (2026-03-15)

Зафиксировано после анализа wave 2 прогона codeLearnPlatforrm.
Полный отчёт: `.ralph/wave2-analysis.md`
План исправления: `D:/Programs/projects/bmad-ralph/docs/sprint-artifacts/fix-plan-runner-bugs.md`

---

## Issue W2-1: Orphaned review fixes не коммитятся [P0]

**Статус:** Открыт
**Стоимость бага:** ~$2.37 (5 пустых execute по $0.47)

**Симптом:** Execute fix-сессия применяет все review findings (schema, тесты, CI), тесты GREEN, но не успевает `git commit` (max_turns). Следующие execute сессии видят commit по `git log --grep='task:hash'` → early-exit → orphaned changes остаются на диске навечно.

**Задача Submission:** правки judge0Token @unique, updatedAt, composite @@index, CI wiring остались незакоммичены. Пришлось коммитить вручную (`4f8f36d`).

**Корневая причина:** PreFlightCheck видит коммит с `[task:hash]` и делает early-exit, не проверяя `git status`. Если есть dirty files — их нужно коммитить, а не игнорировать.

**Предлагаемый фикс:** В PreFlightCheck или в stuck-detection: если `git status` показывает modified files в scope задачи + коммит с `[task:hash]` уже есть → auto-commit orphaned changes с тем же `[task:hash]`.

---

## Issue W2-2: Max turns недостаточно для fix-сессий [P1]

**Статус:** Открыт
**Стоимость бага:** ~$2.37 (fix не успевает закоммитить)

**Симптом:** Execute fix-сессия с 5 review findings: нужно прочитать findings, применить 5 правок в разных файлах (schema + тесты + CI), прогнать тесты, закоммитить. При max_turns=10 не хватает ходов — commit не происходит.

**Корневая причина:** Фиксированный max_turns не учитывает количество findings. Простая задача (1 finding) проходит за 5 ходов, сложная (5 findings) — за 15+.

**Варианты решения:**
1. Адаптивный max_turns: `base_turns + findings_count * 2`
2. Разбивать findings на порции по 2-3 на execute сессию
3. Увеличить дефолтный max_turns до 15-20

**Связано с:** CLAUDE.md бэклог "Execute turns vs review findings"

---

## Issue W2-3: Wave regeneration ломает reconcile [P1]

**Статус:** Открыт
**Стоимость бага:** ~$3.00 (перезапуск уже сделанных задач)

**Симптом:** При повторном запуске `ralph plan --interleaved --force` для wave 2 → GenerateWave перегенерирует задачи → новые task hash'и → ReconcileOnStartup не может сопоставить старые коммиты `[task:abc123]` с новыми hash'ами → задачи считаются невыполненными → бесконечный loop.

**Корневая причина:** GenerateWave всегда генерирует задачи заново, даже если epic файл (`epic-2-db-schema.md`) уже существует.

**Предлагаемый фикс:** В interleaved loop перед вызовом GenerateWave: если файл `epic-N-{id}.md` уже существует И sprint-tasks.md содержит задачи для этого эпика → skip generation, использовать существующий файл.

---

## Issue W2-4: Resume на stuck задачах — чистый waste [P2]

**Статус:** Открыт
**Стоимость бага:** ~$2.31 (9 resume сессий)

**Симптом:** После каждого execute (даже no-commit) runner запускает resume/extract сессию ($0.26 каждая). На stuck задачах с 5+ попытками это 5 × $0.26 = $1.30 впустую — resume пытается извлечь learnings из сессии которая ничего не сделала.

**Корневая причина:** Resume запускается безусловно после каждого execute, не проверяя был ли commit.

**Предлагаемый фикс:** Не запускать resume если execute не произвёл коммита (no_commit). Learnings уже извлечены встроенным механизмом Claude Code.

---

## Issue W2-5: Review session no-output [P2]

**Статус:** Открыт (нечастый, retry работает)
**Стоимость бага:** ~$0.88 (1 пустая review сессия)

**Симптом:** Review сессия (5 sub-agents, sonnet) завершается без output. `review session produced no output`. Runner retry (до 3 попыток) — вторая попытка обычно работает.

**Корневая причина:** Вероятно sub-agents timeout или context overflow при большом diff. Модель sonnet с 5 параллельными Agent tool calls может не уложиться в лимиты.

**Текущий mitigation:** Retry 3 попытки — работает. Наблюдать частоту.

---

## Issue W2-6: Review дороже и дольше execute в 4x [P2]

**Статус:** Открыт (design question)
**Стоимость:** Review = $7.89 (47 мин), Execute = $6.65 (26 мин)

**Симптом:** Средняя review сессия: $0.99, 352s. Средняя execute: $0.35, 83s. Review использует sonnet (дешевле за токен), но запускает 5 sub-agents → итого дороже.

**Варианты оптимизации:**
1. Уменьшить sub-agents с 5 до 3 (quality + AC + test coverage)
2. Использовать haiku для review-light (< 5 файлов, < 50 строк diff)
3. Пропускать review для тривиальных задач (1 файл, < 20 строк)

---

## Issue W2-7: Auto-distill не работал (4/4 failed) [РЕШЕНО]

**Статус:** Решено 2026-03-15
**Изменения в bmad-ralph:**

1. `distill_timeout`: 120 → 600s
2. `MaxTurns`: 1 → 0 (unlimited)
3. `OutputJSON`: true → false (text mode для BEGIN/END markers)
4. Промпт `distill.md`: добавлен "Do NOT write files"
5. `ValidateDistillation` criterion 2: citation exact-match → entry count guard
6. `ValidateDistillation` criterion 3: topic exact-match → count-not-increased
7. `AutoDistill`: defer RestoreDistillationBackups при ошибке
8. `RecoverDistillation`: обнаружение orphaned .bak файлов

**Результат:** Distill заработал — 409 → 125 строк, 6 категорий, 40 entries.

---

## Issue W2-8: clean=false findings=false → бесконечный execute [РЕШЕНО]

**Статус:** Решено 2026-03-15
**Изменения в bmad-ralph:**
- `runner/runner.go`: после review `clean=false`, если `len(rr.Findings) == 0` → treat as clean, clear findings file, break

**Результат:** Runner корректно принимает задачу как done при отсутствии parseable findings.

---

## Issue W2-9: Wave state не восстанавливался при resume [РЕШЕНО]

**Статус:** Решено 2026-03-15
**Изменения в bmad-ralph:**
- `cmd/ralph/plan.go`: восстановление `waveResults` из `existingState.WaveResults` при resume

**Результат:** Повторный запуск корректно пропускает завершённые волны.

---

## Порядок приоритетов

1. [x] W2-7 — Auto-distill (решено)
2. [x] W2-8 — clean=false findings=false (решено)
3. [x] W2-9 — Wave state resume (решено)
4. [ ] W2-1 — Orphaned review fixes (P0)
5. [ ] W2-2 — Max turns для fix-сессий (P1)
6. [ ] W2-3 — Wave regeneration (P1)
7. [ ] W2-4 — Resume на stuck (P2)
8. [ ] W2-5 — Review no-output (P2, monitoring)
9. [ ] W2-6 — Review cost optimization (P2, design)
