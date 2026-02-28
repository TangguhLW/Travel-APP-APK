@echo off
echo ========================================
echo   Banten Travel - Starting Backend
echo ========================================
echo.

cd backend

echo [1/3] Checking Node.js...
node --version
if errorlevel 1 (
    echo ERROR: Node.js not found! Please install Node.js first.
    pause
    exit /b 1
)

echo.
echo [2/3] Installing dependencies...
call npm install

echo.
echo [3/3] Starting server...
echo.
echo Backend will run on http://localhost:3000
echo Press Ctrl+C to stop the server
echo.
call npm start

pause
