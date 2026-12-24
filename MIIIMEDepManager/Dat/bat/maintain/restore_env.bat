@echo off
setlocal EnableExtensions DisableDelayedExpansion
if not defined COMFY_DIR (echo [ERROR] Run this from MIIIMEDepManager. & pause & exit /b 1)
cd /d "%COMFY_DIR%" || exit /b 1
for %%I in ("%COMFY_DIR%") do set "VER=%%~nxI"
set "ROOT=%COMFY_DIR%\..\Backup\%VER%"
echo Available backups:
dir /b /ad /on "%ROOT%\python_embeded_*" 2>nul | findstr /v /i ".partial" || (echo No backup found. & pause & exit /b 1)
echo.
set "PICK="
set /p "PICK=Type the backup folder name (Enter = cancel): "
if not defined PICK (echo Cancelled. & pause & exit /b 0)
if not exist "%ROOT%\%PICK%\python.exe" (echo [ERROR] Not a valid backup. & pause & exit /b 1)
robocopy "%ROOT%\%PICK%" "python_embeded_new" /MIR /R:1 /W:1 /NFL /NDL /NJH /NP
if errorlevel 8 (echo [ERROR] Copy failed. Nothing was changed. & pause & exit /b 1)
if exist "python_embeded_old" rmdir /s /q "python_embeded_old"
if exist "python_embeded_old" (echo [ERROR] Cannot remove python_embeded_old. & pause & exit /b 1)
ren "python_embeded" "python_embeded_old" || (echo [ERROR] python_embeded is in use. & pause & exit /b 1)
ren "python_embeded_new" "python_embeded" || (ren "python_embeded_old" "python_embeded" & echo [ERROR] Restore failed. & pause & exit /b 1)
echo [OK] Restored. The previous one is kept as python_embeded_old.
pause
