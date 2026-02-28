@echo off
echo ========================================
echo   Banten Travel - Starting Frontend
echo ========================================
echo.

cd frontend

echo [1/3] Checking Flutter...
flutter --version
if errorlevel 1 (
    echo ERROR: Flutter not found! Please install Flutter SDK first.
    pause
    exit /b 1
)

echo.
echo [2/3] Getting dependencies...
call flutter pub get

echo.
echo [3/3] Running app...
echo.
echo Select your device when prompted
echo Press 'r' to hot reload, 'R' to hot restart
echo Press 'q' to quit
echo.
call flutter run

pause
