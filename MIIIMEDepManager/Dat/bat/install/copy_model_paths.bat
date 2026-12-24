@echo off
setlocal
if not defined COMFY_DIR (echo [ERROR] Run this from MIIIMEDepManager. & pause & exit /b 1)
set "SRC=%~dp0..\..\files\extra_model_paths.yaml"
set "DST=%COMFY_DIR%\ComfyUI\extra_model_paths.yaml"
if not exist "%SRC%" (echo [ERROR] %SRC% not found. & pause & exit /b 1)
if exist "%DST%" (
    fc /b "%SRC%" "%DST%" >nul && (echo [Skip] Already up to date. & pause & exit /b 0)
    copy /y "%DST%" "%DST%.bak" >nul || (echo [ERROR] Backup failed. & pause & exit /b 1)
)
copy /y "%SRC%" "%DST%" >nul || (echo [ERROR] Copy failed. & pause & exit /b 1)
echo [OK] extra_model_paths.yaml copied.
pause
