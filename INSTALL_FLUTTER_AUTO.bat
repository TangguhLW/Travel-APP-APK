@echo off
echo ========================================
echo   Flutter SDK Auto Installer
echo ========================================
echo.

echo This script will automatically install Flutter SDK.
echo.
echo Requirements:
echo - Internet connection
echo - Administrator privileges (recommended)
echo - About 2GB free disk space
echo.
echo Installation will take 15-30 minutes depending on internet speed.
echo.
pause

echo.
echo Starting PowerShell installer...
echo.

PowerShell -NoProfile -ExecutionPolicy Bypass -File "%~dp0auto-install-flutter.ps1"

if errorlevel 1 (
    echo.
    echo Installation failed!
    echo Please check the error messages above.
    echo.
    pause
    exit /b 1
)

echo.
echo ========================================
echo   Installation Complete!
echo ========================================
echo.
echo Please open a NEW Command Prompt and run:
echo   flutter doctor
echo.
pause
