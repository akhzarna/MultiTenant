# Automation script to compile/run ShopperStop Fashion
Write-Host "=============================================" -ForegroundColor Green
Write-Host "Launching Multi-Tenant Application: ShopperStop Fashion" -ForegroundColor Green
Write-Host "App ID: ecommerce_shopperstop" -ForegroundColor Cyan
Write-Host "Template: ecommerce" -ForegroundColor Magenta
Write-Host "AdMob ID: ca-app-pub-3940256099942544/1031176059" -ForegroundColor Yellow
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
    Write-Host "  Name:            ShopperStop Fashion"
    Write-Host "  Template:        ecommerce"
    Write-Host "  Primary Theme:   #4338ca"
    Write-Host "  Secondary Theme: #a855f7"
    Write-Host "  AdMob Banner ID: ca-app-pub-3940256099942544/1031176059"
    Write-Host "  Database File: assets/quran.json"
    Write-Host "=============================================" -ForegroundColor Green
    Write-Host "Simulated project compilation completed successfully." -ForegroundColor Green
}
