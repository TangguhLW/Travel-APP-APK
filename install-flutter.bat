@echo off
echo ========================================
echo   Flutter SDK Installation Guide
echo ========================================
echo.

echo This script will guide you to install Flutter SDK on Windows.
echo.
echo OPTION 1: Install via Chocolatey (RECOMMENDED - Automatic)
echo OPTION 2: Manual Download and Install
echo.
echo ========================================
echo   OPTION 1: Chocolatey (Automatic)
echo ========================================
echo.
echo Step 1: Check if Chocolatey is installed
echo.

choco --version >nul 2>&1
if errorlevel 1 (
    echo Chocolatey is NOT installed.
    echo.
    echo To install Chocolatey:
    echo 1. Open PowerShell as Administrator
    echo 2. Run this command:
    echo    Set-ExecutionPolicy Bypass -Scope Process -Force; [System.Net.ServicePointManager]::SecurityProtocol = [System.Net.ServicePointManager]::SecurityProtocol -bor 3072; iex ((New-Object System.Net.WebClient).DownloadString('https://community.chocolatey.org/install.ps1'))
    echo.
    echo After installing Chocolatey, run this script again.
    echo.
    pause
    exit /b 1
) else (
    echo Chocolatey is installed!
    echo.
    echo Installing Flutter SDK...
    echo This may take 5-10 minutes...
    echo.
    choco install flutter -y
    
    if errorlevel 1 (
        echo.
        echo ERROR: Failed to install Flutter via Chocolatey.
        echo Please try OPTION 2 (Manual Installation).
        echo.
        pause
        exit /b 1
    )
    
    echo.
    echo ========================================
    echo   Flutter SDK Installed Successfully!
    echo ========================================
    echo.
    echo Please close this window and open a NEW Command Prompt.
    echo Then run: flutter doctor
    echo.
    pause
    exit /b 0
)

pause
