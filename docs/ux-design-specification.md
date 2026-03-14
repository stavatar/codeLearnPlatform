---
stepsCompleted: [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14]
inputDocuments:
  - 'docs/prd.md'
  - 'docs/analysis/product-brief-codeLearnPlatform-2026-03-11.md'
  - 'docs/analysis/research/technical-web-code-editor-research-2026-03-11.md'
  - 'docs/analysis/research/market-competitive-analysis-research-2026-03-11.md'
  - 'docs/analysis/brainstorming-session-2026-03-11.md'
workflowType: 'ux-design'
lastStep: 14
project_name: 'codeLearnPlatform'
user_name: 'Stepan'
date: '2026-03-11'
---

# UX Design Specification — codeLearnPlatform

**Author:** Stepan
**Date:** 2026-03-11

---

## Executive Summary

### Project Vision

codeLearnPlatform — IDE-подобная среда для практики Java, где ментор контролирует контент, а AI убирает рутину. UX-задача: создать два принципиально разных опыта в одном продукте:
- **Ученик** — ощущение потока: задача → код → мгновенный результат → прогресс → следующая
- **Ментор** — ощущение контроля: аналитика → создание контента → AI помогает, не мешает

### Target Users

**Ученик (Дима, Катя):**
- 18-25 лет, знаком с IntelliJ IDEA
- Мотивация: практика с мгновенной обратной связью
- Контекст: десктоп, Chrome/Firefox/Edge, min 1024px
- Tech-savvy: средний уровень (знает IDE, но не продвинутый)
- Паттерн: ежедневные сессии по 30-60 минут, вечернее время

**Ментор (Stepan):**
- Преподаватель Java, единственный в системе (MVP)
- Мотивация: минимум рутины, максимум контроля, видеть прогресс учеников
- Контекст: десктоп, min 1280px, мультизадачный workflow
- Tech-savvy: высокий
- Паттерн: утром — аналитика, вечером — создание задач (batch через Markdown)

### Key Design Challenges

1. **Два интерфейса — один продукт.** Ученик — линейный поток (topnav, 2 таба), ментор — мультизадачный dashboard (sidebar, 7 пунктов). Противоположные модели взаимодействия

2. **Monaco Editor — core UX ученика.** Должен ощущаться как "почти IntelliJ". На MVP доступно: подсветка Java, bracket matching, line numbers, Ctrl+D, Ctrl+/, поиск/замена, мультикурсор. НЕ доступно: автокомплит, диагностика ошибок, go-to-definition (нет LSP). Нужно управлять ожиданиями

3. **Асинхронный AI + синхронный sandbox.** Для ментора AI (~15-30 сек) не блокирует UI. Для ученика sandbox (~3-5 сек) — ожидание "в потоке", прогресс-бар обязателен

4. **"Застрял?" — деликатный момент.** Показ эталонного решения — признание неудачи. UX подаёт как обучение: модальное окно с мягкой подсказкой

5. **Cold Start UX.** При запуске: 10-20 задач, прогресс-бары на нуле, решений других учеников — ноль. Нужно: карточки не растягиваются при 2-3 задачах в теме; fallback "Решения" → только эталонное если нет чужих; "Начни с этой →" вместо пустого бара

6. **SSE-reconnect и потерянный результат.** Обрыв SSE во время проверки → ученик видит бесконечный спиннер. Паттерн: "Переподключаемся..." (не "Ошибка!") → запрос последнего результата → показать если есть

### Design Opportunities

1. **Мгновенная обратная связь как дифференциатор.** 3-5 сек → "12/12 тестов пройдено!" с анимацией и confetti — эмоциональный пик, которого нет у конкурентов

2. **Smart Pipeline — уникальный workflow.** Markdown → AI генерирует по одной → ментор ревьюит параллельно. Визуализация конвейера с SSE-обновлениями в реальном времени

3. **Прогресс-бары по темам.** Цветовая идентичность по темам (orange Collections, teal Streams, purple OOP) — простая gamification без бейджей

## Core User Experience

### Defining Experience

**Ученик — core loop:**
Каталог → выбор задачи → превью → код в Monaco → отправка → 3-5 сек → результат → (успех → решения других / неудача → ещё попытка или "Застрял?") → следующая задача

**ONE thing:** Цикл "написал код → получил результат" за 3-5 секунд. Если это работает мгновенно и надёжно — всё остальное вторично.

**Ментор — core loop:**
Аналитика (кто решил, кто застрял) → создание задачи (описание → AI → ревью → валидация → публикация) → мониторинг

**ONE thing:** Описал задачу → AI сделал остальное → проверил → опубликовал. 5-10 минут вместо часа.

### Platform Strategy

- **Web SPA**, desktop-only
- **Ученик:** мышь + клавиатура (как в IDE). Клавиатурные шорткаты критичны: Ctrl+Enter (отправить), Ctrl+R (запустить), Alt+1 (показать/скрыть задание)
- **Ментор:** мышь-ориентированный (формы, таблицы, клики). Sidebar навигация для быстрого переключения контекстов
- **Offline:** не поддерживается (sandbox и AI требуют сервер)
- **Минимальные разрешения:** ученик 1024px, ментор 1280px

### Effortless Interactions

