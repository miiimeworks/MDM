@echo off
setlocal
if not defined COMFY_DIR (echo [ERROR] Run this from MIIIMEDepManager. & pause & exit /b 1)
cd /d "%COMFY_DIR%" || exit /b 1

set "NODES_DIR=..\Dat\custom_nodes"
set "PYTHON_EXE=.\python_embeded\python.exe"
set "MGR_REQ=ComfyUI\manager_requirements.txt"

if not exist "%PYTHON_EXE%" (
    echo [ERROR] python_embeded\python.exe not found.
    pause
    exit /b 1
)

if not exist "%MGR_REQ%" (
    echo [ERROR] %MGR_REQ% not found.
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
    echo [WARN] git not found in PATH. Manager may not work correctly.
)

echo ==================================================
echo  Legacy ComfyUI-Manager cleanup
echo ==================================================
for %%D in ("%NODES_DIR%" "ComfyUI\custom_nodes") do (
    if exist "%%~D\ComfyUI-Manager" (
        echo [Found] %%~D\ComfyUI-Manager
        choice /C YN /M "Delete this legacy folder"
        if not errorlevel 2 (
            rmdir /s /q "%%~D\ComfyUI-Manager"
            echo [Deleted] %%~D\ComfyUI-Manager
        )
    )
)

echo.
echo [1/3] Upgrading pip and installing Manager requirements...
"%PYTHON_EXE%" -m pip install --upgrade pip --no-warn-script-location
"%PYTHON_EXE%" -m pip install -r "%MGR_REQ%" --no-warn-script-location
"%PYTHON_EXE%" -m pip show comfyui-manager

echo.
echo [2/3] Installing requirements.txt for custom nodes...
set "CONSTRAINT=%TEMP%\torch_constraint.txt"
"%PYTHON_EXE%" -c "import torch,torchvision,torchaudio;print('torch==%%s'%%torch.__version__);print('torchvision==%%s'%%torchvision.__version__);print('torchaudio==%%s'%%torchaudio.__version__)" > "%CONSTRAINT%" 2>nul
for /d %%i in ("%NODES_DIR%\*") do (
    if exist "%%i\requirements.txt" (
        echo --------------------------------------------------
        echo [Installing] %%~nxi
        if exist "%CONSTRAINT%" (
            "%PYTHON_EXE%" -m pip install -r "%%i\requirements.txt" -c "%CONSTRAINT%" --no-warn-script-location
        ) else (
            "%PYTHON_EXE%" -m pip install -r "%%i\requirements.txt" --no-warn-script-location
        )
    )
)

echo.
echo [2.5/3] Restoring setuptools to a torch-compatible version (below 82)...
"%PYTHON_EXE%" -m pip install "setuptools<82" --no-warn-script-location

echo.
echo [3/3] Done. Run torch_check.bat to verify torch, then start ComfyUI with --enable-manager.
pause