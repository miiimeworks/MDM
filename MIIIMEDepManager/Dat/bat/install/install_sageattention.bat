@echo off
setlocal
if not defined COMFY_DIR (echo [ERROR] Run this from MIIIMEDepManager. & pause & exit /b 1)
cd /d "%COMFY_DIR%" || exit /b 1

set "PYTHON_EXE=.\python_embeded\python.exe"

if not exist "%PYTHON_EXE%" (
    echo [ERROR] python_embeded\python.exe not found.
    pause
    exit /b 1
)

echo ==================================================
echo  Check current PyTorch / CUDA environment
echo ==================================================
"%PYTHON_EXE%" -c "import torch; print('PyTorch:', torch.__version__, '| CUDA:', torch.version.cuda, '| Available:', torch.cuda.is_available())"

echo.
echo [1/3] Installing Triton for Windows (required dependency)...
"%PYTHON_EXE%" -m pip install -U "triton-windows" --no-warn-script-location

echo.
echo [2/3] Installing SageAttention...
"%PYTHON_EXE%" -m pip install -U sageattention --no-build-isolation --no-deps --no-warn-script-location

echo.
echo [3/3] Verifying installation...
set "FAIL=0"
"%PYTHON_EXE%" -c "import triton; import sageattention; print('[OK] Triton:', triton.__version__, '| SageAttention installed successfully!')"
if errorlevel 1 (
    set "FAIL=1"
    echo [WARN] Installation check failed. Check that triton-windows matches your PyTorch version.
)
echo.
"%PYTHON_EXE%" -c "import torch; print('Final check -> CUDA available:', torch.cuda.is_available())"

pause
exit /b %FAIL%