1. **Регистрация за 30 секунд.** Invite-ссылка → имя + пароль → каталог. Ноль лишних полей, ноль верификаций
2. **Переход между задачами без потери контекста.** "Следующая задача →" прямо в success banner. Не нужно возвращаться в каталог
3. **AI-генерация без ожидания.** Ментор нажал "Сгенерировать" → продолжает заполнять другие поля → уведомление когда готово. UI не блокируется
4. **Автосохранение кода ученика.** Код сохраняется автоматически. Закрыл вкладку → вернулся → код на месте
5. **Markdown-импорт одним действием.** Drag-and-drop файл → все задачи в черновиках → pipeline запускается автоматически

### Critical Success Moments

| Момент | Ожидание | Провал если... |
|--------|----------|----------------|
| Первый вход ученика | "Понятно, знакомо, начну прямо сейчас" | Сложная регистрация, пустой каталог, непонятный интерфейс |
| Первый "12/12 passed!" | Эйфория, confetti, ощущение прогресса | Задержка >10 сек, нет визуального celebration, непонятно что делать дальше |
| Первая неудача (3/12) | "Понятно что не так, попробую ещё" | Cryptic error messages, нет деталей по проваленным тестам |
| "Застрял?" → эталон | "Ага, вот в чём дело! Теперь понятно" | Стыд, ощущение жульничества, потеря мотивации |
| Ментор: AI-генерация | "Вау, это работает! Осталось проверить" | AI вернул мусор, непонятно как перегенерировать |
| Ментор: batch-импорт | "12 задач за вечер — это реально" | Pipeline застрял, статусы не обновляются, потеря данных |

### Experience Principles

1. **Мгновенность.** Каждое действие — немедленный отклик. Sandbox ≤ 5 сек, навигация мгновенная, AI не блокирует. Если ждём — показываем прогресс, не пустоту
2. **Знакомство.** Ученик видит тёмную тему, номера строк, подсветку — "это как мой IntelliJ". Не учим новый инструмент, продолжаем привычный опыт
3. **Прозрачность.** Ученик всегда знает: где он (breadcrumb), сколько осталось (прогресс), что пошло не так (детали тестов). Ментор всегда знает: статус каждой задачи, активность каждого ученика
4. **Минимализм действий.** Каждый клик приближает к цели. Нет модальных окон "вы уверены?", нет лишних шагов. Markdown → задачи. Код → результат. Описание → публикация

## Desired Emotional Response

### Primary Emotional Goals

**Ученик:**
- **Поток (Flow).** Главная эмоция — погружение в процесс. Задача → код → результат → следующая. Время исчезает. Как в хорошей игре: "ещё одну задачу и пойду спать"
- **Компетентность.** "Я могу это! Я расту." — каждый зелёный прогресс-бар и "12/12 passed!" укрепляет уверенность
- **Безопасность ошибки.** Неудача — не наказание, а информация. "3/12 — ок, понятно что не так, попробую иначе"

**Ментор:**
- **Контроль без рутины.** "Я управляю процессом, AI делает скучную работу за меня." Ощущение leverage — один человек создаёт контент как команда
- **Удовлетворение наставника.** Видеть прогресс учеников в аналитике — reward loop ментора. "Катя решила 5 задач за вечер!"
- **Доверие к AI.** "AI генерирует качественно, мне остаётся только проверить и поправить мелочи"

### Emotional Journey Mapping

| Этап | Ученик | Ментор |
|------|--------|--------|
| **Первое знакомство** | Узнавание: "это как IntelliJ, я знаю как тут работать" → уверенность | "Удобно, всё на одном экране" → контроль |
| **Начало работы** | Любопытство: "что за задача?" → интерес при чтении описания | Предвкушение: "опишу задачу — AI сделает остальное" |
| **Core action** | Сосредоточенность в Monaco → поток при написании кода | Наблюдение: AI генерирует → ментор проверяет параллельно |
| **Ожидание (3-5 сек)** | Лёгкое напряжение → anticipation (прогресс-бар снимает тревогу) | AI ~15-30 сек → спокойствие (UI не заблокирован, можно продолжать) |
| **Результат — успех** | Эйфория! Confetti, "12/12 passed!" → гордость → "что дальше?" | "Задача опубликована" → удовлетворение → "следующая" |
| **Результат — неудача** | Разочарование (мягкое) → "ах, вот оно что" → мотивация попробовать ещё | "AI вернул не то" → не раздражение, а "перегенерирую с другими параметрами" |
| **"Застрял?"** | НЕ стыд, а облегчение: "так вот как это решается!" → обучение | — |
| **Возвращение** | "У меня 60% по Collections, добью до 100%" → целеустремлённость | "Посмотрю кто что решил за ночь" → вовлечённость |

### Micro-Emotions

**Критичные пары:**

| Хотим | Избегаем | Как достигаем |
|-------|----------|---------------|
| **Уверенность** | Растерянность | Знакомый IDE-интерфейс, минимум новых паттернов, breadcrumbs |
| **Доверие** | Скептицизм | Sandbox надёжно работает каждый раз; AI показывает что сгенерировал (прозрачность) |
| **Азарт** | Тревога | Прогресс-бары по темам, цветовая gamification, мягкая подача неудач |
| **Достижение** | Фрустрация | Confetti на успех, детальный feedback при неудаче, "Застрял?" как страховка |
| **Принадлежность** | Изоляция | Решения других учеников после успеха — "я не один тут решаю" |
| **Эффективность** | Рутина | Markdown batch-импорт, AI-генерация, автосохранение — ноль повторяющихся действий |

### Design Implications

**Emotion → UX Decision:**

