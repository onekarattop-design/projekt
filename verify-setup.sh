#!/bin/bash
# Скрипт проверки готовности всех лаб
# Запускать из корня репозитория: bash practical-labs/verify-setup.sh

set -e

REPO_OWNER="onekarattop-design"
REPO_NAME="projekt"

echo "=========================================="
echo "ПРОВЕРКА ГОТОВНОСТИ ЛАБОРАТОРНЫХ РАБОТ"
echo "Репозиторий: $REPO_OWNER/$REPO_NAME"
echo "=========================================="
echo ""

# Цвета
GREEN='\033[0;32m'
RED='\033[0;31m'
YELLOW='\033[1;33m'
NC='\033[0m'

check() {
    local desc=$1
    local cmd=$2
    echo -n "Проверка: $desc... "
    if eval "$cmd" >/dev/null 2>&1; then
        echo -e "${GREEN}OK${NC}"
        return 0
    else
        echo -e "${RED}FAIL${NC}"
        return 1
    fi
}

check_output() {
    local desc=$1
    local cmd=$2
    local expected=$3
    echo -n "Проверка: $desc... "
    output=$(eval "$cmd" 2>&1)
    if echo "$output" | grep -q "$expected"; then
        echo -e "${GREEN}OK${NC} ($expected)"
        return 0
    else
        echo -e "${RED}FAIL${NC}"
        echo "  Вывод: $output"
        return 1
    fi
}

FAIL_COUNT=0

echo "=== 1. ОКРУЖЕНИЕ ==="
check "Git установлен" "git --version"
check "GitHub CLI установлен" "gh --version"
check "GitHub CLI авторизован" "gh auth status"
check "Java доступна" "java -version"
check "Gradle wrapper (Clients)" "test -f src/Clients/gradlew"
check "Gradle wrapper (OrderService)" "test -f src/Backend/OrderService/gradlew"
check "Gradle wrapper (IntegrationService)" "test -f src/Backend/IntegrationService/gradlew"

echo ""
echo "=== 2. GITHUB REPOSITORY ==="
check "Репозиторий доступен" "gh repo view $REPO_OWNER/$REPO_NAME"
check "Issues включены" "gh repo view $REPO_OWNER/$REPO_NAME --json hasIssuesEnabled --jq '.hasIssuesEnabled' | grep -q true"
check "Projects включены" "gh repo view $REPO_OWNER/$REPO_NAME --json hasProjectsEnabled --jq '.hasProjectsEnabled' | grep -q true"
check "Actions включены" "gh repo view $REPO_OWNER/$REPO_NAME --json hasActionsEnabled --jq '.hasActionsEnabled' | grep -q true"

echo ""
echo "=== 3. ЛАБА 2.0: ТЕСТОВЫЕ ДАННЫЕ ==="
check "Milestone Sprint 1" "gh api repos/$REPO_OWNER/$REPO_NAME/milestones --jq '.[].title' | grep -q 'Sprint 1'"
check "Milestone Sprint 2" "gh api repos/$REPO_OWNER/$REPO_NAME/milestones --jq '.[].title' | grep -q 'Sprint 2'"
check "Milestone Sprint 3" "gh api repos/$REPO_OWNER/$REPO_NAME/milestones --jq '.[].title' | grep -q 'Sprint 3'"

check "Label epic" "gh label list --repo $REPO_OWNER/$REPO_NAME | grep -q epic"
check "Label feature" "gh label list --repo $REPO_OWNER/$REPO_NAME | grep -q feature"
check "Label pbi" "gh label list --repo $REPO_OWNER/$REPO_NAME | grep -q pbi"
check "Label task" "gh label list --repo $REPO_OWNER/$REPO_NAME | grep -q task"
check "Label bug" "gh label list --repo $REPO_OWNER/$REPO_NAME | grep -q bug"
check "Label данные" "gh label list --repo $REPO_OWNER/$REPO_NAME | grep -q данные"
check "Label ux" "gh label list --repo $REPO_OWNER/$REPO_NAME | grep -q ux"

check "Issue #9 (Epic)" "gh issue view 9 --repo $REPO_OWNER/$REPO_NAME --json title --jq '.title' | grep -q 'Обучение продуктам'"
check "Issue #10 (Feature)" "gh issue view 10 --repo $REPO_OWNER/$REPO_NAME --json title --jq '.title' | grep -q 'Осваиваем дашборды'"
check "Issue #11 (PBI)" "gh issue view 11 --repo $REPO_OWNER/$REPO_NAME --json title --jq '.title' | grep -q 'просмотреть новые учебники'"
check "Issue #15 (Task)" "gh issue view 15 --repo $REPO_OWNER/$REPO_NAME --json title --jq '.title' | grep -q 'Добавить страницу'"
check "Issue #16 (Task)" "gh issue view 16 --repo $REPO_OWNER/$REPO_NAME --json title --jq '.title' | grep -q 'Оптимизация запроса'"

echo ""
echo "=== 4. ЛАБА 2.1: ПЛАНИРОВАНИЕ ==="
check "Milestone Sprint 1 (due 2026-11-22)" "gh api repos/$REPO_OWNER/$REPO_NAME/milestones --jq '.[] | select(.title==\"Sprint 1\") | .due_on' | grep -q '2026-11-22'"
check "Milestone Sprint 2 (due 2026-12-06)" "gh api repos/$REPO_OWNER/$REPO_NAME/milestones --jq '.[] | select(.title==\"Sprint 2\") | .due_on' | grep -q '2026-12-06'"
check "Milestone Sprint 3 (due 2026-12-20)" "gh api repos/$REPO_OWNER/$REPO_NAME/milestones --jq '.[] | select(.title==\"Sprint 3\") | .due_on' | grep -q '2026-12-20'"

