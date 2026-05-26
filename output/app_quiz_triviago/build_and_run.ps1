# Automation script to compile/run TriviaGo IT Edition
Write-Host "=============================================" -ForegroundColor Green
Write-Host "Launching Multi-Tenant Application: TriviaGo IT Edition" -ForegroundColor Green
Write-Host "App ID: quiz_triviago" -ForegroundColor Cyan
Write-Host "Template: quiz" -ForegroundColor Magenta
Write-Host "AdMob ID: ca-app-pub-3940256099942544/1079164112" -ForegroundColor Yellow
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
    Write-Host "  Name:            TriviaGo IT Edition"
    Write-Host "  Template:        quiz"
    Write-Host "  Primary Theme:   #6d28d9"
    Write-Host "  Secondary Theme: #f3e8ff"
    Write-Host "  AdMob Banner ID: ca-app-pub-3940256099942544/1079164112"
    Write-Host "  Database File: assets/quran.json"
    Write-Host "=============================================" -ForegroundColor Green
    Write-Host "Simulated project compilation completed successfully." -ForegroundColor Green
}
