# Automation script to compile/run ShopSwift Electronics
Write-Host "=============================================" -ForegroundColor Green
Write-Host "Launching Multi-Tenant Application: ShopSwift Electronics" -ForegroundColor Green
Write-Host "App ID: ecommerce_shopswift" -ForegroundColor Cyan
Write-Host "Template: ecommerce" -ForegroundColor Magenta
Write-Host "AdMob ID: ca-app-pub-3940256099942544/1062011895" -ForegroundColor Yellow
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
    Write-Host "  Name:            ShopSwift Electronics"
    Write-Host "  Template:        ecommerce"
    Write-Host "  Primary Theme:   #be185d"
    Write-Host "  Secondary Theme: #10b981"
    Write-Host "  AdMob Banner ID: ca-app-pub-3940256099942544/1062011895"
    Write-Host "  Database File: assets/quran.json"
    Write-Host "=============================================" -ForegroundColor Green
    Write-Host "Simulated project compilation completed successfully." -ForegroundColor Green
}
