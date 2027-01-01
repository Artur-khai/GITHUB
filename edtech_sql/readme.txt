# EdTech SQL Practice (PostgreSQL)

## Данные
- `data/edtech_train.sql` — полный дамп базы (схема + данные)
- `data/students.csv`, `lessons.csv`, `subscriptions.csv`, `progress.csv`, `events.csv` — таблицы в CSV

Параметры подключения (локально): база `edtech_train`, пользователь `postgres`, пароль `postgres`, порт `5432`.

## Как открыть базу
1. Создайте пустую базу `edtech_train` в PostgreSQL.
2. Выполните в ней скрипт `data/edtech_train.sql` (через pgAdmin Query Tool или `psql -U postgres -d edtech_train -f edtech_train.sql`).
3. После этого в базе появятся 5 таблиц: `students`, `lessons`, `subscriptions`, `progress`, `events` с данными.

## Запросы
- `queries/day1_select.sql` — базовые SELECT, фильтрация, NULL, сортировка
- `queries/day2_aggregates.sql` — агрегаты, GROUP BY, HAVING, FILTER, CASE WHEN