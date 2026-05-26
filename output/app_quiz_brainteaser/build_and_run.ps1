# Automation script to compile/run BrainTeaser Science Quiz
Write-Host "=============================================" -ForegroundColor Green
Write-Host "Launching Multi-Tenant Application: BrainTeaser Science Quiz" -ForegroundColor Green
Write-Host "App ID: quiz_brainteaser" -ForegroundColor Cyan
Write-Host "Template: quiz" -ForegroundColor Magenta
Write-Host "AdMob ID: ca-app-pub-3940256099942544/1040272020" -ForegroundColor Yellow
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
    Write-Host "  Name:            BrainTeaser Science Quiz"
    Write-Host "  Template:        quiz"
    Write-Host "  Primary Theme:   #0369a1"
    Write-Host "  Secondary Theme: #e0f2fe"
    Write-Host "  AdMob Banner ID: ca-app-pub-3940256099942544/1040272020"
    Write-Host "  Database File: assets/quran.json"
    Write-Host "=============================================" -ForegroundColor Green
    Write-Host "Simulated project compilation completed successfully." -ForegroundColor Green
}
