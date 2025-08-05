# Flutter Installation Script for Windows
Write-Host "Flutter Installation Script" -ForegroundColor Green
Write-Host "==========================" -ForegroundColor Green

# Check if Flutter is already installed
try {
    $flutterVersion = flutter --version 2>$null
    if ($flutterVersion) {
        Write-Host "✓ Flutter is already installed!" -ForegroundColor Green
        Write-Host $flutterVersion -ForegroundColor Cyan
        exit 0
    }
} catch {
    Write-Host "Flutter not found. Installing..." -ForegroundColor Yellow
}

# Create Flutter directory
$flutterPath = "C:\flutter"
Write-Host "`nCreating Flutter directory at $flutterPath..." -ForegroundColor Yellow

if (!(Test-Path $flutterPath)) {
    New-Item -ItemType Directory -Path $flutterPath -Force | Out-Null
    Write-Host "✓ Flutter directory created" -ForegroundColor Green
} else {
    Write-Host "✓ Flutter directory already exists" -ForegroundColor Green
}

# Download Flutter SDK
Write-Host "`nDownloading Flutter SDK..." -ForegroundColor Yellow
$flutterZip = "flutter_windows.zip"
$flutterUrl = "https://storage.googleapis.com/flutter_infra_release/releases/stable/windows/flutter_windows_3.24.5-stable.zip"

try {
    Invoke-WebRequest -Uri $flutterUrl -OutFile $flutterZip
    Write-Host "✓ Flutter SDK downloaded successfully" -ForegroundColor Green
} catch {
    Write-Host "✗ Failed to download Flutter SDK" -ForegroundColor Red
    Write-Host "Please download manually from: https://flutter.dev/docs/get-started/install/windows" -ForegroundColor Yellow
    exit 1
}

# Extract Flutter SDK
Write-Host "`nExtracting Flutter SDK..." -ForegroundColor Yellow
try {
    Expand-Archive -Path $flutterZip -DestinationPath "C:\" -Force
    Write-Host "✓ Flutter SDK extracted successfully" -ForegroundColor Green
} catch {
    Write-Host "✗ Failed to extract Flutter SDK" -ForegroundColor Red
    exit 1
}

# Clean up downloaded file
Remove-Item $flutterZip -Force
Write-Host "✓ Cleaned up downloaded file" -ForegroundColor Green

# Add Flutter to PATH
Write-Host "`nAdding Flutter to PATH..." -ForegroundColor Yellow
$flutterBinPath = "$flutterPath\bin"
$currentPath = [Environment]::GetEnvironmentVariable("PATH", "User")

if ($currentPath -notlike "*$flutterBinPath*") {
    $newPath = "$currentPath;$flutterBinPath"
    [Environment]::SetEnvironmentVariable("PATH", $newPath, "User")
    Write-Host "✓ Flutter added to PATH" -ForegroundColor Green
    Write-Host "Note: You may need to restart your terminal for PATH changes to take effect" -ForegroundColor Yellow
} else {
    Write-Host "✓ Flutter already in PATH" -ForegroundColor Green
}

# Run Flutter doctor
Write-Host "`nRunning Flutter doctor..." -ForegroundColor Yellow
Write-Host "This will check your Flutter installation and dependencies" -ForegroundColor Cyan

# Refresh environment variables for current session
$env:PATH = [Environment]::GetEnvironmentVariable("PATH", "User") + ";" + [Environment]::GetEnvironmentVariable("PATH", "Machine")

try {
    & "$flutterBinPath\flutter.bat" doctor
    Write-Host "`n✓ Flutter installation completed!" -ForegroundColor Green
} catch {
    Write-Host "`n⚠ Flutter installed but doctor command failed" -ForegroundColor Yellow
    Write-Host "Please restart your terminal and run: flutter doctor" -ForegroundColor Cyan
}

Write-Host "`nNext steps:" -ForegroundColor Green
Write-Host "1. Restart your terminal/PowerShell" -ForegroundColor Cyan
Write-Host "2. Run: flutter doctor" -ForegroundColor Cyan
Write-Host "3. Install any missing dependencies" -ForegroundColor Cyan
Write-Host "4. Run: flutter pub get" -ForegroundColor Cyan
Write-Host "5. Run: flutter run" -ForegroundColor Cyan

Write-Host "`nFor more information, visit: https://flutter.dev/docs/get-started/install/windows" -ForegroundColor Blue 