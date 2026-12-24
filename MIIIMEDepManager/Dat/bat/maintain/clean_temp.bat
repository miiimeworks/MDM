@echo off
setlocal
if not defined COMFY_DIR (echo [ERROR] Run this from MIIIMEDepManager. & pause & exit /b 1)
if not defined COMFY_CACHE (echo [ERROR] Cache folder unknown. & pause & exit /b 1)
set "T=%COMFY_CACHE%\temp"
if not exist "%T%\" (echo Nothing to clean. & pause & exit /b 0)
echo Cleaning %T%
del /f /q "%T%\*" >nul 2>nul
for /d %%D in ("%T%\*") do rmdir /s /q "%%D" 2>nul
echo [OK] Done. Files in use were skipped.
pause
