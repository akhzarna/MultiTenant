# Automation script to compile/run BudgetBuddy Tracker
Write-Host "=============================================" -ForegroundColor Green
Write-Host "Launching Multi-Tenant Application: BudgetBuddy Tracker" -ForegroundColor Green
Write-Host "App ID: expense_budgetbuddy" -ForegroundColor Cyan
Write-Host "Template: expense" -ForegroundColor Magenta
Write-Host "AdMob ID: ca-app-pub-3940256099942544/1089366862" -ForegroundColor Yellow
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
    Write-Host "  Name:            BudgetBuddy Tracker"
    Write-Host "  Template:        expense"
    Write-Host "  Primary Theme:   #4f46e5"
    Write-Host "  Secondary Theme: #e0e7ff"
    Write-Host "  AdMob Banner ID: ca-app-pub-3940256099942544/1089366862"
    Write-Host "  Database File: assets/quran.json"
    Write-Host "=============================================" -ForegroundColor Green
    Write-Host "Simulated project compilation completed successfully." -ForegroundColor Green
}
