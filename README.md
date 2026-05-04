# RetentionPilot

Автоматизированная система удержания клиентов с использованием ML-скоринга, n8n оркестрации и Metabase-аналитики.

## Быстрый старт

### 1. Запуск Metabase (опционально)
```bash
cd metabase
docker-compose up -d
```
Откройте http://localhost:3000, подключите базу данных (`postgres-retention`) и создайте дашборды по SQL-запросам из папки `sql/`.

### 2. Настройка n8n-воркфлоу
Импортируйте воркфлоу из папки `n8n-workflows/` (экспортируйте из своего инстанса n8n). Основные триггеры:
- **Main Scoring**: Cron `0 2 * * *` (ежедневно в 2:00).
- **Agent Pipeline**: вызывается из Main Scoring.
- **Daily Digest**: Cron `0 9 * * 1-5` (будни в 9:00).

### 3. Переменные окружения
Создайте `.env` файл со следующими переменными (не добавляйте в git!):
```
OPENROUTER_API_KEY=ваш_ключ
TELEGRAM_BOT_TOKEN=ваш_токен
TELEGRAM_CHAT_ID=ваш_chat_id
```

## Аналитика с Metabase
Примеры запросов в `sql/queries.sql`:
1. Распределение по зонам риска.
2. Динамика среднего score.
3. Частота интервенций.
4. Причины оттока (топ-5).

## Возможные проблемы
- **there is no parameter $2 в PostgreSQL**: Используйте Query Parameters с массивом.
- **JSON parsing failed**: В Raw Body ставьте `={{ $json.requestBodyString }}` (один знак `=`).
- **ECONNREFUSED для SMTP**: Настройте пароль приложения для Gmail или используйте Telegram.
- **LLM возвращает reasoning**: Смените модель (например, `meta-llama/llama-3.1-8b-instruct:free`).

## Лицензия
MIT

Разработано с ❤️ для автоматизации удержания клиентов.
