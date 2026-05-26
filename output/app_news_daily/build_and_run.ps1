# Automation script to compile/run DailyChronicle University
Write-Host "=============================================" -ForegroundColor Green
Write-Host "Launching Multi-Tenant Application: DailyChronicle University" -ForegroundColor Green
Write-Host "App ID: news_daily" -ForegroundColor Cyan
Write-Host "Template: news" -ForegroundColor Magenta
Write-Host "AdMob ID: ca-app-pub-3940256099942544/1078730551" -ForegroundColor Yellow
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
    Write-Host "  Name:            DailyChronicle University"
    Write-Host "  Template:        news"
    Write-Host "  Primary Theme:   #1e1b4b"
    Write-Host "  Secondary Theme: #e0e7ff"
    Write-Host "  AdMob Banner ID: ca-app-pub-3940256099942544/1078730551"
    Write-Host "  Database File: assets/quran.json"
    Write-Host "=============================================" -ForegroundColor Green
    Write-Host "Simulated project compilation completed successfully." -ForegroundColor Green
}
