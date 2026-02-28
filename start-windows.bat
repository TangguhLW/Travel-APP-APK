@echo off
echo ========================================
echo   Banten Travel - Run on Windows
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
echo [2/4] Enabling Flutter Windows Desktop...
call flutter config --enable-windows-desktop

echo.
echo [3/4] Getting dependencies...
call flutter pub get

echo.
echo [4/4] Running on Windows...
echo.
echo Application will open as Windows desktop app
echo Press 'r' to hot reload, 'R' to hot restart
echo Press 'q' to quit
echo.
call flutter run -d windows

pause
