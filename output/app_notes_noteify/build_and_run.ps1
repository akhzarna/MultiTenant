# Automation script to compile/run Noteify Diary
Write-Host "=============================================" -ForegroundColor Green
Write-Host "Launching Multi-Tenant Application: Noteify Diary" -ForegroundColor Green
Write-Host "App ID: notes_noteify" -ForegroundColor Cyan
Write-Host "Template: notes" -ForegroundColor Magenta
Write-Host "AdMob ID: ca-app-pub-3940256099942544/1069863650" -ForegroundColor Yellow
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
    Write-Host "  Name:            Noteify Diary"
    Write-Host "  Template:        notes"
    Write-Host "  Primary Theme:   #0f172a"
    Write-Host "  Secondary Theme: #f8fafc"
    Write-Host "  AdMob Banner ID: ca-app-pub-3940256099942544/1069863650"
    Write-Host "  Database File: assets/quran.json"
    Write-Host "=============================================" -ForegroundColor Green
    Write-Host "Simulated project compilation completed successfully." -ForegroundColor Green
}