check "Issue #9 milestone Sprint 2" "gh issue view 9 --repo $REPO_OWNER/$REPO_NAME --json milestone --jq '.milestone.title' | grep -q 'Sprint 2'"
check "Issue #11 milestone Sprint 2" "gh issue view 11 --repo $REPO_OWNER/$REPO_NAME --json milestone --jq '.milestone.title' | grep -q 'Sprint 2'"
check "Issue #15 assignee" "gh issue view 15 --repo $REPO_OWNER/$REPO_NAME --json assignees --jq '.assignees[].login' | grep -q ."

echo ""
echo "=== 5. ЛАБА 2.2 / 3: KANBAN, ДАШБОРДЫ, ПЛАНЫ ПОСТАВОК ==="
check "Label данные" "gh label list --repo $REPO_OWNER/$REPO_NAME | grep -q данные"
check "Label ux" "gh label list --repo $REPO_OWNER/$REPO_NAME | grep -q ux"
check "Issue #11 labels" "gh issue view 11 --repo $REPO_OWNER/$REPO_NAME --json labels --jq '.labels[].name' | grep -q 'данные' && gh issue view 11 --repo $REPO_OWNER/$REPO_NAME --json labels --jq '.labels[].name' | grep -q ux"

check "Milestone 'Команда в отпуске'" "gh api repos/$REPO_OWNER/$REPO_NAME/milestones --jq '.[] | select(.title==\"Команда в отпуске\") | .due_on' | grep -q '2026-11-27'"
check "Issue #11 milestone 'Команда в отпуске'" "gh issue view 11 --repo $REPO_OWNER/$REPO_NAME --json milestone --jq '.milestone.title' | grep -q 'Команда в отпуске'"

check "Issue #17 (Метеослужба)" "gh issue view 17 --repo $REPO_OWNER/$REPO_NAME --json title --jq '.title' | grep -q 'метеорологической'"
check "Issue #18 (Данные доставок)" "gh issue view 18 --repo $REPO_OWNER/$REPO_NAME --json title --jq '.title' | grep -q 'корпоративными данными доставок'"

echo ""
echo "=== 6. ЛАБА 4.0: SELF-HOSTED RUNNER ==="
check "Runner зарегистрирован" "gh api repos/$REPO_OWNER/$REPO_NAME/actions/runners --jq '.runners | length' | grep -q '[1-9]'"
check "Runner mac-agent" "gh api repos/$REPO_OWNER/$REPO_NAME/actions/runners --jq '.runners[] | select(.name==\"mac-agent\") | .name' | grep -q 'mac-agent'"
check "Runner labels (gradle,java)" "gh api repos/$REPO_OWNER/$REPO_NAME/actions/runners --jq '.runners[] | select(.name==\"mac-agent\") | .labels[].name' | grep -q gradle && gh api repos/$REPO_OWNER/$REPO_NAME/actions/runners --jq '.runners[] | select(.name==\"mac-agent\") | .labels[].name' | grep -q java"

echo ""
echo "=== 7. ЛАБА 4.1: CI/CD WORKFLOW ==="
check "Workflow build.yml существует" "test -f .github/workflows/build.yml"
check "Workflow build.yml валиден" "gh workflow view build.yml --repo $REPO_OWNER/$REPO_NAME --json name --jq '.name' | grep -q Build"
check "Workflow имеет триггер push" "grep -q 'push:' .github/workflows/build.yml"
check "Workflow имеет триггер pull_request" "grep -q 'pull_request:' .github/workflows/build.yml"
check "Workflow имеет workflow_dispatch" "grep -q 'workflow_dispatch:' .github/workflows/build.yml"
check "Workflow использует matrix" "grep -q 'matrix:' .github/workflows/build.yml"
check "Workflow имеет 3 модуля" "grep -q 'src/Clients' .github/workflows/build.yml && grep -q 'src/Backend/OrderService' .github/workflows/build.yml && grep -q 'src/Backend/IntegrationService' .github/workflows/build.yml"
check "Workflow использует HTTPS для Maven" "grep -q 'https://repo1.maven.org/maven2' .github/workflows/build.yml"
check "Workflow загружает артефакты" "grep -q 'upload-artifact' .github/workflows/build.yml"

echo ""
echo "=== 8. ПРАКТИЧЕСКИЕ ФАЙЛЫ ==="
check "practical-labs папка" "test -d practical-labs"
check "github-cli-scripts" "test -d practical-labs/github-cli-scripts"
check "github-actions" "test -d practical-labs/github-actions"
check "runner-setup" "test -d practical-labs/runner-setup"
check "project-setup" "test -d practical-labs/project-setup"
check "docs" "test -d practical-labs/docs"
check "wiki" "test -d practical-labs/wiki"
check "verify-setup.sh" "test -f practical-labs/verify-setup.sh"

echo ""
echo "=========================================="
if [ $FAIL_COUNT -eq 0 ]; then
    echo -e "${GREEN}ВСЕ ПРОВЕРКИ ПРОЙДЕНЫ УСПЕШНО!${NC}"
    echo "Все лабораторные работы готовы к защите."
else
    echo -e "${RED}НАЙДЕНО ОШИБОК: $FAIL_COUNT${NC}"
    echo "Проверьте неудачные проверки выше."
fi
echo "=========================================="

exit $FAIL_COUNT