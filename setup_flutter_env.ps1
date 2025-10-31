# YouTube Clone - Flutter Development Environment Setup
# This script sets up the Flutter environment for this project

Write-Host "Setting up Flutter environment for YouTube Clone project..." -ForegroundColor Green

# Set Flutter path to project-local installation
$env:FLUTTER_ROOT = "C:\source\repos\youtube-clone\flutter"
$env:PATH = "$env:FLUTTER_ROOT\bin;$env:PATH"

# Verify Flutter installation
Write-Host "Verifying Flutter installation..." -ForegroundColor Yellow
flutter --version

Write-Host ""
Write-Host "Flutter environment ready!" -ForegroundColor Green
Write-Host "You can now run Flutter commands in this terminal." -ForegroundColor Cyan
Write-Host ""
Write-Host "Common commands:" -ForegroundColor Yellow
Write-Host "  flutter pub get          - Install dependencies" -ForegroundColor White
Write-Host "  flutter run              - Run the app" -ForegroundColor White
Write-Host "  dart run build_runner build --delete-conflicting-outputs - Generate code" -ForegroundColor White
Write-Host "  flutter analyze          - Check for issues" -ForegroundColor White
Write-Host ""
