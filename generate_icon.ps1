# PowerShell script to generate launcher icon for Tazaj Flutter app

Write-Host "Tazaj Flutter App - Icon Generation" -ForegroundColor Green
Write-Host "=====================================" -ForegroundColor Green

# Check if icon.png exists
$iconPath = "assets\icon\icon.png"
if (Test-Path $iconPath) {
    Write-Host "✓ Icon file found at $iconPath" -ForegroundColor Green
} else {
    Write-Host "✗ Icon file not found at $iconPath" -ForegroundColor Red
    Write-Host "Please create a 1024x1024 PNG icon file at $iconPath" -ForegroundColor Yellow
    Write-Host "You can use online tools like:" -ForegroundColor Yellow
    Write-Host "  - https://www.canva.com/" -ForegroundColor Cyan
    Write-Host "  - https://www.figma.com/" -ForegroundColor Cyan
    Write-Host "  - https://www.gimp.org/" -ForegroundColor Cyan
    exit 1
}

# Run flutter pub get
Write-Host "`nInstalling dependencies..." -ForegroundColor Yellow
flutter pub get

if ($LASTEXITCODE -eq 0) {
    Write-Host "✓ Dependencies installed successfully" -ForegroundColor Green
} else {
    Write-Host "✗ Failed to install dependencies" -ForegroundColor Red
    exit 1
}

# Generate launcher icons
Write-Host "`nGenerating launcher icons..." -ForegroundColor Yellow
flutter pub run flutter_launcher_icons:main

if ($LASTEXITCODE -eq 0) {
    Write-Host "✓ Launcher icons generated successfully" -ForegroundColor Green
    Write-Host "`nYou can now run the app with: flutter run" -ForegroundColor Cyan
} else {
    Write-Host "✗ Failed to generate launcher icons" -ForegroundColor Red
    exit 1
} 