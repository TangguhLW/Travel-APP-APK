@echo off
echo ========================================
echo   BUILD APK UNIVERSAL BANTEN TRAVEL
echo ========================================
echo.
echo APK Universal bisa diinstall di semua HP Android
echo tapi ukuran file lebih besar.
echo.

cd frontend

echo [1/4] Membersihkan build sebelumnya...
call flutter clean
echo.

echo [2/4] Mengambil dependencies...
call flutter pub get
echo.

echo [3/4] Building APK Universal...
echo Ini akan memakan waktu beberapa menit...
call flutter build apk --release
echo.

echo [4/4] Selesai!
echo.
echo ========================================
echo   APK BERHASIL DIBUAT!
echo ========================================
echo.
echo Lokasi APK:
echo build\app\outputs\flutter-apk\app-release.apk
echo.
echo Transfer APK ke HP Android Anda dan install!
echo.
pause
