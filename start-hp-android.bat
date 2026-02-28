@echo off
echo ========================================
echo   Banten Travel - Run on Android Phone
echo ========================================
echo.

echo PREREQUISITES:
echo 1. Enable Developer Mode on your phone (tap Build Number 7x)
echo 2. Enable USB Debugging in Developer Options
echo 3. Connect phone with USB cable
echo 4. Update API URL in api_constants.dart with your computer IP
echo.
pause

cd frontend

echo [1/4] Checking Flutter...
flutter --version
if errorlevel 1 (
    echo ERROR: Flutter not found! Please install Flutter SDK first.
    pause
    exit /b 1
)

echo.
echo [2/4] Checking connected devices...
call flutter devices

echo.
echo [3/4] Getting dependencies...
call flutter pub get

echo.
echo [4/4] Running on Android phone...
echo.
echo Select your phone when prompted
echo Press 'r' to hot reload, 'R' to hot restart
echo Press 'q' to quit
echo.
call flutter run

pause
