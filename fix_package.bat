@echo off
echo Fixing image_gallery_saver namespace issue...
powershell -ExecutionPolicy Bypass -File "%~dp0fix_package.ps1"
if %ERRORLEVEL% EQU 0 (
    echo.
    echo Fix applied! Now run: flutter clean && flutter pub get
) else (
    echo.
    echo Error applying fix. Please check the PowerShell script.
)
pause

