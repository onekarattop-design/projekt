<# 
.SYNOPSIS
    Скрипт проверки готовности всех лаб (Windows PowerShell)
.DESCRIPTION
    Проверяет готовность всех лабораторных работ 2.0-4.1
    Запускать из корня репозитория: .\practical-labs\verify-setup.ps1
#>

$REPO_OWNER = "onekarattop-design"
$REPO_NAME = "projekt"
$FAIL_COUNT = 0

function Check {
    param($Description, $ScriptBlock)
    Write-Host "Проверка: $Description... " -NoNewline
    try {
        $result = & $ScriptBlock
        if ($result) {
            Write-Host "OK" -ForegroundColor Green
            return $true
        } else {
            Write-Host "FAIL" -ForegroundColor Red
            $global:FAIL_COUNT++
            return $false
        }
    } catch {
        Write-Host "FAIL" -ForegroundColor Red
        Write-Host "  Ошибка: $($_.Exception.Message)" -ForegroundColor Red
        $global:FAIL_COUNT++
        return $false
    }
}

function CheckOutput {
    param($Description, $Command, $Expected)
    Write-Host "Проверка: $Description... " -NoNewline
    try {
        $output = & $Command 2>&1
        if ($output -match $Expected) {
            Write-Host "OK ($Expected)" -ForegroundColor Green
            return $true
        } else {
            Write-Host "FAIL" -ForegroundColor Red
            Write-Host "  Вывод: $output" -ForegroundColor Red
            $global:FAIL_COUNT++
            return $false
        }
    } catch {
        Write-Host "FAIL" -ForegroundColor Red
        Write-Host "  Ошибка: $($_.Exception.Message)" -ForegroundColor Red
        $global:FAIL_COUNT++
        return $false
    }
}

Write-Host "=========================================="
Write-Host "ПРОВЕРКА ГОТОВНОСТИ ЛАБОРАТОРНЫХ РАБОТ"
Write-Host "Репозиторий: $REPO_OWNER/$REPO_NAME"
Write-Host "=========================================="
Write-Host ""

Write-Host "=== 1. ОКРУЖЕНИЕ ==="
Check "Git установлен" { git --version }
Check "GitHub CLI установлен" { gh --version }
Check "GitHub CLI авторизован" { gh auth status }
Check "Java доступна" { java -version }
Check "Gradle wrapper (Clients)" { Test-Path "src/Clients/gradlew" }
Check "Gradle wrapper (OrderService)" { Test-Path "src/Backend/OrderService/gradlew" }
Check "Gradle wrapper (IntegrationService)" { Test-Path "src/Backend/IntegrationService/gradlew" }

Write-Host ""
Write-Host "=== 2. GITHUB REPOSITORY ==="
Check "Репозиторий доступен" { gh repo view $REPO_OWNER/$REPO_NAME }
Check "Issues включены" { (gh repo view $REPO_OWNER/$REPO_NAME --json hasIssuesEnabled --jq '.hasIssuesEnabled') -eq 'true' }
Check "Projects включены" { (gh repo view $REPO_OWNER/$REPO_NAME --json hasProjectsEnabled --jq '.hasProjectsEnabled') -eq 'true' }
Check "Actions включены" { (gh repo view $REPO_OWNER/$REPO_NAME --json hasActionsEnabled --jq '.hasActionsEnabled') -eq 'true' }

Write-Host ""
Write-Host "=== 3. ЛАБА 2.0: ТЕСТОВЫЕ ДАННЫЕ ==="
Check "Milestone Sprint 1" { gh api repos/$REPO_OWNER/$REPO_NAME/milestones --jq '.[].title' | Select-String 'Sprint 1' }
Check "Milestone Sprint 2" { gh api repos/$REPO_OWNER/$REPO_NAME/milestones --jq '.[].title' | Select-String 'Sprint 2' }
Check "Milestone Sprint 3" { gh api repos/$REPO_OWNER/$REPO_NAME/milestones --jq '.[].title' | Select-String 'Sprint 3' }

