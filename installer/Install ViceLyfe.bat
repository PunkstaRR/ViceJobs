@echo off
rem ViceLyfe installer: double-click. You can also drag the mods folder (next to vodka.exe) onto this file.
rem Needs ViceHook 0.20.0+ (ViceMenu.asi in the mods folder). Close the game first.
powershell -NoProfile -ExecutionPolicy Bypass -File "%~dp0install-vicelyfe.ps1" %*
echo.
pause
