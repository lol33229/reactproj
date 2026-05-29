$ErrorActionPreference = "Stop"
$backend = Resolve-Path (Join-Path (Join-Path $PSScriptRoot "..") "backend")

Push-Location $backend

if (-not (Test-Path ".env")) {
    Write-Error "Сначала выполните: .\scripts\setup-backend.ps1"
}

php artisan serve --host=127.0.0.1 --port=8000

Pop-Location
