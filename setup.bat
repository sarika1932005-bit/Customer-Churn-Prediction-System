@echo off
REM Customer Churn Prediction - Complete Setup Script for Windows
REM This script will set up the entire system step by step

echo ========================================
echo Customer Churn Prediction - Setup
echo ========================================
echo.

REM Check if Python is installed
echo [1/6] Checking Python installation...
python --version >nul 2>&1
if %errorlevel% neq 0 (
    echo ERROR: Python is not installed or not in PATH
    echo Please install Python 3.10+ from https://www.python.org/
    pause
    exit /b 1
)
echo Python found!
echo.

REM Check if Node.js is installed
echo [2/6] Checking Node.js installation...
node --version >nul 2>&1
if %errorlevel% neq 0 (
    echo ERROR: Node.js is not installed or not in PATH
    echo Please install Node.js 18+ from https://nodejs.org/
    pause
    exit /b 1
)
echo Node.js found!
echo.

REM Check if MongoDB is installed
echo [3/6] Checking MongoDB installation...
mongod --version >nul 2>&1
if %errorlevel% neq 0 (
    echo WARNING: MongoDB is not installed or not in PATH
    echo You can either:
    echo   1. Install MongoDB Community Edition
    echo   2. Use MongoDB Atlas (cloud)
    echo   3. Skip database for now (predictions won't be saved)
    echo.
)

REM Train ML Model
echo [4/6] Training ML Model...
echo This will take a few minutes...
cd ml
echo Installing ML dependencies...
pip install -r requirements.txt
if %errorlevel% neq 0 (
    echo ERROR: Failed to install ML dependencies
    pause
    exit /b 1
)

echo Training the model...
python train.py
if %errorlevel% neq 0 (
    echo ERROR: Model training failed
    pause
    exit /b 1
)

REM Copy model artifacts to backend
echo Copying model artifacts to backend...
if not exist "..\backend\app\models" mkdir "..\backend\app\models"
xcopy /E /I /Y saved_model "..\backend\app\models\saved_model"
copy /Y preprocessor.joblib "..\backend\app\models\preprocessor.joblib"
copy /Y metrics.json "..\backend\app\models\metrics.json"
cd ..
echo.

REM Install Backend Dependencies
echo [5/6] Setting up Backend...
cd backend
echo Installing backend dependencies...
pip install -r requirements.txt
if %errorlevel% neq 0 (
    echo ERROR: Failed to install backend dependencies
    pause
    exit /b 1
)

REM Create .env file
if not exist ".env" (
    echo Creating .env file...
    copy ..\.env.example .env
)
cd ..
echo.

REM Install Frontend Dependencies
echo [6/6] Setting up Frontend...
cd frontend
echo Installing frontend dependencies (this may take a few minutes)...
call npm install
if %errorlevel% neq 0 (
    echo ERROR: Failed to install frontend dependencies
    pause
    exit /b 1
)

REM Create frontend .env file
if not exist ".env" (
    echo VITE_API_URL=http://localhost:8000 > .env
)
cd ..
echo.

echo ========================================
echo Setup Complete!
echo ========================================
echo.
echo Next steps:
echo 1. Start MongoDB (if using local MongoDB):
echo    mongod --dbpath C:\data\db
echo.
echo 2. Start the Backend (in a new terminal):
echo    cd backend
echo    uvicorn app.main:app --reload
echo.
echo 3. Start the Frontend (in another new terminal):
echo    cd frontend
echo    npm run dev
echo.
echo 4. Open your browser to:
echo    http://localhost:5173
echo.
echo Press any key to exit...
pause >nul