Check "Label epic" { gh label list --repo $REPO_OWNER/$REPO_NAME | Select-String 'epic' }
Check "Label feature" { gh label list --repo $REPO_OWNER/$REPO_NAME | Select-String 'feature' }
Check "Label pbi" { gh label list --repo $REPO_OWNER/$REPO_NAME | Select-String 'pbi' }
Check "Label task" { gh label list --repo $REPO_OWNER/$REPO_NAME | Select-String 'task' }
Check "Label bug" { gh label list --repo $REPO_OWNER/$REPO_NAME | Select-String 'bug' }
Check "Label данные" { gh label list --repo $REPO_OWNER/$REPO_NAME | Select-String 'данные' }
Check "Label ux" { gh label list --repo $REPO_OWNER/$REPO_NAME | Select-String 'ux' }

Check "Issue #9 (Epic)" { gh issue view 9 --repo $REPO_OWNER/$REPO_NAME --json title --jq '.title' | Select-String 'Обучение продуктам' }
Check "Issue #10 (Feature)" { gh issue view 10 --repo $REPO_OWNER/$REPO_NAME --json title --jq '.title' | Select-String 'Осваиваем дашборды' }
Check "Issue #11 (PBI)" { gh issue view 11 --repo $REPO_OWNER/$REPO_NAME --json title --jq '.title' | Select-String 'просмотреть новые учебники' }
Check "Issue #15 (Task)" { gh issue view 15 --repo $REPO_OWNER/$REPO_NAME --json title --jq '.title' | Select-String 'Добавить страницу' }
Check "Issue #16 (Task)" { gh issue view 16 --repo $REPO_OWNER/$REPO_NAME --json title --jq '.title' | Select-String 'Оптимизация запроса' }

Write-Host ""
Write-Host "=== 4. ЛАБА 2.1: ПЛАНИРОВАНИЕ ==="
Check "Milestone Sprint 1 (due 2026-11-22)" { gh api repos/$REPO_OWNER/$REPO_NAME/milestones --jq '.[] | select(.title=="Sprint 1") | .due_on' | Select-String '2026-11-22' }
Check "Milestone Sprint 2 (due 2026-12-06)" { gh api repos/$REPO_OWNER/$REPO_NAME/milestones --jq '.[] | select(.title=="Sprint 2") | .due_on' | Select-String '2026-12-06' }
Check "Milestone Sprint 3 (due 2026-12-20)" { gh api repos/$REPO_OWNER/$REPO_NAME/milestones --jq '.[] | select(.title=="Sprint 3") | .due_on' | Select-String '2026-12-20' }

Check "Issue #9 milestone Sprint 2" { gh issue view 9 --repo $REPO_OWNER/$REPO_NAME --json milestone --jq '.milestone.title' | Select-String 'Sprint 2' }
Check "Issue #11 milestone Sprint 2" { gh issue view 11 --repo $REPO_OWNER/$REPO_NAME --json milestone --jq '.milestone.title' | Select-String 'Sprint 2' }
Check "Issue #15 assignee" { gh issue view 15 --repo $REPO_OWNER/$REPO_NAME --json assignees --jq '.assignees[].login' | Select-String '.' }

Write-Host ""
Write-Host "=== 5. ЛАБА 2.2 / 3: KANBAN, ДАШБОРДЫ, ПЛАНЫ ПОСТАВОК ==="
Check "Label данные" { gh label list --repo $REPO_OWNER/$REPO_NAME | Select-String 'данные' }
Check "Label ux" { gh label list --repo $REPO_OWNER/$REPO_NAME | Select-String 'ux' }
Check "Issue #11 labels" { 
    $labels = gh issue view 11 --repo $REPO_OWNER/$REPO_NAME --json labels --jq '.labels[].name'
    $hasData = $labels | Select-String 'данные'
    $hasUx = $labels | Select-String 'ux'
    $hasData -and $hasUx
}

Check "Milestone 'Команда в отпуске'" { gh api repos/$REPO_OWNER/$REPO_NAME/milestones --jq '.[] | select(.title=="Команда в отпуске") | .due_on' | Select-String '2026-11-27' }
Check "Issue #11 milestone 'Команда в отпуске'" { gh issue view 11 --repo $REPO_OWNER/$REPO_NAME --json milestone --jq '.milestone.title' | Select-String 'Команда в отпуске' }

