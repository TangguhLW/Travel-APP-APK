@echo off
echo ========================================
echo   BANTEN TRAVEL - AUTO BUILD APK
echo ========================================
echo.
echo Script ini akan:
echo 1. Install Java 11 otomatis
echo 2. Build APK otomatis
echo 3. APK siap digunakan!
echo.
echo PENTING: Script harus dijalankan sebagai Administrator!
echo.
pause

powershell -Command "Start-Process powershell -ArgumentList '-ExecutionPolicy Bypass -File AUTO_BUILD_APK.ps1' -Verb RunAs"
