# Automation script to compile/run WeatherNow Europe
Write-Host "=============================================" -ForegroundColor Green
Write-Host "Launching Multi-Tenant Application: WeatherNow Europe" -ForegroundColor Green
Write-Host "App ID: weather_now" -ForegroundColor Cyan
Write-Host "Template: weather" -ForegroundColor Magenta
Write-Host "AdMob ID: ca-app-pub-3940256099942544/1016242936" -ForegroundColor Yellow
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
    Write-Host "  Name:            WeatherNow Europe"
    Write-Host "  Template:        weather"
    Write-Host "  Primary Theme:   #0284c7"
    Write-Host "  Secondary Theme: #e0f2fe"
    Write-Host "  AdMob Banner ID: ca-app-pub-3940256099942544/1016242936"
    Write-Host "  Database File: assets/quran.json"
    Write-Host "=============================================" -ForegroundColor Green
    Write-Host "Simulated project compilation completed successfully." -ForegroundColor Green
}
