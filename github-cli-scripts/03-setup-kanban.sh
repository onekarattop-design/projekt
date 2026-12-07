#!/bin/bash
# Лабораторная 2.2: Kanban, Панели мониторинга, Процесс

set -e

REPO_OWNER="onekarattop-design"
REPO_NAME="projekt"

echo "=== Лаба 2.2: Kanban, Дашборды, Процесс ==="

# 1. Метки для Kanban (задача 4)
echo "Метки для Kanban..."
gh label create "данные" --color "FBCA04" --description "Работы с данными" --repo $REPO_OWNER/$REPO_NAME 2>/dev/null || echo "Метка данные уже существует"
gh label create "ux" --color "0075CA" --description "UX/UI" --repo $REPO_OWNER/$REPO_NAME 2>/dev/null || echo "Метка ux уже существует"

# Назначение меток PBI #11
gh issue edit 11 --add-label "данные,ux" --repo $REPO_OWNER/$REPO_NAME

# 2. Поле PUL Ticket ID (задача 6)
# Создается в браузере в Settings проекта -> Custom fields -> PUL Ticket ID (Text)
# Значение PUG-1234 ставится в задаче #11

# 3. Задачи внешней команды (Лаба 3)
echo "Создание задач внешней команды..."
gh issue create --repo $REPO_OWNER/$REPO_NAME --title "Интеграция с метеорологической службой" --body "PBI, команда External integrations" --label "pbi"
gh issue create --repo $REPO_OWNER/$REPO_NAME --title "Интеграция с корпоративными данными доставок" --body "PBI, команда External integrations" --label "pbi"

# 4. Milestone для маркера "Команда в отпуске" (Лаба 3)
echo "Создание milestone для маркера..."
gh api repos/onekarattop-design/projekt/milestones -f title="Команда в отпуске" -f due_on="2026-11-27T00:00:00Z" -f description="Маркер на Roadmap" 2>/dev/null || echo "Milestone уже существует"

# Назначение milestone задаче #11 для отображения на Roadmap
gh issue edit 11 --milestone "Команда в отпуске" --repo $REPO_OWNER/$REPO_NAME

echo "=== Лаба 2.2/3: CLI часть завершена ==="
echo "Остальное в браузере:"
echo "1. GitHub Projects -> Settings -> Custom fields:"
echo "   - Service class (Single select): Ускоренная, Стандартная"
echo "   - PUL Ticket ID (Text)"
echo "2. На доске: View -> Swimlanes -> Service class"
echo "3. Roadmap вид: New view -> Roadmap -> Date fields: Start date / Target date"
echo "   Group by: Team, Filter: label:pbi -status:Done"
echo "4. Markers: включить Milestone в Roadmap"
echo "5. Перестановки: изменить даты у задач #17, #18, #11 в таблице"