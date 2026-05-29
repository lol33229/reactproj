$ErrorActionPreference = "Stop"
$backend = Resolve-Path (Join-Path (Join-Path $PSScriptRoot "..") "backend")

Push-Location $backend

if (-not (Test-Path ".env")) {
    Copy-Item ".env.example" ".env"
    Write-Host "Created backend/.env"
}

if (-not (Test-Path "vendor")) {
    composer install
}

$envContent = Get-Content ".env" -Raw -ErrorAction SilentlyContinue
if ($null -eq $envContent -or $envContent -notmatch "APP_KEY=base64:") {
    php artisan key:generate
}

$sqlite = Join-Path "database" "database.sqlite"
if (-not (Test-Path $sqlite)) {
    New-Item -ItemType File -Path $sqlite -Force | Out-Null
    Write-Host "Created database/database.sqlite"
}

php artisan migrate --force --seed
php artisan storage:link 2>$null

Write-Host ""
Write-Host "Backend ready. Run: .\scripts\start-backend.ps1" -ForegroundColor Green

Pop-Location
