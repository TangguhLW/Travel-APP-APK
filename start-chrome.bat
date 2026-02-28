@echo off
echo ========================================
echo   Banten Travel - Run in Chrome
echo ========================================
echo.

cd frontend

echo [1/4] Checking Flutter...
flutter --version
if errorlevel 1 (
    echo ERROR: Flutter not found! Please install Flutter SDK first.
    pause
    exit /b 1
)

echo.
echo [2/4] Enabling Flutter Web...
call flutter config --enable-web

echo.
echo [3/4] Getting dependencies...
call flutter pub get

echo.
echo [4/4] Running in Chrome...
echo.
echo Application will open in Chrome browser
echo Press 'r' to hot reload, 'R' to hot restart
echo Press 'q' to quit
echo.
call flutter run -d chrome

pause
