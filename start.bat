@echo off
REM Quick Start Script - Runs all services
echo ========================================
echo Starting Customer Churn Prediction System
echo ========================================
echo.

REM Check if setup has been run
if not exist "backend\app\models\saved_model" (
    echo ERROR: Setup not complete!
    echo Please run setup.bat first
    pause
    exit /b 1
)

echo Starting services...
echo.
echo [1] Starting Backend Server...
start "Backend Server" cmd /k "cd backend && uvicorn app.main:app --reload"
timeout /t 3 >nul

echo [2] Starting Frontend Server...
start "Frontend Server" cmd /k "cd frontend && npm run dev"
timeout /t 3 >nul

echo.
echo ========================================
echo All services started!
echo ========================================
echo.
echo Backend API: http://localhost:8000
echo API Docs: http://localhost:8000/docs
echo Frontend UI: http://localhost:5173
echo.
echo Press any key to stop all services...
pause >nul

echo Stopping services...
taskkill /FI "WindowTitle eq Backend Server*" /T /F >nul 2>&1
taskkill /FI "WindowTitle eq Frontend Server*" /T /F >nul 2>&1
echo Services stopped.
