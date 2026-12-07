# Параметры проекта

## Настройки (аналог Azure DevOps Project Settings)

| Параметр | Значение |
|----------|----------|
| Название проекта | Parts Unlimited |
| Описание | Учебный проект по дисциплине "Программная инженерия" (РТУ МИРЭА, магистратура) |
| Система контроля версий | Git |
| Шаблон рабочего процесса | Agile |
| Видимость | Public |
| Владелец | onekarattop-design |

## Настройка профиля пользователя (аватар, часовой пояс, уведомления)

Выполняется в браузере: **Settings → Profile**
- Аватар: обязательно
- Часовой пояс: Europe/Moscow
- Формат даты/времени: DD.MM.YYYY / HH:mm
- Уведомления: Email + Web

## Аватар проекта

Добавляется через **Settings → General → Repository avatar**

## Инициализация репозитория

```bash
git init
git branch -M main
git remote add origin https://github.com/onekarattop-design/projekt.git
git add .
git commit -m "Initial commit: project structure"
git push -u origin main
```