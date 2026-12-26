@echo off
setlocal
if not defined COMFY_DIR (echo [ERROR] Run this from MIIIMEDepManager. & pause & exit /b 1)
cd /d "%COMFY_DIR%" || exit /b 1

set "NODES_DIR=..\Dat\custom_nodes"
set "PY=.\python_embeded\python.exe"

if not exist "%NODES_DIR%" (
    echo [ERROR] %NODES_DIR% not found.
    pause
    exit /b 1
)

where git >nul 2>nul
if errorlevel 1 (
    echo [ERROR] git not found in PATH. Install Git first.
    pause
    exit /b 1
)

set "FAIL=0"
set "CON=%TEMP%\torch_constraint.txt"
"%PY%" -m pip freeze 2>nul | findstr /b /i /c:"torch==" /c:"torchvision==" /c:"torchaudio==" > "%CON%"
findstr /b /i "torch==" "%CON%" >nul || (echo [ERROR] Cannot read torch version. Run torch_check.bat first. & pause & exit /b 1)

call :clone ComfyUI-H3-PowerLoraStack https://github.com/cicalooo/ComfyUI-H3-PowerLoraStack
call :clone Comfyui_Minimax_h3_latent_Upscaler https://github.com/LBH-123-AI/Comfyui_Minimax_h3_latent_Upscaler
call :clone ComfyUI-Lokken-VideoTools https://github.com/LordLocksley/ComfyUI-Lokken-VideoTools

echo.
if "%FAIL%"=="1" (echo [WARN] Some items failed. Check the messages above.) else (echo Done. Restart ComfyUI.)
pause
exit /b %FAIL%

:clone
set "NAME=%~1"
set "URL=%~2"
echo --------------------------------------------------
if exist "%NODES_DIR%\%NAME%" (
    echo [Update] %NAME%
    git -C "%NODES_DIR%\%NAME%" pull --ff-only || set "FAIL=1"
) else (
    echo [Clone] %NAME%
    git clone "%URL%" "%NODES_DIR%\%NAME%" || set "FAIL=1"
)
if exist "%NODES_DIR%\%NAME%\requirements.txt" (
    echo [Deps] %NAME%
    "%PY%" -s -m pip install -r "%NODES_DIR%\%NAME%\requirements.txt" -c "%CON%" --no-warn-script-location || set "FAIL=1"
)
exit /b 0