Check "Issue #17 (Метеослужба)" { gh issue view 17 --repo $REPO_OWNER/$REPO_NAME --json title --jq '.title' | Select-String 'метеорологической' }
Check "Issue #18 (Данные доставок)" { gh issue view 18 --repo $REPO_OWNER/$REPO_NAME --json title --jq '.title' | Select-String 'корпоративными данными доставок' }

Write-Host ""
Write-Host "=== 6. ЛАБА 4.0: SELF-HOSTED RUNNER ==="
Check "Runner зарегистрирован" { 
    $count = gh api repos/$REPO_OWNER/$REPO_NAME/actions/runners --jq '.runners | length'
    $count -gt 0
}
Check "Runner mac-agent" { gh api repos/$REPO_OWNER/$REPO_NAME/actions/runners --jq '.runners[] | select(.name=="mac-agent") | .name' | Select-String 'mac-agent' }
Check "Runner labels (gradle,java)" { 
    $labels = gh api repos/$REPO_OWNER/$REPO_NAME/actions/runners --jq '.runners[] | select(.name=="mac-agent") | .labels[].name'
    ($labels | Select-String 'gradle') -and ($labels | Select-String 'java')
}

Write-Host ""
Write-Host "=== 7. ЛАБА 4.1: CI/CD WORKFLOW ==="
Check "Workflow build.yml существует" { Test-Path ".github/workflows/build.yml" }
Check "Workflow build.yml валиден" { gh workflow view build.yml --repo $REPO_OWNER/$REPO_NAME --json name --jq '.name' | Select-String 'Build' }
Check "Workflow имеет триггер push" { Select-String 'push:' .github/workflows/build.yml }
Check "Workflow имеет триггер pull_request" { Select-String 'pull_request:' .github/workflows/build.yml }
Check "Workflow имеет workflow_dispatch" { Select-String 'workflow_dispatch:' .github/workflows/build.yml }
Check "Workflow использует matrix" { Select-String 'matrix:' .github/workflows/build.yml }
Check "Workflow имеет 3 модуля" { 
    (Select-String 'src/Clients' .github/workflows/build.yml) -and 
    (Select-String 'src/Backend/OrderService' .github/workflows/build.yml) -and 
    (Select-String 'src/Backend/IntegrationService' .github/workflows/build.yml)
}
Check "Workflow использует HTTPS для Maven" { Select-String 'https://repo1.maven.org/maven2' .github/workflows/build.yml }
Check "Workflow загружает артефакты" { Select-String 'upload-artifact' .github/workflows/build.yml }

Write-Host ""
Write-Host "=== 8. ПРАКТИЧЕСКИЕ ФАЙЛЫ ==="
Check "practical-labs папка" { Test-Path "practical-labs" }
Check "github-cli-scripts" { Test-Path "practical-labs/github-cli-scripts" }
Check "github-actions" { Test-Path "practical-labs/github-actions" }
Check "runner-setup" { Test-Path "practical-labs/runner-setup" }
Check "project-setup" { Test-Path "practical-labs/project-setup" }
Check "docs" { Test-Path "practical-labs/docs" }
Check "wiki" { Test-Path "practical-labs/wiki" }
Check "verify-setup.sh" { Test-Path "practical-labs/verify-setup.sh" }

Write-Host ""
Write-Host "=========================================="
if ($FAIL_COUNT -eq 0) {
    Write-Host "ВСЕ ПРОВЕРКИ ПРОЙДЕНЫ УСПЕШНО!" -ForegroundColor Green
    Write-Host "Все лабораторные работы готовы к защите."
} else {
    Write-Host "НАЙДЕНО ОШИБОК: $FAIL_COUNT" -ForegroundColor Red
    Write-Host "Проверьте неудачные проверки выше." -ForegroundColor Red
}
Write-Host "=========================================="

exit $FAIL_COUNT