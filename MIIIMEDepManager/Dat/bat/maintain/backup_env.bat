@echo off
setlocal EnableExtensions DisableDelayedExpansion
if not defined COMFY_DIR (echo [ERROR] Run this from MIIIMEDepManager. & pause & exit /b 1)
cd /d "%COMFY_DIR%" || exit /b 1
for %%I in ("%COMFY_DIR%") do set "VER=%%~nxI"
set "ROOT=%COMFY_DIR%\..\Backup\%VER%"
for /f %%T in ('powershell -NoProfile -Command "Get-Date -Format yyyyMMdd_HHmmss"') do set "STAMP=%%T"
set "NAME=python_embeded_%STAMP%"
echo Backing up python_embeded to %ROOT%\%NAME% (several GB, please wait)
robocopy "python_embeded" "%ROOT%\%NAME%.partial" /E /R:1 /W:1 /NFL /NDL /NJH /NP
if errorlevel 8 goto :fail
ren "%ROOT%\%NAME%.partial" "%NAME%" || goto :fail
echo [OK] Backup finished.
if /i not "%~1"=="nopause" pause
exit /b 0
:fail
echo [ERROR] Backup failed. Check free disk space.
pause
exit /b 1
