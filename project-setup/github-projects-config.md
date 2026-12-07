# Настройка GitHub Projects (Лабы 2.1, 2.2, 3)
## Аналог Azure Boards / Delivery Plans

---

## 1. Создание проекта

1. Откройте репозиторий: `https://github.com/onekarattop-design/projekt`
2. Вкладка **Projects** → **New project** (или **Link a project** → **New project**)
3. Выберите шаблон **Board**
4. Название: `Parts Unlimited`
5. Нажмите **Create project**

---

## 2. Настройка полей (Settings → Fields)

### 2.1. Статусы (Status) - Задача 2.1
Замените стандартные колонки на:
| Порядок | Название | Описание |
|---------|----------|----------|
| 1 | New | Новые задачи |
| 2 | Approved | Утверждено |
| 3 | Committed | Закончено кодирование |
| 4 | Done | Готово |

> В Settings → поле **Status** → переименуйте/добавьте значения → Save changes

---

### 2.2. Итерации (Iteration) - Задача 2.1
Создайте новое поле:
- **Field name**: `Iteration`
- **Type**: `Iteration`
- Нажмите **Save**

В открывшемся поле Iteration:
- **Duration**: 2 weeks
- Добавьте 3 итерации:
  - `Sprint 1` (уже пройден)
  - `Sprint 2` (текущий)
  - `Sprint 3` (будущий)
- Нажмите **Save changes**

---

### 2.3. Оставшаяся работа (Remaining work) - Задача 2.1
- **Field name**: `Remaining work`
- **Type**: `Number`
- **Save**

---

### 2.4. Активность (Activity) - Задача 2.1
- **Field name**: `Activity`
- **Type**: `Single select`
- **Options**: `Development`, `Design`
- **Save**

---

### 2.5. Команда (Team) - Лаба 3
- **Field name**: `Team`
- **Type**: `Single select`
- **Options**: `PUL-Web`, `External integrations`
- **Save**

---

### 2.6. Даты (Start date, Target date) - Лаба 3
- **Field name**: `Start date` → **Type**: `Date` → **Save**
- **Field name**: `Target date` → **Type**: `Date` → **Save**

---

### 2.7. Класс сервиса (Service class) - Задача 2.2 (дорожки)
- **Field name**: `Service class`
- **Type**: `Single select`
- **Options**: `Ускоренная`, `Стандартная`
- **Save**

---

### 2.8. PUL Ticket ID - Задача 2.2 (поле процесса)
- **Field name**: `PUL Ticket ID`
- **Type**: `Text`
- **Save**

---

## 3. Заполнение полей у задач

### Через таблицу (View → Table) - быстрее
1. Переключите вид на **Table** (New view → Table)
2. Включите колонки: `Iteration`, `Remaining work`, `Activity`, `Team`, `Start date`, `Target date`, `Service class`, `PUL Ticket ID` (View → Fields)
3. Заполните ячейки:

| Задача | Iteration | Remaining work | Activity | Team | Start date | Target date | Service class | PUL Ticket ID |
|--------|-----------|----------------|----------|------|------------|-------------|---------------|---------------|
| #9 Эпик: Обучение продуктам | Sprint 2 | - | - | PUL-Web | 2026-11-22 | 2026-12-05 | Стандартная | - |
| #10 Фича: Осваиваем дашборды | Sprint 2 | - | - | PUL-Web | 2026-11-22 | 2026-12-05 | Стандартная | - |
| #11 PBI: Просмотреть новые учебники | Sprint 2 | - | - | PUL-Web | 2026-11-22 | 2026-12-05 | Ускоренная | PUG-1234 |
| #12 PBI: Видеть недавно просмотренные | Sprint 2 | - | - | PUL-Web | 2026-11-22 | 2026-12-05 | Ускоренная | - |
| #13 PBI: Запрашивать новые материалы | Sprint 2 | - | - | PUL-Web | 2026-11-22 | 2026-12-05 | Стандартная | - |
| #15 Task: Добавить страницу | Sprint 2 | 8 | Development | PUL-Web | 2026-11-22 | 2026-12-05 | - | - |
| #16 Task: Оптимизация запроса | Sprint 2 | 3 | Design | PUL-Web | 2026-11-22 | 2026-12-05 | - | - |
| #17 Интеграция с метеослужбой | - | - | - | External integrations | 2026-11-09 | 2026-11-27 | - | - |
| #18 Интеграция с данными доставок | - | - | - | External integrations | 2026-11-30 | 2026-12-18 | - | - |

---

## 4. Иерархия (Sub-issues) - Задача 2.1

В браузере на странице каждой родительской задачи:

