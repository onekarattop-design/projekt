#!/bin/bash
# Лабораторная 2.0: Подготовка тестовых данных
# Аналог Azure DevOps Demo Generator через GitHub CLI
# Выполнить в терминале на любой ОС (Linux/macOS/Windows с Git Bash)

set -e

REPO_OWNER="onekarattop-design"
REPO_NAME="projekt"
PROJECT_NAME="Parts Unlimited"

echo "=== Лаба 2.0: Подготовка тестовых данных ==="
echo "Репозиторий: $REPO_OWNER/$REPO_NAME"

# 1. Проверка авторизации
echo "Проверка авторизации..."
gh auth status

# 2. Включение Issues (если отключены)
echo "Включение Issues..."
gh repo edit $REPO_OWNER/$REPO_NAME --enable-issues

# 3. Создание меток (аналог типов Work Items)
echo "Создание меток..."
gh label create "epic" --color "5319E7" --description "Крупная бизнес-цель" --repo $REPO_OWNER/$REPO_NAME 2>/dev/null || echo "Метка epic уже существует"
gh label create "feature" --color "0E8A16" --description "Функциональность" --repo $REPO_OWNER/$REPO_NAME 2>/dev/null || echo "Метка feature уже существует"
gh label create "pbi" --color "0075CA" --description "Product Backlog Item" --repo $REPO_OWNER/$REPO_NAME 2>/dev/null || echo "Метка pbi уже существует"
gh label create "task" --color "1D76DB" --description "Задача" --repo $REPO_OWNER/$REPO_NAME 2>/dev/null || echo "Метка task уже существует"
gh label create "bug" --color "D73A4A" --description "Ошибка" --repo $REPO_OWNER/$REPO_NAME 2>/dev/null || echo "Метка bug уже существует"

# 4. Создание Milestones (аналог Итераций/Спринтов)
echo "Создание Milestones..."
gh api repos/$REPO_OWNER/$REPO_NAME/milestones -f title="Sprint 1" -f due_on="2026-11-22T00:00:00Z" -f description="Первый спринт (уже пройден)" 2>/dev/null || echo "Sprint 1 уже существует"
gh api repos/$REPO_OWNER/$REPO_NAME/milestones -f title="Sprint 2" -f due_on="2026-12-06T00:00:00Z" -f description="Текущий спринт" 2>/dev/null || echo "Sprint 2 уже существует"
gh api repos/$REPO_OWNER/$REPO_NAME/milestones -f title="Sprint 3" -f due_on="2026-12-20T00:00:00Z" -f description="Будущий спринт" 2>/dev/null || echo "Sprint 3 уже существует"

# 5. Создание тестовых Issues (Work Items)
echo "Создание тестовых задач..."

# Epic
gh issue create --repo $REPO_OWNER/$REPO_NAME --title "Обучение продуктам" --body "Epic: Настройка плана развития функциональности сайта Parts Unlimited" --label "epic" --milestone "Sprint 2"

# Feature
gh issue create --repo $REPO_OWNER/$REPO_NAME --title "Осваиваем дашборды" --body "Feature: Функциональность для работы с панелями мониторинга" --label "feature" --milestone "Sprint 2"

# PBIs
gh issue create --repo $REPO_OWNER/$REPO_NAME --title "Как клиент, я хочу просмотреть новые учебники" --body "PBI: Клиент хочет видеть новые учебники на странице дашборда" --label "pbi" --milestone "Sprint 2"
gh issue create --repo $REPO_OWNER/$REPO_NAME --title "Как клиент, я хочу видеть недавно просмотренные учебники" --body "PBI: Клиент хочет видеть список недавно просмотренных учебников" --label "pbi" --milestone "Sprint 2"
gh issue create --repo $REPO_OWNER/$REPO_NAME --title "Как клиент, я хочу запрашивать новые материалы" --body "PBI: Клиент хочет иметь возможность отправлять запросы на новые учебные материалы" --label "pbi" --milestone "Sprint 3"

# Tasks
gh issue create --repo $REPO_OWNER/$REPO_NAME --title "Добавить страницу для самых последних учебников" --body "Task: Создание страницы для отображения самых последних учебников на дашборде" --label "task" --milestone "Sprint 2"
gh issue create --repo $REPO_OWNER/$REPO_NAME --title "Оптимизация запроса к данным для последних учебников" --body "Task: Оптимизация SQL-запроса для быстрой загрузки данных о последних учебниках" --label "task" --milestone "Sprint 2"

# 6. Заказы/Склад тестовые данные (Лаба 2.0)
gh issue create --repo $REPO_OWNER/$REPO_NAME --title "Заказы: создание нового заказа" --body "PBI: Форма и API для создания заказа дилера" --label "pbi" --milestone "Sprint 1"
gh issue create --repo $REPO_OWNER/$REPO_NAME --title "Склад: остатки комплектующих" --body "PBI: Показывать текущие остатки на складе" --label "pbi" --milestone "Sprint 1"
gh issue create --repo $REPO_OWNER/$REPO_NAME --title "Заказы: ошибка при пустом списке позиций" --body "Bug: Заказ создаётся без позиций, нужна валидация" --label "bug" --milestone "Sprint 1"
gh issue create --repo $REPO_OWNER/$REPO_NAME --title "Поставщики: справочник поставщиков" --body "PBI: CRUD для поставщиков" --label "pbi" --milestone "Sprint 2"
gh issue create --repo $REPO_OWNER/$REPO_NAME --title "Производство: план по заказам" --body "Epic: Расчёт плана производства по принятым заказам" --label "epic" --milestone "Sprint 2"
gh issue create --repo $REPO_OWNER/$REPO_NAME --title "Настроить логирование" --body "Task: Единый формат логов сервисов" --label "task" --milestone "Sprint 2"
gh issue create --repo $REPO_OWNER/$REPO_NAME --title "Доставка: статус отправки" --body "PBI: Отображать статус доставки заказа" --label "pbi" --milestone "Sprint 3"
gh issue create --repo $REPO_OWNER/$REPO_NAME --title "Документация: описание API" --body "Task: Описать эндпоинты в README" --label "task" --milestone "Sprint 3"

echo "=== Лаба 2.0 завершена ==="
echo "Проверьте: gh issue list --repo $REPO_OWNER/$REPO_NAME"