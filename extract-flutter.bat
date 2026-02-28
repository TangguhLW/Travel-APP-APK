@echo off
echo ========================================
echo   Flutter SDK Extractor
echo ========================================
echo.

echo This script will extract Flutter SDK from flutter_sdk.zip
echo.

set "zipFile=flutter_sdk.zip"
set "extractPath=C:\"

if not exist "%zipFile%" (
    echo ERROR: flutter_sdk.zip not found!
    echo.
    echo Please:
    echo 1. Download Flutter SDK from: https://docs.flutter.dev/get-started/install/windows
    echo 2. Rename the downloaded file to: flutter_sdk.zip
    echo 3. Place it in this folder: %cd%
    echo 4. Run this script again
    echo.
    pause
    exit /b 1
)

echo Found: %zipFile%
echo.
echo Extracting to: %extractPath%
echo This may take 5-10 minutes...
echo.

PowerShell -NoProfile -ExecutionPolicy Bypass -Command "& { Add-Type -AssemblyName System.IO.Compression.FileSystem; [System.IO.Compression.ZipFile]::ExtractToDirectory('%zipFile%', '%extractPath%'); }"

if errorlevel 1 (
    echo.
    echo ERROR: Extraction failed!
    echo.
    echo Please extract manually:
    echo 1. Right-click flutter_sdk.zip
    echo 2. Select "Extract All..."
    echo 3. Extract to: C:\
    echo.
    pause
    exit /b 1
)

echo.
echo Extraction complete!
echo.

echo Adding Flutter to PATH...
PowerShell -NoProfile -ExecutionPolicy Bypass -Command "& { $flutterBin = 'C:\flutter\bin'; $currentPath = [Environment]::GetEnvironmentVariable('Path', 'User'); if ($currentPath -notlike '*' + $flutterBin + '*') { $newPath = $currentPath + ';' + $flutterBin; [Environment]::SetEnvironmentVariable('Path', $newPath, 'User'); Write-Host 'Flutter added to PATH!' } else { Write-Host 'Flutter already in PATH' } }"

echo.
echo ========================================
echo   Installation Complete!
echo ========================================
echo.
echo Flutter SDK installed at: C:\flutter
echo.
echo Next steps:
echo 1. Close this window
echo 2. Open a NEW Command Prompt
echo 3. Run: flutter doctor
echo.
pause
