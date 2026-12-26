@echo off
setlocal EnableDelayedExpansion
if not defined COMFY_DIR (echo [ERROR] Run this from MIIIMEDepManager. & pause & exit /b 1)
cd /d "%COMFY_DIR%" || exit /b 1

set "PYTHON_EXE=.\python_embeded\python.exe"

if not exist "%PYTHON_EXE%" (
    echo [ERROR] python_embeded\python.exe not found.
    pause
    exit /b 1
)

echo ==================================================
echo  Current PyTorch status
echo ==================================================
"%PYTHON_EXE%" -c "import torch;print(torch.__version__, '| CUDA build:', torch.version.cuda, '| Available:', torch.cuda.is_available())"
"%PYTHON_EXE%" -c "import sys,torch;sys.exit(0 if torch.cuda.is_available() else 1)" 2>nul
if not errorlevel 1 (
    echo.
    echo [OK] CUDA PyTorch is already working. Nothing to do.
    pause
    exit /b 0
)

echo.
echo [WARN] CUDA PyTorch not working.
choice /C YN /M "Uninstall and reinstall torch"
if errorlevel 2 exit /b 1
"%PYTHON_EXE%" -m pip uninstall -y torch torchvision torchaudio

for %%C in (cu130 cu128 cu126) do (
    echo.
    echo ==================================================
    echo  Trying %%C
    echo ==================================================
    "%PYTHON_EXE%" -m pip install torch torchvision torchaudio --index-url https://download.pytorch.org/whl/%%C --no-warn-script-location
    "%PYTHON_EXE%" -c "import sys,torch;sys.exit(0 if torch.cuda.is_available() else 1)" 2>nul
    if not errorlevel 1 (
        echo [OK] %%C install succeeded.
        goto :verify
    )
    echo [WARN] %%C failed, trying next...
    "%PYTHON_EXE%" -m pip uninstall -y torch torchvision torchaudio
)

echo [ERROR] All CUDA builds failed. Check network / NVIDIA driver.
pause
exit /b 1

:verify
echo.
"%PYTHON_EXE%" -c "import torch;print(torch.__version__, '| CUDA', torch.version.cuda, '| GPU:', torch.cuda.get_device_name(0))"
pause