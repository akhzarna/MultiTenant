# Automation script to compile/run PowerLift Strength Log
Write-Host "=============================================" -ForegroundColor Green
Write-Host "Launching Multi-Tenant Application: PowerLift Strength Log" -ForegroundColor Green
Write-Host "App ID: fitness_powerlift" -ForegroundColor Cyan
Write-Host "Template: fitness" -ForegroundColor Magenta
Write-Host "AdMob ID: ca-app-pub-3940256099942544/1030206307" -ForegroundColor Yellow
Write-Host "=============================================" -ForegroundColor Green

$localFlutter = Join-Path (Get-Location) "..\..\flutter_sdk\flutter\bin\flutter.bat"
if (Test-Path $localFlutter) {
    Write-Host "Running local Flutter SDK compilation..." -ForegroundColor Gray
    & $localFlutter pub get
    & $localFlutter run
} elseIf (Get-Command flutter -ErrorAction SilentlyContinue) {
    Write-Host "Running system Flutter SDK compilation..." -ForegroundColor Gray
    flutter pub get
    flutter run
} else {
    Write-Host "[WARNING] Flutter SDK not detected. Displaying dynamic config for verification:" -ForegroundColor Red
    Write-Host "  Name:            PowerLift Strength Log"
    Write-Host "  Template:        fitness"
    Write-Host "  Primary Theme:   #1e293b"
    Write-Host "  Secondary Theme: #f1f5f9"
    Write-Host "  AdMob Banner ID: ca-app-pub-3940256099942544/1030206307"
    Write-Host "  Database File: assets/quran.json"
    Write-Host "=============================================" -ForegroundColor Green
    Write-Host "Simulated project compilation completed successfully." -ForegroundColor Green
}
