@echo off
echo ==========================================
echo   DeepShield - DeepFake Detection System
echo ==========================================

cd /d "%~dp0"

echo [1/3] Checking Python...
python --version 2>nul || (echo ERROR: Python not found. Install from python.org & pause & exit)

echo [2/3] Installing dependencies...
pip install -r requirements.txt --quiet

echo [3/3] Starting server...
echo.
echo  Open browser at: http://localhost:5000
echo  Press Ctrl+C to stop the server
echo.
cd backend
python app.py
pause
