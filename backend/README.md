# Fluffy API (Laravel)

REST API для клиента Blum Coffee. Префикс маршрутов: `/api/v1`.

## Требования

- PHP 8.4+
- [Composer](https://getcomposer.org/)
- Расширения PHP: `pdo_sqlite` (или MySQL, если переключите `DB_CONNECTION`)

## Быстрый старт (Windows)

Из корня репозитория:

```powershell
.\scripts\setup-backend.ps1
.\scripts\start-backend.ps1
```

Или вручную:

```powershell
cd backend
copy .env.example .env
composer install
php artisan key:generate
New-Item -ItemType File -Force database\database.sqlite
php artisan migrate --seed
php artisan storage:link
php artisan serve
```

API будет доступен на `http://localhost:8000/api/v1`.

Проверка в браузере:

| URL | Что ожидать |
|-----|-------------|
| `http://127.0.0.1:8000/up` | `{"status":"ok"}` или похожий ответ |
| `http://127.0.0.1:8000/api/v1` | JSON с `"status":"ok"` |
| `http://127.0.0.1:8000/api/v1/category` | JSON-массив категорий |
| `http://127.0.0.1:8000/api` | **404** — так и должно быть, нужен `/api/v1` |

### Учётные данные после seed

| Роль | Логин / телефон | Пароль / код |
|------|-----------------|--------------|
| Сотрудник (admin) | `admin` | `admin` |
| Пользователь | любой номер | код из ответа `POST /api/v1/send-code` (поле `code`, при `SMS_DRIVER=fake`) |

## Переменные окружения

См. `.env.example`. Важные:

- `SMS_DRIVER=fake` — SMS не отправляется, код приходит в JSON (удобно для разработки).
- `CORS_ALLOWED_ORIGINS` — адреса Vite (`http://localhost:5173`).

## Docker (опционально)

```powershell
docker compose up --build
```

Сервис `api` слушает порт **8000**.

## Структура

- `routes/api.php` — маршруты v1
- `database/migrations` — схема БД
- `database/seeders` — роли, admin, статусы заказов
