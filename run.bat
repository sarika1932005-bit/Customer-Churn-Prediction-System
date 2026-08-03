@echo off
REM Reliable startup script for Customer Churn Prediction System
echo ========================================
echo Customer Churn Prediction - Quick Start
echo ========================================
echo.

REM Kill any existing processes on ports 8000 and 5173
echo Cleaning up existing processes...
for /f "tokens=5" %%a in ('netstat -aon ^| find ":8000" ^| find "LISTENING"') do taskkill /F /PID %%a 2>nul
for /f "tokens=5" %%a in ('netstat -aon ^| find ":5173" ^| find "LISTENING"') do taskkill /F /PID %%a 2>nul
timeout /t 2 >nul

echo.
echo [1/2] Starting Backend Server...
start "Churn Backend" cmd /k "cd /d "%~dp0backend" && python -m uvicorn app.main:app --reload --host 0.0.0.0 --port 8000"
echo Waiting for backend to start...
timeout /t 8 >nul

echo.
echo [2/2] Starting Frontend Server...
start "Churn Frontend" cmd /k "cd /d "%~dp0frontend" && npm run dev"
echo Waiting for frontend to start...
timeout /t 5 >nul

echo.
echo ========================================
echo System Started Successfully!
echo ========================================
echo.
echo Backend:  http://localhost:8000
echo API Docs: http://localhost:8000/docs
echo Frontend: http://localhost:5173
echo.
echo Both servers are running in separate windows.
echo Close those windows to stop the servers.
echo.
pause
