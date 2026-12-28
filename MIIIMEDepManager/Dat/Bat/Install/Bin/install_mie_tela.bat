@echo off
setlocal
if not defined COMFY_DIR (echo [ERROR] Run this from MIIIMEDepManager. & pause & exit /b 1)
cd /d "%COMFY_DIR%" || exit /b 1

set "NODES_DIR=%COMFY_DIR%\..\Dat\custom_nodes"
set "PYTHON_EXE=%COMFY_DIR%\python_embeded\python.exe"
set "REPO_NAME=ComfyUI-Mie-Tela"
set "REPO_URL=https://github.com/MieMieeeee/ComfyUI-Mie-Tela"
set "REPO_DIR=%NODES_DIR%\%REPO_NAME%"

if not exist "%PYTHON_EXE%" (
    echo [ERROR] python_embeded\python.exe not found.
    pause
    exit /b 1
)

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

echo ==================================================
echo  [1/2] Clone or Update %REPO_NAME%
echo ==================================================
if exist "%REPO_DIR%" (
    echo [Skip] %REPO_NAME% already exists. Updating...
    git -C "%REPO_DIR%" pull
    if errorlevel 1 (
        echo [ERROR] git pull failed.
        pause
        exit /b 1
    )
) else (
    echo [Clone] %REPO_NAME%
    git clone "%REPO_URL%" "%REPO_DIR%"
    if errorlevel 1 (
        echo [ERROR] git clone failed.
        pause
        exit /b 1
    )
)

echo.
echo ==================================================
echo  [2/2] Running install.py (Tela runtime download ^& verify)
echo ==================================================
pushd "%REPO_DIR%"
"%PYTHON_EXE%" install.py
set "ERR=%errorlevel%"
popd

if not "%ERR%"=="0" (
    echo.
    echo [ERROR] install.py failed with exit code %ERR%.
    pause
    exit /b %ERR%
)

echo.
echo [OK] Done. Restart ComfyUI and run:
echo      Tela Check Runtime -^> Check Runtime
echo      Verify: Runtime ready / CUDA initialized
pause
exit /b 0