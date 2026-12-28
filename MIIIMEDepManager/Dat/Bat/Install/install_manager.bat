@echo off
setlocal
if not defined COMFY_DIR (echo [ERROR] Run this from MIIIMEDepManager. & pause & exit /b 1)
cd /d "%COMFY_DIR%" || exit /b 1

set "PY=.\python_embeded\python.exe"
set "MGR_REQ=ComfyUI\manager_requirements.txt"

if not exist "%PY%" (
    echo [ERROR] python_embeded\python.exe not found.
    pause
    exit /b 1
)

if not exist "%MGR_REQ%" (
    echo [ERROR] %MGR_REQ% not found. Update ComfyUI first.
    pause
    exit /b 1
)

echo [1/2] Installing ComfyUI-Manager...
"%PY%" -s -m pip install -r "%MGR_REQ%" --no-warn-script-location
if errorlevel 1 (
    echo [ERROR] Install failed. Check the messages above.
    pause
    exit /b 1
)

echo.
echo [2/2] Verifying...
"%PY%" -s -m pip show comfyui-manager
if errorlevel 1 (
    echo [ERROR] comfyui-manager not found.
    pause
    exit /b 1
)

echo.
echo [OK] Done. Restart ComfyUI.
pause
exit /b 0
