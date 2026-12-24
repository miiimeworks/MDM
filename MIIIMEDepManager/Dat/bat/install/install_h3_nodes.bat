@echo off
setlocal
if not defined COMFY_DIR (echo [ERROR] Run this from MIIIMEDepManager. & pause & exit /b 1)
cd /d "%COMFY_DIR%" || exit /b 1

set "NODES_DIR=..\Dat\custom_nodes"
set "PYTHON_EXE=.\python_embeded\python.exe"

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

call :clone ComfyUI-H3-PowerLoraStack https://github.com/cicalooo/ComfyUI-H3-PowerLoraStack
call :clone Comfyui_Minimax_h3_latent_Upscaler https://github.com/LBH-123-AI/Comfyui_Minimax_h3_latent_Upscaler
call :clone ComfyUI-Lokken-VideoTools https://github.com/LordLocksley/ComfyUI-Lokken-VideoTools

echo.
echo Done. Restart ComfyUI.
pause
exit /b 0

:clone
set "NAME=%~1"
set "URL=%~2"
echo --------------------------------------------------
if exist "%NODES_DIR%\%NAME%" (
    echo [Skip] %NAME% already exists. Updating...
    git -C "%NODES_DIR%\%NAME%" pull
) else (
    echo [Clone] %NAME%
    git clone "%URL%" "%NODES_DIR%\%NAME%"
)
if exist "%NODES_DIR%\%NAME%\requirements.txt" (
    echo [Deps] %NAME%
    for /f "delims=" %%P in ('"%PYTHON_EXE%" -c "import torch,torchvision,torchaudio;print('torch==%%s'%%torch.__version__);print('torchvision==%%s'%%torchvision.__version__);print('torchaudio==%%s'%%torchaudio.__version__)" 2^>nul') do echo %%P>>"%TEMP%\torch_c.txt"
    if exist "%TEMP%\torch_c.txt" (
        "%PYTHON_EXE%" -m pip install -r "%NODES_DIR%\%NAME%\requirements.txt" -c "%TEMP%\torch_c.txt" --no-warn-script-location
        del "%TEMP%\torch_c.txt"
    ) else (
        "%PYTHON_EXE%" -m pip install -r "%NODES_DIR%\%NAME%\requirements.txt" --no-warn-script-location
    )
)
exit /b 0