# Отчёт о прогоне автотестов

**Дата прогона:** 19.12.2025
**Окружение:** Node.js v22.22.3, npm 10.9.8, Vitest 5
**Команда:** `npm test`
**Результат:** ✅ успешно — **232 теста из 232 пройдены**, 26 файлов из 26, длительность 40.87 с

```text
$ npm test

 ✓ tests/api.v1.cabinet.test.ts              (37 tests)
 ✓ tests/insights.patients.test.ts           (14 tests)
 ✓ tests/insights.attention.test.ts          (13 tests)
 ✓ tests/insights.patientAnalytics.test.ts   (12 tests)
 ✓ tests/sessionMetrics.test.ts              (12 tests)
 ✓ tests/api.v1.test.ts                      (11 tests)
 ✓ tests/skins.shop.test.ts                  (10 tests)
 ✓ tests/insights.dashboard.test.ts          ( 9 tests)
 ✓ tests/analytics.test.ts                   ( 8 tests)
 ✓ tests/classifier.test.ts                  ( 8 tests)
 ✓ tests/csv.export.test.ts                  ( 8 tests)
 ✓ tests/game.test.ts                        ( 8 tests)
 ✓ tests/pluralize.test.ts                   ( 8 tests)
 ✓ tests/progress.test.ts                    ( 8 tests)
 ✓ tests/trend.format.test.ts                ( 8 tests)
 ✓ tests/ui.patient-tabs.test.tsx            ( 8 tests)
 ✓ tests/api.legacy-removed.test.ts          ( 6 tests)
 ✓ tests/api.v1.patient-management.test.ts   ( 6 tests)
 ✓ tests/auth.test.ts                        ( 6 tests)
 ✓ tests/db.migration.test.ts                ( 6 tests)
 ✓ tests/demo-data.test.ts                   ( 6 tests)
 ✓ tests/routes.test.ts                      ( 6 tests)
 ✓ tests/ui.navigation.test.tsx              ( 5 tests)
 ✓ tests/isolation.test.ts                   ( 4 tests)
 ✓ tests/ui.charts-partial.test.tsx          ( 3 tests)
 ✓ tests/pwa.test.ts                         ( 2 tests)

 Test Files  26 passed (26)
      Tests  232 passed (232)
   Duration  40.87s
```

---

## Что проверяет критический путь

### Путь ребёнка — вход по коду, калибровка, занятие, результат

| Файл | Тестов | Проверяемые сценарии |
| --- | ---: | --- |
| `tests/api.v1.test.ts` | 11 | вход по игровому коду, профиль ребёнка, сохранение калибровки, `POST /api/sessions`, чтение агрегатов |
| `tests/classifier.test.ts` | 8 | классификация выдоха: тишина, спокойный выдох, крик, шум; пороги качества |
| `tests/game.test.ts` | 8 | физика шарика: подъём на выдохе, падение в паузе, отсутствие проигрыша |
| `tests/sessionMetrics.test.ts` | 12 | расчёт длительности, циклов, стабильности и качества занятия |
| `tests/progress.test.ts` | 8 | прогресс сессии: техническая пауза не сбрасывает таймер, прогресс и монеты |
| `tests/skins.shop.test.ts` | 10 | покупка скина, списание монет, повторная покупка, запрет отрицательного баланса |
| `tests/demo-data.test.ts` | 6 | 5 клинических сценариев на 8 недель, возрастная группа 5–10 лет |

### Путь специалиста — вход, дашборд, карточка, экспорт

| Файл | Тестов | Проверяемые сценарии |
| --- | ---: | --- |
| `tests/api.v1.cabinet.test.ts` | 37 | дашборд, пациенты, сессии, отчёты и настройки кабинета: коды ответов, состав полей, граничные случаи |
| `tests/api.v1.patient-management.test.ts` | 6 | создание и редактирование пациента, назначения и их версии |
| `tests/isolation.test.ts` | 4 | изоляция пациентов (`403` на чужого), доступ администратора, аудит без персональных данных |
| `tests/auth.test.ts` | 6 | вход, выход, cookie-сессия, истечение токена |
| `tests/insights.dashboard.test.ts` | 9 | недельная регулярность, средние значения, пропуски |
| `tests/insights.patients.test.ts` | 14 | агрегаты по пациенту, фильтры периода и режима |
| `tests/insights.attention.test.ts` | 13 | признаки «требует внимания» и объяснение причины |
| `tests/insights.patientAnalytics.test.ts` | 12 | восьминедельная динамика, тренды, пустые недели |
| `tests/csv.export.test.ts` | 8 | экспорт CSV: заголовки, экранирование, соответствие выборке |
| `tests/analytics.test.ts` | 8 | клинические KPI и их устойчивость к пропускам |

### Интерфейс, маршруты и PWA

| Файл | Тестов | Проверяемые сценарии |
| --- | ---: | --- |
| `tests/ui.navigation.test.tsx` | 5 | переходы «Дашборд → Пациенты → Занятия → Настройки» грузят нужные данные |
| `tests/ui.patient-tabs.test.tsx` | 8 | вкладки карточки пациента и переключение периода |
| `tests/ui.charts-partial.test.tsx` | 3 | неполные данные графиков отображаются как пропуски |
| `tests/routes.test.ts` | 6 | состав маршрутов приложения, редиректы, отсутствие удалённых legacy-страниц |
| `tests/db.migration.test.ts` | 6 | идемпотентность миграций и повторный запуск |
| `tests/pwa.test.ts` | 2 | service worker кэширует статику и **не кэширует** ответы `/api/*` |
| `tests/api.legacy-removed.test.ts` | 6 | удалённый legacy-API отвечает `404` и не возвращается |
| `tests/trend.format.test.ts`, `tests/pluralize.test.ts` | 16 | форматирование трендов и склонений в текстах интерфейса |

---

## Как воспроизвести

```bash
npm install
npm test              # только тесты
npm run check         # lint + test + build (как в CI-прогоне перед защитой)
```

На момент прогона `npm run check` проходит без ошибок: ESLint с `--max-warnings 0`, 232 теста, TypeScript-проверка и production-сборка.
