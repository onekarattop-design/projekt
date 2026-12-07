#!/bin/bash
# Лабораторная 4.0: Настройка self-hosted runner (GitHub Actions)
# Аналог Azure Pipelines Agent (config.cmd / run.cmd)
# Для macOS (ARM64 / Intel)

set -e

echo "=== Лаба 4.0: Self-hosted Runner ==="
echo "Платформа: $(uname -s) $(uname -m)"

# 1. Проверка окружения
echo "Проверка окружения..."
uname -a
sw_vers

# 2. Создание папки для runner (путь без пробелов)
RUNNER_DIR="$HOME/actions-runner"
echo "Создание папки: $RUNNER_DIR"
mkdir -p "$RUNNER_DIR"
cd "$RUNNER_DIR"

# 3. Скачивание runner (версия берется с GitHub)
# Замените URL и хеш на актуальные с https://github.com/onekarattop-design/projekt/settings/actions/runners/new
RUNNER_VERSION="2.338.2"
ARCH="arm64"  # для Apple Silicon (M1/M2/M3), для Intel используйте x64

echo "Скачивание runner v$RUNNER_VERSION для $ARCH..."
curl -o actions-runner-osx-${ARCH}-${RUNNER_VERSION}.tar.gz -L \
  "https://github.com/actions/runner/releases/download/v${RUNNER_VERSION}/actions-runner-osx-${ARCH}-${RUNNER_VERSION}.tar.gz"

# Проверка хеша (опционально)
# echo "<хеш>  actions-runner-osx-${ARCH}-${RUNNER_VERSION}.tar.gz" | shasum -a 256 -c

echo "Распаковка..."
tar xzf ./actions-runner-osx-${ARCH}-${RUNNER_VERSION}.tar.gz

# 4. Настройка runner (config.sh)
# Токен берется со страницы: https://github.com/onekarattop-design/projekt/settings/actions/runners/new
# Запустите команду ниже ПОСЛЕ получения токена на странице GitHub
echo ""
echo "=== ВАЖНО ==="
echo "1. Откройте https://github.com/onekarattop-design/projekt/settings/actions/runners/new"
echo "2. Выберите macOS, ARM64 (или x64 для Intel)"
echo "3. Скопируйте команду ./config.sh из блока Configure"
echo "4. Выполните её здесь, вставив токен"
echo ""
echo "Пример команды (подставьте свой токен):"
echo "./config.sh --url https://github.com/onekarattop-design/projekt --token ВАШ_ТОКЕН"
echo ""
echo "Ответы на вопросы:"
echo "  Runner group: Enter (default)"
echo "  Name of runner: mac-agent"
echo "  Additional labels: gradle,java"
echo "  Work folder: Enter (_work)"
echo ""

# 5. Запуск runner
echo "После настройки запустите:"
echo "  ./run.sh"
echo ""
echo "Для режима 'один раз' (--once):"
echo "  ./run.sh --once"
echo ""
echo "Для установки как службы:"
echo "  ./svc.sh install"
echo "  ./svc.sh start"
echo "  ./svc.sh status"
echo ""
echo "Для удаления:"
echo "  ./svc.sh stop"
echo "  ./svc.sh uninstall"
echo "  ./config.sh remove --token ТОКЕН_УДАЛЕНИЯ"