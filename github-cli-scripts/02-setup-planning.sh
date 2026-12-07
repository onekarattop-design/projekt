#!/bin/bash
# Лабораторная 2.1: Планирование (Azure Boards -> GitHub Projects)
# Настройка проекта, полей, иерархии Epic->Feature->PBI->Task

set -e

REPO_OWNER="onekarattop-design"
REPO_NAME="projekt"

echo "=== Лаба 2.1: Планирование ==="

# 1. Создание проекта (GitHub Project)
echo "Создание проекта в GitHub Projects..."
# Примечание: GitHub CLI не поддерживает создание Projects напрямую
# Это нужно сделать в браузере: репозиторий -> Projects -> New project -> Board
# Название: "Parts Unlimited"
# После создания скопируйте номер проекта (Project ID) из URL

# 2. Дополнительные метки для Лаб 2.1-2.2
echo "Создание дополнительных меток..."
gh label create "данные" --color "FBCA04" --description "Работы с данными" --repo $REPO_OWNER/$REPO_NAME 2>/dev/null || echo "Метка данные уже существует"
gh label create "ux" --color "0075CA" --description "UX/UI" --repo $REPO_OWNER/$REPO_NAME 2>/dev/null || echo "Метка ux уже существует"

# 3. Назначение меток существующим задачам (PBI #11 - "просмотреть новые учебники")
echo "Назначение меток задаче #11..."
gh issue edit 11 --add-label "данные,ux" --repo $REPO_OWNER/$REPO_NAME

# 4. Иерархия Epic -> Feature -> PBI -> Task (через sub-issues)
# Примечание: sub-issues настраиваются в браузере на странице задачи
# Epic #9 "Обучение продуктам" -> Feature #10 "Осваиваем дашборды" -> PBI #11, #12, #13 -> Tasks #15, #16

echo "=== Инструкция для браузера (выполнить вручную) ==="
echo "1. Откройте https://github.com/onekarattop-design/projekt/projects"
echo "2. Создайте проект 'Parts Unlimited' (Board)"
echo "3. Добавьте все Issues через Add item"
echo "4. Настройте поля в Settings проекта:"
echo "   - Status: New, Approved, Committed, Done"
echo "   - Iteration (тип Iteration): Sprint 1, Sprint 2, Sprint 3"
echo "   - Remaining work (тип Number)"
echo "   - Activity (Single select): Development, Design"
echo "   - Team (Single select): PUL-Web, External integrations"
echo "   - Start date, Target date (тип Date)"
echo "   - Service class (Single select): Ускоренная, Стандартная"
echo "   - PUL Ticket ID (тип Text)"
echo "5. Настройте иерархию через sub-issues:"
echo "   Epic #9 -> Feature #10 -> PBI #11, #12, #13 -> Tasks #15, #16"
echo "6. Заполните поля у задач (через таблицу или карточки)"

# 5. Назначение задачи #15 на себя (после создания проекта)
# gh issue edit 15 --add-assignee @me --repo $REPO_OWNER/$REPO_NAME

echo "=== Лаба 2.1: базовая настройка через CLI завершена ==="
echo "Остальное настраивается в браузере в GitHub Projects"