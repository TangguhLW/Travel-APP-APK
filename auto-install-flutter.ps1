# Flutter SDK Auto Installer for Windows
# Run this script as Administrator

Write-Host "========================================" -ForegroundColor Cyan
Write-Host "  Flutter SDK Auto Installer" -ForegroundColor Cyan
Write-Host "========================================" -ForegroundColor Cyan
Write-Host ""

# Configuration
$flutterPath = "C:\flutter"
$flutterUrl = "https://storage.googleapis.com/flutter_infra_release/releases/stable/windows/flutter_windows_3.24.5-stable.zip"
$zipFile = "$env:TEMP\flutter_sdk.zip"

# Check if running as Administrator
$isAdmin = ([Security.Principal.WindowsPrincipal] [Security.Principal.WindowsIdentity]::GetCurrent()).IsInRole([Security.Principal.WindowsBuiltInRole]::Administrator)
if (-not $isAdmin) {
    Write-Host "WARNING: Not running as Administrator" -ForegroundColor Yellow
    Write-Host "Some operations may fail. Consider running as Administrator." -ForegroundColor Yellow
    Write-Host ""
}

# Step 1: Check if Flutter already exists
Write-Host "[1/5] Checking existing Flutter installation..." -ForegroundColor Green
if (Test-Path $flutterPath) {
    Write-Host "Flutter folder already exists at: $flutterPath" -ForegroundColor Yellow
    $response = Read-Host "Do you want to reinstall? (y/n)"
    if ($response -ne "y") {
        Write-Host "Installation cancelled." -ForegroundColor Red
        exit
    }
    Write-Host "Removing existing Flutter installation..." -ForegroundColor Yellow
    Remove-Item -Path $flutterPath -Recurse -Force -ErrorAction SilentlyContinue
}

# Step 2: Download Flutter SDK
Write-Host ""
Write-Host "[2/5] Downloading Flutter SDK..." -ForegroundColor Green
Write-Host "URL: $flutterUrl" -ForegroundColor Gray
Write-Host "This may take 10-20 minutes depending on your internet speed..." -ForegroundColor Yellow
Write-Host ""

try {
    # Download with progress
    $webClient = New-Object System.Net.WebClient
    $webClient.DownloadFile($flutterUrl, $zipFile)
    
    Write-Host "Download complete!" -ForegroundColor Green
    $fileSize = (Get-Item $zipFile).Length / 1MB
    Write-Host "Downloaded file size: $([math]::Round($fileSize, 2)) MB" -ForegroundColor Gray
} catch {
    Write-Host "ERROR: Failed to download Flutter SDK" -ForegroundColor Red
    Write-Host $_.Exception.Message -ForegroundColor Red
    Write-Host ""
    Write-Host "Please download manually from: https://docs.flutter.dev/get-started/install/windows" -ForegroundColor Yellow
    exit 1
}

# Step 3: Extract Flutter SDK
Write-Host ""
Write-Host "[3/5] Extracting Flutter SDK to C:\flutter..." -ForegroundColor Green
Write-Host "This may take 5-10 minutes..." -ForegroundColor Yellow

try {
    # Create C:\ directory if needed
    if (-not (Test-Path "C:\")) {
        New-Item -ItemType Directory -Path "C:\" -Force | Out-Null
    }
    
    # Extract using .NET
    Add-Type -AssemblyName System.IO.Compression.FileSystem
    [System.IO.Compression.ZipFile]::ExtractToDirectory($zipFile, "C:\")
    
    Write-Host "Extraction complete!" -ForegroundColor Green
} catch {
    Write-Host "ERROR: Failed to extract Flutter SDK" -ForegroundColor Red
    Write-Host $_.Exception.Message -ForegroundColor Red
    exit 1
}

# Step 4: Add Flutter to PATH
Write-Host ""
Write-Host "[4/5] Adding Flutter to PATH..." -ForegroundColor Green

try {
    $flutterBin = "$flutterPath\bin"
    
    # Get current PATH
    $currentPath = [Environment]::GetEnvironmentVariable("Path", "User")
    
    # Check if Flutter is already in PATH
    if ($currentPath -notlike "*$flutterBin*") {
        # Add Flutter to PATH
        $newPath = "$currentPath;$flutterBin"
        [Environment]::SetEnvironmentVariable("Path", $newPath, "User")
        Write-Host "Flutter added to PATH successfully!" -ForegroundColor Green
    } else {
        Write-Host "Flutter is already in PATH" -ForegroundColor Yellow
    }
    
    # Update current session PATH
    $env:Path = "$env:Path;$flutterBin"
} catch {
    Write-Host "ERROR: Failed to add Flutter to PATH" -ForegroundColor Red
    Write-Host $_.Exception.Message -ForegroundColor Red
    Write-Host ""
    Write-Host "Please add manually: $flutterBin" -ForegroundColor Yellow
}

# Step 5: Clean up
Write-Host ""
Write-Host "[5/5] Cleaning up..." -ForegroundColor Green
if (Test-Path $zipFile) {
    Remove-Item $zipFile -Force
    Write-Host "Temporary files removed" -ForegroundColor Gray
}

# Verify installation
Write-Host ""
Write-Host "========================================" -ForegroundColor Cyan
Write-Host "  Installation Complete!" -ForegroundColor Cyan
Write-Host "========================================" -ForegroundColor Cyan
Write-Host ""

Write-Host "Flutter SDK installed at: $flutterPath" -ForegroundColor Green
Write-Host ""

Write-Host "Next steps:" -ForegroundColor Yellow
Write-Host "1. Close this PowerShell window" -ForegroundColor White
Write-Host "2. Open a NEW Command Prompt or PowerShell" -ForegroundColor White
Write-Host "3. Run: flutter doctor" -ForegroundColor White
Write-Host "4. Run: flutter --version" -ForegroundColor White
Write-Host ""

Write-Host "To run the Banten Travel app:" -ForegroundColor Yellow
Write-Host "- For Chrome: Double-click start-chrome.bat" -ForegroundColor White
Write-Host "- For Windows: Double-click start-windows.bat" -ForegroundColor White
Write-Host ""

Write-Host "Press any key to exit..." -ForegroundColor Gray
$null = $Host.UI.RawUI.ReadKey("NoEcho,IncludeKeyDown")
