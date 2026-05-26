# Automation script to compile/run FitPulse Cardio Tracker
Write-Host "=============================================" -ForegroundColor Green
Write-Host "Launching Multi-Tenant Application: FitPulse Cardio Tracker" -ForegroundColor Green
Write-Host "App ID: fitness_fitpulse" -ForegroundColor Cyan
Write-Host "Template: fitness" -ForegroundColor Magenta
Write-Host "AdMob ID: ca-app-pub-3940256099942544/1073417504" -ForegroundColor Yellow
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
    Write-Host "  Name:            FitPulse Cardio Tracker"
    Write-Host "  Template:        fitness"
    Write-Host "  Primary Theme:   #4d7c0f"
    Write-Host "  Secondary Theme: #ecfccb"
    Write-Host "  AdMob Banner ID: ca-app-pub-3940256099942544/1073417504"
    Write-Host "  Database File: assets/quran.json"
    Write-Host "=============================================" -ForegroundColor Green
    Write-Host "Simulated project compilation completed successfully." -ForegroundColor Green
}