| Родитель | Дочерние (Add sub-issues → Add existing issue) |
|----------|-----------------------------------------------|
| #9 Эпик: Обучение продуктам | #10 Фича: Осваиваем дашборды |
| #10 Фича: Осваиваем дашборды | #11, #12, #13 (три PBI) |
| #11 PBI: Просмотреть новые учебники | #15, #16 (две задачи) |

---

## 5. Настройка доски (Board View)

### 5.1. Колонки статусов
Уже настроены в поле Status: `New`, `Approved`, `Committed`, `Done`

### 5.2. WIP-лимит (Задача 2.2)
- На доске нажмите ⋯ у колонки **Утверждено QA** (если добавили)
- Если есть пункт **Set limit** → поставьте `1`
- В GitHub Projects лимит может отсутствовать — отметьте в отчёте

### 5.3. Определение выполнения (Definition of Done)
В поле Status → колонка **Утверждено QA** → Description: `Проходит все тесты`

### 5.3. Swimlanes (Дорожки)
- **По исполнителю**: View → Swimlanes → **Assignees**
- **По классу сервиса**: View → Swimlanes → **Service class**

### 5.4. Группировка
- View → Group by → **Assignees** (для ёмкости)
- View → Group by → **Team** (для Roadmap)

---

## 6. Roadmap (Delivery Plans) - Лаба 3

### 6.1. Создание вида
1. **New view** → выберите **Roadmap**
2. Переименуйте: `Поставка Веб-приложения`
3. Нажмите **View** → **Date fields**:
   - Start: `Start date`
   - End: `Target date`
4. **Group by** → `Team`
5. **Filter**: `label:pbi -status:Done`
6. **Save**

### 6.2. Маркеры (Milestones)
1. Создайте milestone: `Команда в отпуске` (due 2026-11-27)
2. Назначьте задаче #11: `gh issue edit 11 --milestone "Команда в отпуске"`
3. В Roadmap: **View** → **Markers** → включите **Milestone**

### 6.3. Масштаб
- Кнопка **Month** → переключение **Quarter** / **Month**
- Скриншоты обоих режимов

### 6.4. Перестановки (пункты 10-11)
В таблице (вид Table) измените даты:

| Задача | Start date | Target date |
|--------|------------|-------------|
| #18 Данные доставок | 2026-11-09 | 2026-11-27 |
| #17 Метеослужба | 2026-11-30 | 2026-12-18 |
| #11 PBI просмотр учебников | 2026-11-30 | 2026-12-18 |

Скриншот Roadmap **до** и **после** перестановок.

---

## 7. Виды для отчёта

| Вид | Назначение | Настройка |
|-----|------------|-----------|
| **View 1 (Board)** | Доска задач | Колонки Status, Swimlanes: Assignees |
| **Веб-задачи (Table)** | Запрос "Веб-задачи" | Filter: `label:task`, Save view |
| **Поставка Веб-приложения (Roadmap)** | План поставок | Date fields, Group by Team, Filter: `label:pbi -status:Done` |
| **Insights** | Дашборды | New chart: Burn up / Stacked bar по Iteration/Status |

---

## 8. Insights (Дашборды) - Задача 2.2

1. Вкладка **Insights** → **New chart**
2. **Name**: `Обучение продукту`
3. **Type**: Stacked bar / Column
4. **X-axis**: `Iteration`
5. **Group by**: `Status`
6. **Y-axis**: `Count of items` → потом **Configure** → `Sum of Remaining work`
7. **Filter**: `iteration:"Sprint 2"`
6. **Save**

---

## 9. Чек-лист для защиты

- [ ] Проект создан: `Parts Unlimited`
- [ ] Поля: Status (4 значения), Iteration (3 спринта), Remaining work, Activity, Team, Start/Target date, Service class, PUL Ticket ID
- [ ] Иерархия: Epic → Feature → 3 PBI → 2 Tasks (sub-issues)
- [ ] PBI расставлены по статусам: Approved, Committed, Done
- [ ] Task #15: Remaining work=8, Activity=Development, Assignee=you
- [ ] Swimlanes: Assignees (две полосы), Service class (две дорожки)
- [ ] Колонка "Утверждено QA" с WIP=1 и Description "Проходит все тесты"
- [ ] Roadmap: Group by Team, Filter label:pbi -status:Done, Marker Milestone
- [ ] Перестановки на Roadmap сделаны (скриншоты до/после)
- [ ] Insights: график "Обучение продукту"
- [ ] Вид "Веб-задачи" с фильтром label:task
- [ ] Поле PUL Ticket ID = PUG-1234 у задачи #11