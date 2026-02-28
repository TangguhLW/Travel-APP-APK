@echo off
echo ========================================
echo   AUTO INSTALL JAVA 11 DAN BUILD APK
echo ========================================
echo.

echo [1/4] Downloading Java 11 JDK...
powershell -Command "& {Invoke-WebRequest -Uri 'https://github.com/adoptium/temurin11-binaries/releases/download/jdk-11.0.21%%2B9/OpenJDK11U-jdk_x64_windows_hotspot_11.0.21_9.msi' -OutFile '%TEMP%\jdk11.msi'}"

if not exist "%TEMP%\jdk11.msi" (
    echo ERROR: Download gagal!
    pause
    exit /b 1
)

echo.
echo [2/4] Installing Java 11...
echo Tunggu hingga installer selesai...
msiexec /i "%TEMP%\jdk11.msi" /qn ADDLOCAL=FeatureMain,FeatureEnvironment,FeatureJarFileRunWith,FeatureJavaHome INSTALLDIR="C:\Program Files\Java\jdk-11"

echo.
echo [3/4] Setting JAVA_HOME...
setx JAVA_HOME "C:\Program Files\Java\jdk-11" /M
setx PATH "%PATH%;C:\Program Files\Java\jdk-11\bin" /M

echo.
echo Refreshing environment...
set "JAVA_HOME=C:\Program Files\Java\jdk-11"
set "PATH=%PATH%;C:\Program Files\Java\jdk-11\bin"

echo.
echo [4/4] Building APK...
cd /d "%~dp0frontend"
call flutter clean
call flutter pub get
call flutter build apk --release

echo.
echo ========================================
echo   SELESAI!
echo ========================================
echo.
echo APK tersedia di:
echo %~dp0frontend\build\app\outputs\flutter-apk\app-release.apk
echo.
pause
