@echo off
echo ========================================
echo   Banten Travel - Build APK
echo ========================================
echo.

cd frontend

echo [1/2] Checking Flutter...
flutter --version
if errorlevel 1 (
    echo ERROR: Flutter not found! Please install Flutter SDK first.
    pause
    exit /b 1
)

echo.
echo [2/2] Building APK (Release)...
echo This may take several minutes...
echo.
call flutter build apk --release

echo.
echo ========================================
echo   Build Complete!
echo ========================================
echo.
echo APK Location:
echo %cd%\build\app\outputs\flutter-apk\app-release.apk
echo.
echo You can now transfer this APK to your Android device and install it.
echo.

pause
