@echo off
echo ========================================
echo   BUILD APK BANTEN TRAVEL
echo ========================================
echo.

cd frontend

echo [1/4] Membersihkan build sebelumnya...
call flutter clean
echo.

echo [2/4] Mengambil dependencies...
call flutter pub get
echo.

echo [3/4] Building APK Release...
echo Ini akan memakan waktu beberapa menit...
call flutter build apk --release --split-per-abi
echo.

echo [4/4] Selesai!
echo.
echo ========================================
echo   APK BERHASIL DIBUAT!
echo ========================================
echo.
echo Lokasi APK:
echo - ARM64: build\app\outputs\flutter-apk\app-arm64-v8a-release.apk
echo - ARMv7: build\app\outputs\flutter-apk\app-armeabi-v7a-release.apk
echo - x86_64: build\app\outputs\flutter-apk\app-x86_64-release.apk
echo.
echo Untuk kebanyakan HP Android modern, gunakan: app-arm64-v8a-release.apk
echo.
echo Transfer APK ke HP Android Anda dan install!
echo.
pause
