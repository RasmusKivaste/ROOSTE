@echo off
chcp 65001 >nul
echo === Rust Lag Fix ===
echo.
echo Käivitan PowerShell skripti...
echo.

powershell.exe -ExecutionPolicy Bypass -File "%~dp0rust-lag-fix.ps1"

echo.
echo Vajuta mis tahes klahvi, et sulgeda...
pause >nul

