# Запускайте от имени администратора:
#   PowerShell -> ПКМ -> "Запуск от имени администратора"
#   cd D:\blum_coffee-main
#   .\scripts\enable-php-extensions.ps1

$phpIni = "C:\Program Files\php\current\php.ini"

if (-not (Test-Path $phpIni)) {
    Write-Error "Не найден: $phpIni"
}

$extensions = @(
    "curl",
    "mbstring",
    "openssl",
    "fileinfo",
    "pdo_sqlite",
    "zip"
)

$content = Get-Content $phpIni -Raw -Encoding UTF8

foreach ($ext in $extensions) {
    $content = $content -replace ";extension=$ext", "extension=$ext"
}

Set-Content -Path $phpIni -Value $content -Encoding UTF8 -NoNewline

Write-Host "Включены расширения: $($extensions -join ', ')" -ForegroundColor Green
Write-Host ""
Write-Host "Проверка (закройте и откройте терминал заново):" -ForegroundColor Yellow
Write-Host "  php -m | findstr /i `"curl mbstring openssl fileinfo pdo_sqlite zip`""
