# Automation script to compile/run Daily Helper
Write-Host "=============================================" -ForegroundColor Green
Write-Host "Launching Multi-Tenant Application: Daily Helper" -ForegroundColor Green
Write-Host "App ID: todo_daily" -ForegroundColor Cyan
Write-Host "Template: todo" -ForegroundColor Magenta
Write-Host "AdMob ID: ca-app-pub-3940256099942544/1016937994" -ForegroundColor Yellow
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
    Write-Host "  Name:            Daily Helper"
    Write-Host "  Template:        todo"
    Write-Host "  Primary Theme:   #0f766e"
    Write-Host "  Secondary Theme: #f59e0b"
    Write-Host "  AdMob Banner ID: ca-app-pub-3940256099942544/1016937994"
    Write-Host "  Database File: assets/quran.json"
    Write-Host "=============================================" -ForegroundColor Green
    Write-Host "Simulated project compilation completed successfully." -ForegroundColor Green
}
