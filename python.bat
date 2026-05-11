@echo off
setlocal enabledelayedexpansion

:: Упрощенная версия скрипта для запуска Python скрипта (Windows)

set SCRIPT_DIR=%~dp0
cd /d "%SCRIPT_DIR%"

set PYTHON_SCRIPT=bot.py

:: Проверка наличия скрипта
if not exist "%PYTHON_SCRIPT%" (
    echo Ошибка: %PYTHON_SCRIPT% не найден
    exit /b 1
)

:: Проверка наличия Python
where python >nul 2>&1
if errorlevel 1 (
    echo Ошибка: Python не найден
    exit /b 1
)

:: Создание виртуального окружения если не существует
if not exist "venv\" (
    echo Создание venv...
    python -m venv venv
)

:: Активация виртуального окружения
call venv\Scripts\activate.bat

:: Установка зависимостей если есть requirements.txt
if exist "requirements.txt" (
    echo Установка зависимостей из requirements.txt...
    pip install -r requirements.txt
)

:: Запуск скрипта
python "%PYTHON_SCRIPT%"
set EXIT_CODE=%errorlevel%

:: Деактивация виртуального окружения
call deactivate

exit /b %EXIT_CODE%
