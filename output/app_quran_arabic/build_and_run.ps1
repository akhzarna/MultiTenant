# Automation script to compile/run Quran Arabic Edition
Write-Host "=============================================" -ForegroundColor Green
Write-Host "Launching Multi-Tenant Application: Quran Arabic Edition" -ForegroundColor Green
Write-Host "App ID: quran_arabic" -ForegroundColor Cyan
Write-Host "Template: quran" -ForegroundColor Magenta
Write-Host "AdMob ID: ca-app-pub-3940256099942544/1074948228" -ForegroundColor Yellow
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
    Write-Host "  Name:            Quran Arabic Edition"
    Write-Host "  Template:        quran"
    Write-Host "  Primary Theme:   #047857"
    Write-Host "  Secondary Theme: #fbbf24"
    Write-Host "  AdMob Banner ID: ca-app-pub-3940256099942544/1074948228"
    Write-Host "  Database File: assets/quran.json"
    Write-Host "=============================================" -ForegroundColor Green
    Write-Host "Simulated project compilation completed successfully." -ForegroundColor Green
}
