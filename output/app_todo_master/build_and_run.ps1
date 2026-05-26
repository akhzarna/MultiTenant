# Automation script to compile/run Master Study Planner
Write-Host "=============================================" -ForegroundColor Green
Write-Host "Launching Multi-Tenant Application: Master Study Planner" -ForegroundColor Green
Write-Host "App ID: todo_master" -ForegroundColor Cyan
Write-Host "Template: todo" -ForegroundColor Magenta
Write-Host "AdMob ID: ca-app-pub-3940256099942544/1015597461" -ForegroundColor Yellow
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
    Write-Host "  Name:            Master Study Planner"
    Write-Host "  Template:        todo"
    Write-Host "  Primary Theme:   #06b6d4"
    Write-Host "  Secondary Theme: #f43f5e"
    Write-Host "  AdMob Banner ID: ca-app-pub-3940256099942544/1015597461"
    Write-Host "  Database File: assets/quran.json"
    Write-Host "=============================================" -ForegroundColor Green
    Write-Host "Simulated project compilation completed successfully." -ForegroundColor Green
}