1. **Поток → Минимум прерываний.** Нет модальных окон "вы уверены?". Ctrl+Enter отправляет сразу. "Следующая задача →" прямо в success banner — не нужно возвращаться в каталог
2. **Компетентность → Celebration на успех.** Confetti + анимация "12/12 passed!" — не просто текст, а эмоциональный пик. Прогресс-бар по теме обновляется мгновенно
3. **Безопасность ошибки → Мягкий язык неудачи.** "3 из 12 тестов пройдено" (а не "FAILED"). Детали каждого проваленного теста (expected vs actual). Кнопка "Попробовать ещё" — primary, "Застрял?" — secondary
4. **Контроль → Прозрачность статусов.** Ментор видит pipeline в реальном времени (SSE). Каждая задача — статус (draft/generating/ready/published). Dashboard с полной картиной
5. **Доверие к AI → Показать, не спрятать.** AI-результат открыт для редактирования. Кнопка "Перегенерировать" рядом. Валидация перед публикацией — ментор всегда последний контролёр
6. **Принадлежность → Социальное доказательство.** После решения задачи → таб "Решения" с анонимными решениями других. Ученик видит что он не один. При cold start → fallback на эталонное решение

### Emotional Design Principles

1. **Celebrate success, cushion failure.** Успех — яркий момент (confetti, зелёный, анимация). Неудача — нейтральная, информативная, с чётким "что дальше"
2. **Familiar > Novel.** Тёмная тема, Monaco, номера строк, Ctrl+шорткаты — ученик не учит новый инструмент. Ментор видит привычные паттерны (таблицы, формы, sidebar)
3. **Progress is visible.** Прогресс-бар по теме, счётчик попыток, статусы задач — всегда видно "где я" и "сколько осталось". Пустые состояния (cold start) содержат call-to-action, не пустоту
4. **AI augments, never replaces.** AI — помощник ментора, не автор. Ментор всегда принимает финальное решение. UI подчёркивает это: "Сгенерировано AI" → "Проверьте и опубликуйте"
5. **Wait time = engagement time.** 3-5 сек sandbox — прогресс-бар с anticipation. 15-30 сек AI — UI не блокирован, ментор продолжает работу. Ожидание никогда не ощущается как простой

## UX Pattern Analysis & Inspiration

### Inspiring Products Analysis

**1. IntelliJ IDEA — "домашняя" IDE ученика**
- **Что делает хорошо:** Тёмная тема (Darcula), мощный редактор, keyboard-first workflow, мгновенная обратная связь. Ученик проводит здесь часы ежедневно
- **Что привлекает:** Ощущение профессионального инструмента. Всё под рукой, минимум переключений контекста
- **Ключевой паттерн:** Tool windows (Alt+1..9) — панели появляются/скрываются по шорткату. В нашем случае: Alt+1 для показа/скрытия задания
- **Ограничение для нас:** На MVP нет LSP → нет автокомплита, диагностики. Нужно управлять ожиданиями

**2. LeetCode — benchmark онлайн-практики**
- **Что делает хорошо:** Каталог задач с фильтрами (тема, сложность, статус). Split-view: задание слева, редактор справа. Мгновенный submit → результат
- **Что привлекает:** Простой цикл: выбрал → решил → отправил → увидел результат
- **Ключевой паттерн:** Split-panel layout (description | editor), test result inline, "Accepted" / "Wrong Answer" с деталями
- **Что у нас лучше:** Менторская модель (персональный контент), тематический прогресс по цветам, "Застрял?" с эталоном, решения одногруппников

**3. Exercism — менторская модель обучения**
- **Что делает хорошо:** Track-based обучение (= наши темы), community solutions после решения, mentored mode с ревью
- **Что привлекает:** Ощущение "я не один" — видишь как другие решили ту же задачу. Прогресс по треку как мотиватор
- **Ключевой паттерн:** Solutions tab после успешного решения, прогресс по треку, difficulty badges

**4. VS Code / Monaco — движок нашего редактора**
- **Что делает хорошо:** Minimap, bracket matching, multi-cursor, Ctrl+D, Ctrl+/, search/replace — доступно в Monaco из коробки
- **Ключевой паттерн:** Стандартные шорткаты Monaco, тема "vs-dark" совпадает с общей тёмной темой

### Transferable UX Patterns

**Navigation Patterns:**
- **Split-panel layout (LeetCode)** → задание слева, Monaco справа. Реализовано в прототипе
- **Collapsible sidebar (VS Code)** → менторский интерфейс (220px → 60px). Реализовано в прототипе
- **Tab switching (IntelliJ)** → ученик: 2 таба (Задание | Решения). Минимум когнитивной нагрузки

**Interaction Patterns:**
- **Ctrl+Enter для submit (LeetCode)** → отправка кода. Критично для flow-состояния
- **Inline test results (LeetCode)** → результаты прямо под редактором
- **Non-blocking async (Gmail)** → менторская AI-генерация: нажал → продолжает работу → уведомление
- **Drag-and-drop import (Notion)** → Markdown файл в зону импорта → pipeline автоматически

**Visual Patterns:**
- **Dark theme by default (IntelliJ Darcula)** → ученик ожидает тёмный интерфейс
- **Color-coded categories (GitHub labels)** → темы по цветам: orange Collections, teal Streams, purple OOP
- **Progress bars per category (Exercism)** → прогресс по теме как основная gamification

### Anti-Patterns to Avoid

