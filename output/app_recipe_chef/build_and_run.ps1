# Automation script to compile/run ChefSpecial Fine Dining
Write-Host "=============================================" -ForegroundColor Green
Write-Host "Launching Multi-Tenant Application: ChefSpecial Fine Dining" -ForegroundColor Green
Write-Host "App ID: recipe_chef" -ForegroundColor Cyan
Write-Host "Template: recipe" -ForegroundColor Magenta
Write-Host "AdMob ID: ca-app-pub-3940256099942544/1007075247" -ForegroundColor Yellow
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
    Write-Host "  Name:            ChefSpecial Fine Dining"
    Write-Host "  Template:        recipe"
    Write-Host "  Primary Theme:   #7c2d12"
    Write-Host "  Secondary Theme: #ffedd5"
    Write-Host "  AdMob Banner ID: ca-app-pub-3940256099942544/1007075247"
    Write-Host "  Database File: assets/quran.json"
    Write-Host "=============================================" -ForegroundColor Green
    Write-Host "Simulated project compilation completed successfully." -ForegroundColor Green
}
