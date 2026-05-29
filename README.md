# Blum Coffee (Fluffy)

Монорепозиторий: React-клиент и Laravel API для кофейни.

## Структура

| Папка | Описание |
|-------|----------|
| `src/` | Фронтенд (React + TypeScript + Vite) |
| `backend/` | API (Laravel 12, Sanctum, SQLite по умолчанию) |
| `scripts/` | PowerShell-скрипты для бэкенда |

## Запуск для разработки

### 1. Бэкенд

```powershell
.\scripts\setup-backend.ps1   # один раз
.\scripts\start-backend.ps1     # API на http://127.0.0.1:8000
```

Подробности: [backend/README.md](backend/README.md).

### 2. Фронтенд

```powershell
copy .env.example .env
npm install
npm run dev
```

Откройте `http://localhost:5173`. Запросы к `/api/v1` проксируются на Laravel (см. `vite.config.ts`).

Проверка API в браузере (бэкенд должен быть запущен):

- `http://127.0.0.1:8000/up` — health-check Laravel
- `http://127.0.0.1:8000/api/v1` — информация об API (JSON)
- `http://127.0.0.1:8000/api/v1/category` — список категорий

Корень `http://127.0.0.1:8000/` перенаправляет на `/api/v1`. Адрес `/api` без `/v1` не используется — будет 404.

### Вход

- **Покупатель:** телефон → код из ответа `send-code` (при `SMS_DRIVER=fake` код в JSON).
- **Сотрудник:** логин `admin`, пароль `admin` (после `migrate --seed`).

## Docker

```powershell
docker compose up --build
```

API: порт `8000`. Фронт по-прежнему запускается через `npm run dev` на хосте.

## Переменные окружения

- Корень: `.env` — `VITE_API_BASE_URL` (см. `.env.example`).
- `backend/.env` — БД, SMS, CORS (см. `backend/.env.example`).