1. **"Wall of code" без контекста.** Огромный boilerplate в редакторе. У нас: для "написать с нуля" — пустой класс; для "дополнить" — только TODO-зоны
2. **Cryptic error output.** Непонятный stack trace. У нас: "Ошибка компиляции" с выделением строки + человекочитаемое описание
3. **Блокирующие модалки "Are you sure?".** У нас: ноль confirmation dialogs. Отправка, навигация, публикация — мгновенно
4. **Overloaded dashboard (Jira syndrome).** У ментора: 4 stat-карточки + activity feed + quick actions. Минимум информации
5. **Социальное давление (рейтинги, таймеры).** У нас: анонимные решения, нет соревнования, нет таймеров

### Design Inspiration Strategy

**Adopt (взять как есть):**
- Split-panel layout задание|редактор (LeetCode)
- Ctrl+Enter для submit — стандарт отрасли
- Dark theme + монопространственный шрифт (IntelliJ/VS Code)
- Progress per track (Exercism) — простая gamification

**Adapt (адаптировать):**
- Community solutions (Exercism) → анонимные решения одногруппников + эталон ментора
- Pipeline visualization (CI/CD) → Smart Pipeline с SSE-обновлениями, упрощённо
- Activity feed (GitHub) → менторский dashboard: "Катя решила Arrays.sort", "Дима застрял на HashMap"

**Avoid (не использовать):**
- Gamification bloat (бейджи, очки, streak-и)
- Social pressure (рейтинги, таймеры)
- Feature-heavy editor (LSP, terminals, debugging) — не обещать чего нет на MVP
- Complex onboarding — invite → имя/пароль → каталог за 30 сек

## Design System Foundation

### Design System Choice

**Custom Design System на CSS Custom Properties (Design Tokens)**

Собственная дизайн-система, определённая в HTML-прототипах через CSS custom properties. Не Material Design, не Ant Design — кастомные токены под специфику двух разных интерфейсов (ученик + ментор) в одном продукте.

### Rationale for Selection

