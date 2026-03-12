@echo off
title BillTrace Ledger - Starting...
echo ============================================
echo   BillTrace Ledger - Currency Authentication
echo ============================================
echo.

:: Check if Python is available
python --version >nul 2>&1
if %errorlevel% == 0 (
    set PYCMD=python
    goto :found
)

py --version >nul 2>&1
if %errorlevel% == 0 (
    set PYCMD=py
    goto :found
)

python3 --version >nul 2>&1
if %errorlevel% == 0 (
    set PYCMD=python3
    goto :found
)

echo [ERROR] Python is not installed or not in PATH.
echo Download it from: https://www.python.org/downloads/
echo Make sure to check "Add Python to PATH" during installation.
pause
exit /b 1

:found
echo [OK] Found Python: %PYCMD%

:: Install Flask if not already installed
echo [*] Checking dependencies...
%PYCMD% -c "import flask" >nul 2>&1
if %errorlevel% neq 0 (
    echo [*] Installing Flask...
    %PYCMD% -m pip install flask --quiet
    if %errorlevel% neq 0 (
        echo [ERROR] Failed to install Flask. Try running: %PYCMD% -m pip install flask
        pause
        exit /b 1
    )
    echo [OK] Flask installed.
) else (
    echo [OK] Flask already installed.
)

echo.
echo ============================================
echo   Starting server at http://127.0.0.1:5000
echo   Press Ctrl+C to stop the server.
echo ============================================
echo.

:: Open browser after a short delay
start "" /b cmd /c "timeout /t 2 /nobreak >nul & start http://127.0.0.1:5000"

:: Run the app
%PYCMD% app.py
pause
