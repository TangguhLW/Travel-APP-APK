# Auto Install Java 11 dan Build APK
Write-Host "========================================" -ForegroundColor Cyan
Write-Host "  AUTO INSTALL JAVA 11 DAN BUILD APK" -ForegroundColor Cyan
Write-Host "========================================" -ForegroundColor Cyan
Write-Host ""

# Check if running as Administrator
$isAdmin = ([Security.Principal.WindowsPrincipal] [Security.Principal.WindowsIdentity]::GetCurrent()).IsInRole([Security.Principal.WindowsBuiltInRole]::Administrator)

if (-not $isAdmin) {
    Write-Host "ERROR: Script harus dijalankan sebagai Administrator!" -ForegroundColor Red
    Write-Host "Klik kanan file ini dan pilih 'Run as Administrator'" -ForegroundColor Yellow
    pause
    exit 1
}

Write-Host "[1/5] Downloading Java 11 JDK..." -ForegroundColor Green
$jdkUrl = "https://github.com/adoptium/temurin11-binaries/releases/download/jdk-11.0.21%2B9/OpenJDK11U-jdk_x64_windows_hotspot_11.0.21_9.msi"
$jdkPath = "$env:TEMP\jdk11.msi"

try {
    Invoke-WebRequest -Uri $jdkUrl -OutFile $jdkPath -UseBasicParsing
    Write-Host "Download selesai!" -ForegroundColor Green
} catch {
    Write-Host "ERROR: Download gagal!" -ForegroundColor Red
    Write-Host $_.Exception.Message -ForegroundColor Red
    pause
    exit 1
}

Write-Host ""
Write-Host "[2/5] Installing Java 11..." -ForegroundColor Green
Write-Host "Tunggu hingga installer selesai (2-3 menit)..." -ForegroundColor Yellow

$installPath = "C:\Program Files\Java\jdk-11"
$arguments = "/i `"$jdkPath`" /qn ADDLOCAL=FeatureMain,FeatureEnvironment,FeatureJarFileRunWith,FeatureJavaHome INSTALLDIR=`"$installPath`""

Start-Process msiexec.exe -ArgumentList $arguments -Wait -NoNewWindow

Write-Host "Java 11 berhasil diinstall!" -ForegroundColor Green

Write-Host ""
Write-Host "[3/5] Setting Environment Variables..." -ForegroundColor Green

[Environment]::SetEnvironmentVariable("JAVA_HOME", $installPath, "Machine")
$currentPath = [Environment]::GetEnvironmentVariable("Path", "Machine")
if ($currentPath -notlike "*$installPath\bin*") {
    [Environment]::SetEnvironmentVariable("Path", "$currentPath;$installPath\bin", "Machine")
}

$env:JAVA_HOME = $installPath
$env:Path = "$env:Path;$installPath\bin"

Write-Host "Environment variables berhasil diset!" -ForegroundColor Green

Write-Host ""
Write-Host "[4/5] Verifying Java Installation..." -ForegroundColor Green
& "$installPath\bin\java.exe" -version

Write-Host ""
Write-Host "[5/5] Building APK..." -ForegroundColor Green
Write-Host "Ini akan memakan waktu 5-10 menit..." -ForegroundColor Yellow

$projectRoot = Split-Path -Parent $MyInvocation.MyCommand.Path
Set-Location "$projectRoot\frontend"

flutter clean
flutter pub get
flutter build apk --release

Write-Host ""
Write-Host "========================================" -ForegroundColor Cyan
Write-Host "  APK BERHASIL DIBUAT!" -ForegroundColor Green
Write-Host "========================================" -ForegroundColor Cyan
Write-Host ""
Write-Host "Lokasi APK:" -ForegroundColor Yellow
Write-Host "$projectRoot\frontend\build\app\outputs\flutter-apk\app-release.apk" -ForegroundColor White
Write-Host ""
Write-Host "Transfer APK ke HP Android dan install!" -ForegroundColor Green
Write-Host ""
pause
