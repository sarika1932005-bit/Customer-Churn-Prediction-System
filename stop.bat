@echo off
echo Stopping all servers...

REM Kill all node processes (frontend)
taskkill /F /IM node.exe 2>nul
if %errorlevel% equ 0 (
    echo Frontend servers stopped.
) else (
    echo No frontend servers running.
)

REM Kill processes on port 8000 (backend)
for /f "tokens=5" %%a in ('netstat -aon ^| find ":8000" ^| find "LISTENING"') do (
    taskkill /F /PID %%a 2>nul
    echo Backend server stopped.
)

REM Kill processes on port 5173
for /f "tokens=5" %%a in ('netstat -aon ^| find ":5173" ^| find "LISTENING"') do (
    taskkill /F /PID %%a 2>nul
)

echo.
echo All servers stopped!
pause
