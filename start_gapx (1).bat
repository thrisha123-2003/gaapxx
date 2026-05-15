@echo off
title gapx Launcher
cd /d "%~dp0"

echo.
echo  Starting gapx...
echo.

:: Kill anything already on port 5000
for /f "tokens=5" %%a in ('netstat -ano 2^>nul ^| findstr :5000') do (
    taskkill /PID %%a /F >nul 2>&1
)

:: Try pythonw first (runs silently), fallback to minimized python
where pythonw >nul 2>&1
if %errorlevel% == 0 (
    start "" /B pythonw app.py
) else (
    start "" /MIN python app.py
)

:: Wait for Flask to boot
echo  Waiting for server...
timeout /t 3 /nobreak >nul

:: Extra wait if Flask not ready yet
curl -s http://127.0.0.1:5000/test >nul 2>&1
if %errorlevel% neq 0 (
    timeout /t 3 /nobreak >nul
)

:: Open browser
echo  Opening browser...
start "" "http://127.0.0.1:5000"

timeout /t 2 /nobreak >nul
exit
