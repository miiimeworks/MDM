@echo off
setlocal
if not defined COMFY_DIR (echo [ERROR] Run this from MIIIMEDepManager. & pause & exit /b 1)
cd /d "%COMFY_DIR%" || exit /b 1

set "NODES_DIR=..\Dat\custom_nodes"
set "PY=.\python_embeded\python.exe"
set "REPO_NAME=ComfyUI-Prompt-Stash"
set "REPO_URL=https://github.com/phazei/ComfyUI-Prompt-Stash"
set "REPO_DIR=%NODES_DIR%\%REPO_NAME%"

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
if exist "%REPO_DIR%" (
    echo [Update] %REPO_NAME%
    git -C "%REPO_DIR%" pull --ff-only || set "FAIL=1"
) else (
    echo [Clone] %REPO_NAME%
    git clone "%REPO_URL%" "%REPO_DIR%" || set "FAIL=1"
)

if not exist "%REPO_DIR%\requirements.txt" goto :done

set "CON=%TEMP%\torch_constraint.txt"
"%PY%" -m pip freeze 2>nul | findstr /b /i /c:"torch==" /c:"torchvision==" /c:"torchaudio==" > "%CON%"
findstr /b /i "torch==" "%CON%" >nul || (echo [ERROR] Cannot read torch version. Run torch_check.bat first. & pause & exit /b 1)
echo [Deps] %REPO_NAME%
"%PY%" -s -m pip install -r "%REPO_DIR%\requirements.txt" -c "%CON%" --no-warn-script-location || set "FAIL=1"

:done
echo.
if "%FAIL%"=="1" (echo [WARN] Failed. Check the messages above.) else (echo Done. Restart ComfyUI.)
pause
exit /b %FAIL%
