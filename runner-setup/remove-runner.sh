#!/bin/bash
# Лабораторная 4.0: Удаление self-hosted runner

set -e

RUNNER_DIR="$HOME/actions-runner"

echo "=== Удаление self-hosted runner ==="

cd "$RUNNER_DIR"

# 1. Остановка и удаление службы (если установлена)
if [ -f "./svc.sh" ]; then
    echo "Остановка службы..."
    ./svc.sh stop 2>/dev/null || true
    echo "Удаление службы..."
    ./svc.sh uninstall 2>/dev/null || true
fi

# 2. Получение токена удаления
echo ""
echo "=== ВАЖНО ==="
echo "1. Откройте https://github.com/onekarattop-design/projekt/settings/actions/runners"
echo "2. Нажмите ⋯ напротив вашего runner -> Remove runner"
echo "3. Скопируйте команду ./config.sh remove --token ..."
echo "4. Вставьте её ниже"
echo ""

read -p "Вставьте команду удаления (начиная с ./config.sh remove): " REMOVE_CMD

if [[ -n "$REMOVE_CMD" ]]; then
    echo "Выполнение удаления..."
    eval "$REMOVE_CMD"
    echo "Runner удален."
else
    echo "Команда не введена, удаление пропущено."
fi

# 3. Очистка папки (опционально)
read -p "Удалить папку $RUNNER_DIR? (y/N): " -n 1 -r
echo
if [[ $REPLY =~ ^[Yy]$ ]]; then
    cd "$HOME"
    rm -rf "$RUNNER_DIR"
    echo "Папка удалена."
fi

echo "=== Удаление завершено ==="