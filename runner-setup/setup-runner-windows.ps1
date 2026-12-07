# Лабораторная 4.0: Настройка self-hosted runner (Windows)
# Аналог Azure Pipelines Agent (config.cmd / run.cmd)
# Выполнить в PowerShell от имени администратора

Write-Host "=== Лаба 4.0: Self-hosted Runner (Windows) ===" -ForegroundColor Cyan

# 1. Проверка окружения
Write-Host "Проверка окружения..."
$osInfo = Get-ComputerInfo
Write-Host "OS: $($osInfo.WindowsProductName) $($osInfo.WindowsVersion)"
Write-Host "Architecture: $($osInfo.CsProcessors[0].Architecture)"

# 2. Создание папки для runner (путь без пробелов)
$runnerDir = "C:\actions-runner"
Write-Host "Создание папки: $runnerDir"
New-Item -ItemType Directory -Force -Path $runnerDir | Out-Null
Set-Location $runnerDir

# 3. Скачивание runner
$runnerVersion = "2.338.2"
$arch = "x64"
$url = "https://github.com/actions/runner/releases/download/v${runnerVersion}/actions-runner-win-${arch}-${runnerVersion}.zip"
$zipPath = "$runnerDir\actions-runner.zip"

Write-Host "Скачивание runner v$runnerVersion для $arch..."
Invoke-WebRequest -Uri $url -OutFile $zipPath

Write-Host "Распаковка..."
Expand-Archive -Path $zipPath -DestinationPath $runnerDir -Force
Remove-Item $zipPath

# 4. Настройка runner (config.cmd)
Write-Host ""
Write-Host "=== ВАЖНО ===" -ForegroundColor Yellow
Write-Host "1. Откройте https://github.com/onekarattop-design/projekt/settings/actions/runners/new"
Write-Host "2. Выберите Windows, x64"
Write-Host "3. Скопируйте команду ./config.cmd из блока Configure"
Write-Host "4. Выполните её здесь, вставив токен"
Write-Host ""
Write-Host "Пример команды (подставьте свой токен):"
Write-Host "  .\config.cmd --url https://github.com/onekarattop-design/projekt --token ВАШ_ТОКЕН"
Write-Host ""
Write-Host "Ответы на вопросы:"
Write-Host "  Runner group: Enter (default)"
Write-Host "  Name of runner: win-agent"
Write-Host "  Additional labels: gradle,java,docker"
Write-Host "  Work folder: Enter (_work)"
Write-Host ""

# 5. Команды для управления
Write-Host "После настройки:"
Write-Host "  Запуск интерактивный: .\run.cmd"
Write-Host "  Режим 'один раз': .\run.cmd --once"
Write-Host ""
Write-Host "Установка как службы (рекомендуется):"
Write-Host "  .\svc.cmd install"
Write-Host "  .\svc.cmd start"
Write-Host "  .\svc.cmd status"
Write-Host ""
Write-Host "Удаление:"
Write-Host "  .\svc.cmd stop"
Write-Host "  .\svc.cmd uninstall"
Write-Host "  .\config.cmd remove --token ТОКЕН_УДАЛЕНИЯ"