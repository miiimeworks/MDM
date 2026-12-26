@echo off
setlocal
if not defined COMFY_DIR (echo [ERROR] Run this from MIIIMEDepManager. & pause & exit /b 1)
cd /d "%COMFY_DIR%" || exit /b 1

set "PYTHON_EXE=.\python_embeded\python.exe"
set "CONSTRAINT=%TEMP%\torch_constraint.txt"
set "NV_INDEX=https://pypi.nvidia.com/"

if not exist "%PYTHON_EXE%" (
    echo [ERROR] python_embeded\python.exe not found.
    pause
    exit /b 1
)

echo [1/5] Pinning current torch versions...
"%PYTHON_EXE%" -m pip freeze 2>nul | findstr /b /i /c:"torch==" /c:"torchvision==" /c:"torchaudio==" > "%CONSTRAINT%"
type "%CONSTRAINT%"
findstr /b /i "torch==" "%CONSTRAINT%" >nul || (echo [ERROR] Cannot read torch version. Run torch_check.bat first. & pause & exit /b 1)

echo.
echo [2/5] Installing build tools (wheel-stub, setuptools, wheel)...
"%PYTHON_EXE%" -m pip install -U setuptools wheel wheel-stub --no-warn-script-location

echo.
echo [3/5] Installing nvidia-vfx (try A: no build isolation + NVIDIA index)...
"%PYTHON_EXE%" -m pip install -U nvidia-vfx --no-build-isolation --extra-index-url %NV_INDEX% -c "%CONSTRAINT%" --no-warn-script-location
if not errorlevel 1 goto :restore

echo.
echo [WARN] Try A failed. Try B: NVIDIA index only...
"%PYTHON_EXE%" -m pip install -U nvidia-vfx --no-build-isolation --index-url %NV_INDEX% -c "%CONSTRAINT%" --no-warn-script-location
if not errorlevel 1 goto :restore

echo.
echo [ERROR] nvidia-vfx install failed. Copy the message above and send it.
pause
exit /b 1

:restore
echo.
echo [4/5] Restoring setuptools to a torch-compatible version (below 82)...
"%PYTHON_EXE%" -m pip install "setuptools<82" --no-warn-script-location

echo.
echo [5/5] Verifying...
set "FAIL=0"
"%PYTHON_EXE%" -c "import nvvfx; print('[OK] nvvfx imported')" || set "FAIL=1"
"%PYTHON_EXE%" -c "import torch; print('torch:', torch.__version__, '| CUDA available:', torch.cuda.is_available())" || set "FAIL=1"
pause
exit /b %FAIL%
