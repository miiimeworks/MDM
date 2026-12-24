@echo off
setlocal EnableExtensions DisableDelayedExpansion
if not defined COMFY_DIR (echo [ERROR] Run this from MIIIMEDepManager. & pause & exit /b 1)
cd /d "%COMFY_DIR%" || exit /b 1
if not exist "update\update_comfyui.bat" (echo [ERROR] update\update_comfyui.bat not found. & pause & exit /b 1)
choice /C YNC /M "Back up python_embeded first? (C = cancel)"
if errorlevel 3 exit /b 0
if errorlevel 2 goto :update
call "%~dp0backup_env.bat" nopause
if errorlevel 1 exit /b 1
:update
cd /d "%COMFY_DIR%\update"
call update_comfyui.bat
