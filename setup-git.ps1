# Скрипт для настройки Git репозитория
$ErrorActionPreference = "Stop"

# Получаем путь к текущей директории скрипта
$scriptPath = Split-Path -Parent $MyInvocation.MyCommand.Path
Set-Location $scriptPath

Write-Host "Текущая директория: $scriptPath" -ForegroundColor Green

# Удаляем репозиторий из домашней директории, если он там есть
$homeGit = Join-Path $env:USERPROFILE ".git"
if (Test-Path $homeGit) {
    Write-Host "Удаление репозитория из домашней директории..." -ForegroundColor Yellow
    Remove-Item -Path $homeGit -Recurse -Force -ErrorAction SilentlyContinue
}

# Инициализируем репозиторий в текущей директории
Write-Host "Инициализация Git репозитория..." -ForegroundColor Green
git init

# Проверяем результат
if (Test-Path ".git") {
    Write-Host "✓ Git репозиторий успешно создан!" -ForegroundColor Green
    
    # Добавляем все файлы
    Write-Host "Добавление файлов в репозиторий..." -ForegroundColor Green
    git add .
    
    # Делаем первый коммит
    Write-Host "Создание первого коммита..." -ForegroundColor Green
    git commit -m "Initial commit: МГЕР Игра проект"
    
    Write-Host "✓ Репозиторий настроен успешно!" -ForegroundColor Green
    Write-Host ""
    Write-Host "Полезные команды Git:" -ForegroundColor Cyan
    Write-Host "  git status          - проверить статус изменений"
    Write-Host "  git add .           - добавить все изменения"
    Write-Host "  git commit -m '...' - сохранить изменения с комментарием"
    Write-Host "  git log             - посмотреть историю коммитов"
} else {
    Write-Host "✗ Ошибка: репозиторий не создан" -ForegroundColor Red
}