1. **Два противоположных UX в одном продукте.** Ученик — IDE-like, ментор — dashboard-like. Готовые UI-фреймворки заточены под один паттерн. Свои токены = общий визуальный язык при разных layout-моделях
2. **Dark theme — единственная тема.** Material/Ant предполагают light по умолчанию. Наш фундамент — тёмная тема (bg #1a1b26), как IntelliJ Darcula
3. **Monaco Editor диктует стиль.** Редактор — центральный элемент ученика. UI обязана совпадать с Monaco "vs-dark". Готовые системы конфликтуют
4. **Solo-dev + AI.** Один разработчик. Overhead от изучения UI-фреймворка > overhead от CSS variables. Прототипы уже содержат работающую систему

### Implementation Approach

**Design Tokens (CSS Custom Properties):**

```css
/* Цвета */
--bg-base: #1a1b26;        /* основной фон */
--bg-surface: #24253a;     /* карточки, панели */
--bg-elevated: #2a2b3f;    /* поднятые элементы */
--accent: #4a78e0;         /* primary actions */
--accent-hover: #5a88f0;
--success: #34d399;        /* passed tests */
--error: #f87171;          /* failed tests */
--warning: #fbbf24;
--text-primary: #e0e0e0;
--text-secondary: #a0a0b0;
--text-muted: #6b7280;
--border: #3a3b4f;

/* Типографика */
--font-ui: system-ui, -apple-system, sans-serif;
--font-code: 'JetBrains Mono', 'Fira Code', monospace;

/* Тематические цвета */
--topic-collections: #f59e0b;  /* orange */
--topic-streams: #14b8a6;      /* teal */
--topic-oop: #a78bfa;          /* purple */
--topic-exceptions: #f87171;   /* red */
--topic-generics: #60a5fa;     /* blue */

/* Layout */
--radius-sm: 6px;  --radius-md: 10px;  --radius-lg: 14px;
--sidebar-expanded: 220px;  --sidebar-collapsed: 60px;
```

### Customization Strategy

**Общее ядро — разные layout-системы:**

| Аспект | Ученик | Ментор |
|--------|--------|--------|
| **Layout** | Split-panel (задание \| редактор) | Sidebar + content area |
| **Navigation** | Top bar (2 таба) | Collapsible sidebar (7 пунктов) |
| **Typography** | `--font-code` доминирует | `--font-ui` доминирует |
| **Density** | Просторно (фокус на одной задаче) | Компактно (много информации) |

**Компоненты:**
- **Shared:** кнопки, badges, progress bars, topic colors, модальные окна
- **Student-only:** Monaco wrapper, test result panel, confetti, stuck overlay
- **Mentor-only:** sidebar navigation, stat cards, data tables, pipeline visualization

## Defining Core Experience

### Defining Experience

**Ученик — "Написал код → получил результат за 5 секунд"**

Если описать codeLearnPlatform другу одной фразой: *"Пишешь Java-код, жмёшь Ctrl+Enter, через 5 секунд видишь 12/12 тестов — и понимаешь что правильно сделал."* Не LeetCode с холодной оценкой. Не Exercism с ожиданием ментора. Мгновенный личный судья.

**Ментор — "Описал задачу → AI сделал остальное → опубликовал"**

Для ментора: *"Написал описание задачи, нажал кнопку — AI через 30 секунд вернул готовое решение и тесты. Проверил, поправил одну строку, опубликовал. 5 минут вместо часа."*

### User Mental Model

**Ученик — "IntelliJ в браузере":**
- Знает IDE → ожидает тёмную тему, номера строк, шорткаты
- Текущее решение: локальный IntelliJ + задачи в мессенджере. Боль: нет автоматической проверки
- Возможная растерянность: отсутствие автокомплита (LSP). Явно указываем: "Monaco без автокомплита — это норм для практики"

**Ментор — "Google Forms + GitHub + ChatGPT в одном":**
- Создаёт контент, управляет учениками, использует AI для ускорения
- Текущее решение: задачи вручную, тесты самостоятельно, результаты учеников собирает вручную — часы рутины
- Возможная растерянность: доверие к AI-результату → решение: всегда показывать что сгенерировал AI, разрешать редактировать

### Success Criteria

**Ученик:**
1. Время от "открыл задачу" до "получил первый результат" ≤ 5 минут
2. После неудачи (3/12) — понятно **что именно** не прошло (expected vs actual на каждый тест)
3. После успеха (12/12) — **эмоциональный пик** (confetti, зелёный баннер, счётчик прогресса обновился)
4. "Застрял?" — эталонное решение воспринимается как **обучение**, не как читерство
5. Возврат на следующий день → код **автосохранён**, прогресс **на месте**

**Ментор:**
1. Время от "описал задачу" до "опубликовал" ≤ 10 минут
2. Batch-импорт: 10 задач из Markdown → pipeline завершён за один вечер
3. Dashboard: за 30 секунд понятно **кто застрял и на чём**
4. AI-генерация не блокирует UI

### Novel UX Patterns

**Established (proven patterns):**
- Split-panel editor — пользователи знают (LeetCode, Codepen)
- Sidebar navigation — знакомая модель (VS Code, Notion)
- Test result inline — стандарт отрасли

**Novel (уникально для нашего продукта):**
- **Smart Pipeline visualization.** Нет аналогов в edu-платформах. Markdown → конвейер AI-обработки с real-time SSE-статусами
- **"Застрял?" как learning moment.** Большинство платформ показывают решение как "посмотреть ответ". Мы подаём как "вот как это делается правильно"
- **Анонимные решения одногруппников.** Не community (миллионы). Именно свои 5-10 человек — интимнее, релевантнее

### Experience Mechanics

**Ученик — Submit & Get Result:**

| Фаза | Действие | Система |
|------|----------|---------|
| Initiation | Открыл задачу из каталога → Monaco с пустым классом | pagePreview → pageEditor |
| Interaction | Пишет код. Alt+1 — скрыть задание. Ctrl+/ — комментарий | Monaco, автосохранение каждые 2 сек |
| Submit | Ctrl+Enter (или кнопка) | POST /submissions → Judge0 queue |
| Waiting | "Компилируем... 3/12... 7/12..." | SSE → прогресс-бар |
| Success | "12/12 passed!" + confetti + "Посмотреть решения →" | Зелёный баннер + анимация |
| Failure | "3 из 12" + детали по тестам + "Попробовать ещё" | Красный баннер + expandable |
| Stuck | "Застрял?" → модальное окно → эталон | Overlay с подсветкой Java |

**Ментор — Create & Publish Task:**

| Фаза | Действие | Система |
|------|----------|---------|
| Initiation | Sidebar → "Создать задачу" | pageTaskCreate |
| Fill | Название, описание, тип, сложность, тема | Адаптивная форма |
| Generate | "Сгенерировать решение и тесты" | POST /ai/generate → SSE |
| Review | AI вернул результат → ментор редактирует | Поля с AI-контентом + "Перегенерировать" |
| Validate | "Запустить валидацию" | Judge0 → "6/6 — готово к публикации" |
| Publish | "Опубликовать" | Status: published → redirect |

## Visual Design Foundation

### Color System

**Семантическая цветовая система** (dark theme only):

| Токен | Значение | Использование |
|-------|----------|---------------|
| `--bg-base` | #1a1b26 | Основной фон страниц |
| `--bg-surface` | #24253a | Карточки, панели, sidebar |
| `--bg-elevated` | #2a2b3f | Модальные окна, dropdown |
| `--accent` | #4a78e0 | Primary кнопки, ссылки, фокус |
| `--success` | #34d399 | Passed tests, completion, publish |
| `--error` | #f87171 | Failed tests, ошибки компиляции |
| `--warning` | #fbbf24 | Предупреждения, retry |
| `--text-primary` | #e0e0e0 | Основной текст |
| `--text-secondary` | #a0a0b0 | Метаданные, labels |
| `--text-muted` | #6b7280 | Disabled, placeholders |
| `--border` | #3a3b4f | Границы элементов |

**Тематические цвета (topics):** Collections #f59e0b, Streams #14b8a6, OOP #a78bfa, Exceptions #f87171, Generics #60a5fa

**Контрастность:** accent на bg-base = 4.7:1 (WCAG AA). Success/Error на bg-surface ≥ 4.5:1.

### Typography System

**Два шрифта — два контекста:**

- `--font-ui: system-ui, -apple-system, sans-serif` — весь UI (навигация, формы, таблицы, кнопки)
- `--font-code: 'JetBrains Mono', 'Fira Code', monospace` — Monaco editor, code blocks, inline code

**Типографическая шкала:**

| Токен | Размер | Использование |
|-------|--------|---------------|
| `--text-xs` | 0.75rem (12px) | Badges, status labels |
| `--text-sm` | 0.8125rem (13px) | Secondary metadata, hints |
| `--text-base` | 0.875rem (14px) | Основной контент, формы |
| `--text-lg` | 1rem (16px) | Section headers |
| `--text-xl` | 1.25rem (20px) | Page titles |
| `--text-2xl` | 1.5rem (24px) | Главные заголовки |

**Принципы:** UI-текст — нейтральный, деловой. Code-текст — моноширинный с высотой строки 1.6 для читаемости.

### Spacing & Layout Foundation

**8px base spacing unit:**

| Токен | Значение | Использование |
|-------|----------|---------------|
| `--space-1` | 4px | Внутри компонентов |
| `--space-2` | 8px | Базовый gap |
| `--space-3` | 12px | Compact padding |
| `--space-4` | 16px | Standard padding |
| `--space-6` | 24px | Section gaps |
| `--space-8` | 32px | Layout gaps |

**Ученик:** просторный layout. Редактор занимает максимум пространства. Задание — фиксированная панель ~400px.

**Ментор:** компактный dashboard layout. Sidebar 220px/60px. Content area — fluid. Tables с плотными строками.

### Accessibility Considerations

- Контраст ≥ 4.5:1 для основного текста (WCAG AA)
- Focus indicators: `outline: 2px solid var(--accent)` на всех интерактивных элементах
- Минимальные touch targets: 44×44px (кнопки, иконки sidebar)
- Семантический HTML: `<button>` для действий, `<nav>` для навигации, `role="status"` для live-регионов результатов
- Monaco Editor: встроенная поддержка keyboard navigation

## Design Direction Decision

### Design Directions Explored

Прототипы (`docs/ux-design-directions.html`, `docs/mentor-prototype.html`) представляют единое дизайн-направление — **"Professional Dark IDE"**:
- Тёмная тема как основа (не опция)
- Плотный information density у ментора
- Просторный focus mode у ученика
- Monaco как якорь визуального языка

Альтернативные направления не рассматривались — существующие прототипы уже прошли визуальную валидацию и полностью соответствуют требованиям.

### Chosen Direction

**"Professional Dark IDE"** — единственное и окончательное направление.

Ключевые характеристики:
- Тёмная тема #1a1b26 (как IntelliJ Darcula)
- Синий акцент #4a78e0 (профессионально, не агрессивно)
- Тематическая палитра для цветовой идентификации топиков
- Monaco Editor как центральный визуальный элемент для ученика
- Collapsible sidebar для ментора

### Design Rationale

1. **Целевая аудитория ожидает dark theme.** Java-разработчики 18-25 лет — 80%+ используют dark IDE. Светлая тема создаст когнитивный диссонанс
2. **Monaco диктует стиль.** Редактор — центральный элемент. Вся UI должна с ним совпадать визуально
3. **Профессиональный, не игровой.** Цель — ощущение "настоящего инструмента", не учебной платформы с котиками и наградами

### Implementation Approach

- HTML/CSS прототипы → React компоненты с теми же CSS custom properties
- Monaco Editor через `@monaco-editor/react` с темой `vs-dark`
- Никаких UI-фреймворков — чистые компоненты на дизайн-токенах

## User Journey Flows

### Journey 1: Ученик — Первый вход и первая задача

```
Invite Link → Register → Catalog → Pick Task → Preview → Editor → Submit → Result
```

```mermaid
flowchart TD
    A[Invite URL] --> B[pageRegister\nимя + пароль]
    B --> C{Валидация}
    C -->|OK| D[pageCatalog\nСписок тем]
    C -->|Ошибка| B
    D --> E[Выбор задачи\nКарточка темы]
    E --> F[pagePreview\nОписание + метаданные]
    F --> G[pageEditor\nMonaco + задание]
    G --> H{Ctrl+Enter}
    H --> I[Прогресс-бар\nSSE stream]
    I --> J{Результат}
    J -->|12/12| K[Success banner\n+ confetti]
    J -->|partial| L[Failure panel\nДетали тестов]
    J -->|compile error| M[Error panel\nСтрока ошибки]
    K --> N[pageSolutions\nРешения других]
    K --> O[Следующая задача →]
    L --> G
    L --> P{Застрял?}
    P -->|да| Q[Эталонное решение\nOverlay]
    M --> G
```

### Journey 2: Ученик — Повторный сеанс

```
Login → Catalog (с прогрессом) → Continue задача → Success → Profile
```

- Открыл страницу → pageLogin → ввёл имя/пароль → pageCatalog
- Прогресс-бары тем отражают историю: "Collections 3/10"
- Незавершённая задача → код автосохранён в Monaco
- После решения → прогресс обновился → pageProfile показывает динамику

### Journey 3: Ментор — Создание задачи через форму

```
Sidebar → Create Task → Fill Form → AI Generate → Review → Validate → Publish
```

```mermaid
flowchart TD
    A[Sidebar: Создать задачу] --> B[pageTaskCreate\nПустая форма]
    B --> C[Заполнить: тип, тема, сложность,\nназвание, описание]
    C --> D{Тип задачи}
    D -->|completion/bugfix| E[Поле starter-кода]
    D -->|from-scratch| F[Без starter-кода]
    E --> G[Кнопка: Сгенерировать]
    F --> G
    G --> H[SSE: AI генерирует\nUI не заблокирован]
    H --> I{AI результат}
    I -->|OK| J[Поля заполнены\nрешение + тесты]
    I -->|плохой| K[Перегенерировать]
    K --> G
    J --> L[Ментор редактирует\nпри необходимости]
    L --> M[Запустить валидацию]
    M --> N{Judge0}
    N -->|6/6| O[Опубликовать]
    N -->|fail| L
    O --> P[pageTaskList\nЗадача published]
```

### Journey 4: Ментор — Batch-импорт из Markdown

```
pageImport → Drag MD file → Pipeline starts → Review each → Publish all
```

- Drag-and-drop .md файл → система парсит задачи → создаёт черновики
- Smart Pipeline: AI обрабатывает задачи по одной (SSE-обновления)
- Ментор ревьюит параллельно: пока AI генерирует задачу 3, ментор уже проверяет задачу 1
- Финал: все задачи в статусе `ready` → mass-publish одной кнопкой

### Journey Patterns

**Navigation:** Breadcrumbs для ученика (Каталог > Collections > Task). Sidebar highlight для ментора (активный пункт).

**Feedback:** Все async-операции → inline progress indicator. Никогда пустой экран без статуса.

**Error Recovery:** Ошибка компиляции → подсветка строки + кнопка "Попробовать ещё". AI-ошибка → "Перегенерировать" рядом с полем.

**Empty States:** Нет решений других учеников → показываем эталонное. Нет задач в теме → "Ментор скоро добавит задачи". Нулевой прогресс → "Начни с этой →" с highlighted card.

## Component Strategy

### Design System Components

Компоненты из собственной дизайн-системы (CSS custom properties, уже реализованы в прототипах):

**Foundation (базовые):** Button (primary/secondary/ghost/danger), Badge (тип задачи, сложность), Input/Textarea, Select/Dropdown, Modal/Overlay, Tooltip

**Layout:** TopNav (ученик), Sidebar (ментор), Card, Split Panel, Tab Bar

### Custom Components

**1. MonacoEditorWrapper**
- **Purpose:** Редактор Java-кода с настройками под платформу
- **States:** ready, submitting (disabled), error-highlight (строка с ошибкой компиляции)
- **Config:** theme: vs-dark, language: java, minimap: off, fontSize: 14, tabSize: 4
- **Keyboard:** Ctrl+Enter → submit, Alt+1 → toggle task panel, все стандартные Monaco shortcuts
- **Accessibility:** Monaco встроенная поддержка keyboard navigation

**2. TestResultPanel**
- **Purpose:** Отображение результатов sandbox-проверки
- **States:** loading (прогресс-бар с SSE), success (12/12 + confetti), partial (N/12 + детали), compile-error (строка + сообщение), sse-reconnecting ("Переподключаемся...")
- **Content:** Общий счёт + expandable список тестов с expected/actual

**3. TaskCard**
- **Purpose:** Карточка задачи в каталоге
- **States:** not-started, in-progress, solved
- **Variants:** compact (в списке), featured ("Начни с этой →")
- **Content:** Название, тип-badge, сложность-badge, topic-color accent

**4. TopicProgressBar**
- **Purpose:** Прогресс по теме в каталоге и профиле
- **Content:** Цветная полоса + "X/N решено" + название темы
- **Color:** Привязан к topic-color токену

**5. SmartPipelineView**
- **Purpose:** Визуализация batch-импорта для ментора
- **States каждого item:** pending (серый), generating (spinner), ready (зелёный), error (красный), published (синий)
- **Live:** SSE-обновления без перезагрузки страницы

**6. AIGenerationStatus**
- **Purpose:** Inline статус AI-генерации в форме создания задачи
- **States:** idle, generating (spinner), ready (зелёная галочка + кнопка "Перегенерировать"), error
- **Non-blocking:** не перекрывает форму

**7. StuckOverlay**
- **Purpose:** Эталонное решение с обучающим контекстом
- **Content:** Мягкий заголовок "Вот один из способов решить это", Java-код с подсветкой, кнопка закрыть
- **Tone:** НЕ "правильный ответ", а "один из подходов"

**8. StudentActivityTable**
- **Purpose:** Таблица ученик × задача для ментора
- **Features:** Expandable rows (детали по задачам), цветовые статусы (solved/attempted/not-started), hover для просмотра кода решения

### Component Implementation Strategy

- Все компоненты на React + CSS custom properties (без UI-фреймворков)
- Shared компоненты в `/src/components/shared/`
- Student-only в `/src/components/student/`
- Mentor-only в `/src/components/mentor/`

### Implementation Roadmap

**Phase 1 — Core (критичные для MVP):**
MonacoEditorWrapper, TestResultPanel, TaskCard, TopicProgressBar

**Phase 2 — Supporting:**
StuckOverlay, AIGenerationStatus, SmartPipelineView

**Phase 3 — Enhancement:**
StudentActivityTable, confetti animation, SSE-reconnect indicator

## UX Consistency Patterns

### Button Hierarchy

| Уровень | Вид | Использование |
|---------|-----|---------------|
| **Primary** | Filled accent `#4a78e0` | Одно главное действие на экране: "Отправить", "Опубликовать" |
| **Secondary** | Outlined accent | Вторичные действия: "Запустить", "Перегенерировать" |
| **Ghost** | Text only | Третичные: "Отмена", "Назад", nav-ссылки |
| **Danger** | Filled error red | Деструктивные: "Удалить задачу" (только у ментора) |

**Правила:** Не более одной primary кнопки на экране. Disabled state: opacity 0.5, cursor not-allowed. Loading state: spinner внутри кнопки, текст сохраняется.

### Feedback Patterns

**Inline (не модальные):**
- **Success:** Зелёный баннер снизу редактора / сверху страницы. Авто-dismiss через 5 сек или по крестику
- **Error:** Красный баннер с описанием и recovery action
- **Warning:** Жёлтый inline-hint (не блокирующий)
- **Info:** Нейтральный banner для статусных сообщений

**Real-time (SSE):**
- Прогресс-бар с текстовым статусом ("Компилируем... 3/12...")
- Pipeline items: цветовые индикаторы + анимация при изменении статуса
- SSE reconnect: "Переподключаемся..." (не "Ошибка!")

### Form Patterns

- Валидация: inline под полем, при blur (не при typing)
- Required fields: нет красных звёздочек — только проверка при submit
- AI-генерированные поля: subtle border + иконка AI + "Перегенерировать"
- Submit disabled пока обязательные поля пусты

### Navigation Patterns

**Ученик (топнав):**
- Активная страница: подчёркивание + accent color
- Breadcrumb: "Каталог > Collections > Arrays.sort" — только на pageEditor
- "← Назад" в pagePreview и pageEditor

**Ментор (sidebar):**
- Expanded: иконка + текст, active item: accent background
- Collapsed: только иконка, tooltip при hover
- Persist state в localStorage

### Modal & Overlay Patterns

- Overlay: `rgba(0,0,0,0.7)` backdrop
- Close: крестик + клик вне + Escape
- НЕ используем для подтверждения действий ("вы уверены?")
- Используем только для: просмотр кода решения, показ эталона, QR-код инвайта

### Empty States

- Нулевой прогресс темы: "Начни с первой задачи →" с highlighted карточкой
- Нет решений других учеников: показываем только эталонное (fallback)
- Пустой dashboard: заглушки с подсказками ("Создайте первую задачу →")
- Нет учеников: "Поделитесь invite-ссылкой →"

### Loading States

- Skeleton screens для таблиц и списков при первой загрузке
- Spinner внутри кнопки при submit/generate
- Прогресс-бар для sandbox (SSE, реальное время)
- Скрытый spinner для AI генерации (inline, не full-screen)

## Responsive Design & Accessibility

### Responsive Strategy

**Desktop-only продукт.** codeLearnPlatform сознательно не поддерживает mobile/tablet:

- Monaco Editor требует полноценной клавиатуры и большого экрана
- Split-panel layout (задание + редактор) неработоспособен на < 768px
- Менторский dashboard с таблицами требует ≥ 1280px

**Это осознанное решение**, задокументированное в PRD:
- Ученик: минимум **1024px**
- Ментор: минимум **1280px**

При попытке открыть на мобильном → блок-экран: *"codeLearnPlatform создан для работы на компьютере. Откройте на ноутбуке или десктопе."*

### Breakpoint Strategy

| Breakpoint | Ширина | Контекст |
|------------|--------|---------|
| `--bp-student-min` | 1024px | Минимум для ученика |
| `--bp-mentor-min` | 1280px | Минимум для ментора |
| `--bp-wide` | 1440px | Комфортный desktop |
| `--bp-ultrawide` | 1920px | Широкоформатные мониторы |

На 1920px+ ученик: редактор расширяется. Ментор: sidebar фиксирован, контент-зона шире.

### Accessibility Strategy

**Целевой уровень: WCAG 2.1 Level AA** (MVP) с фокусом на:

1. **Keyboard navigation:** Всё управляется клавиатурой. Tab order логичный. Ctrl+Enter, Alt+1, стандартные Monaco shortcuts
2. **Color contrast:** Все основные пары ≥ 4.5:1. Topic-цвета используются только как акценты (не единственный индикатор)
3. **Screen readers:** Семантический HTML. `aria-live="polite"` для результатов тестов. `aria-label` для иконочных кнопок. `role="status"` для SSE-обновлений
4. **Focus management:** После открытия модального окна — фокус внутрь. После закрытия — возврат к triggering element
5. **Motion:** Confetti анимация — уважаем `prefers-reduced-motion`

**НЕ в scope MVP:**
- Screen reader полная оптимизация (Monaco имеет ограниченную поддержку)
- High contrast mode
- WCAG AAA

### Testing Strategy

**Responsive:**
- Chrome DevTools для проверки breakpoints
- Тест на 1024px, 1280px, 1440px, 1920px
- Firefox и Edge для cross-browser (Chrome/Firefox/Edge — целевые браузеры)

**Accessibility:**
- axe DevTools browser extension — автоматические проверки
- Keyboard-only navigation тест (Tab + Enter + Escape)
- Contrast Checker для всех color pairs

### Implementation Guidelines

**Для разработчика:**

```css
/* Блокировка мобильных устройств */
@media (max-width: 1023px) {
  body::before {
    content: "Откройте на компьютере";
    /* fullscreen overlay */
  }
}

/* Предпочтение без анимаций */
@media (prefers-reduced-motion: reduce) {
  .confetti-animation { display: none; }
  * { transition: none !important; }
}
```

- Semantic HTML первично: `<main>`, `<nav>`, `<section>`, `<article>`
- ARIA только там, где семантика HTML недостаточна
- `aria-live` regions для динамически обновляемого контента (test results, pipeline status)
- Focus trap в модальных окнах (библиотека `focus-trap-react` или нативный `inert`)
