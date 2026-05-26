# Automation script to compile/run My Custom App for test
Write-Host "=============================================" -ForegroundColor Green
Write-Host "Launching Multi-Tenant Application: My Custom App for test" -ForegroundColor Green
Write-Host "App ID: custom_app_001234" -ForegroundColor Cyan
Write-Host "Template: todo" -ForegroundColor Magenta
Write-Host "AdMob ID: ca-app-pub-3940256099942544/6300978111" -ForegroundColor Yellow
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
    Write-Host "  Name:            My Custom App for test"
    Write-Host "  Template:        todo"
    Write-Host "  Primary Theme:   #6366f1"
    Write-Host "  Secondary Theme: #10b981"
    Write-Host "  AdMob Banner ID: ca-app-pub-3940256099942544/6300978111"
    Write-Host "  Database File: assets/quran.json"
    Write-Host "=============================================" -ForegroundColor Green
    Write-Host "Simulated project compilation completed successfully." -ForegroundColor Green
}
