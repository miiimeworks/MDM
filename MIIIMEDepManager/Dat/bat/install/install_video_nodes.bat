@echo off
setlocal EnableExtensions DisableDelayedExpansion
if not defined COMFY_DIR (echo [ERROR] Run this from MIIIMEDepManager. & pause & exit /b 1)
cd /d "%COMFY_DIR%" || exit /b 1
set "NODES=%COMFY_DIR%\..\Dat\custom_nodes"
set "PY=%COMFY_DIR%\python_embeded\python.exe"
set "CON=%TEMP%\torch_constraint.txt"
where git >nul 2>nul || (echo [ERROR] git not found. & pause & exit /b 1)
"%PY%" -m pip freeze 2>nul | findstr /b /i /c:"torch==" /c:"torchvision==" /c:"torchaudio==" > "%CON%"
findstr /b /i "torch==" "%CON%" >nul || (echo [ERROR] Cannot read torch version. & pause & exit /b 1)
set "FAIL=0"
call :node ComfyUI-VideoHelperSuite https://github.com/Kosinkadink/ComfyUI-VideoHelperSuite
call :node ComfyUI-KJNodes https://github.com/kijai/ComfyUI-KJNodes
call :node ComfyUI-GGUF https://github.com/city96/ComfyUI-GGUF
call :node ComfyUI-Crystools https://github.com/crystian/ComfyUI-Crystools
call :node rgthree-comfy https://github.com/rgthree/rgthree-comfy
pause
exit /b %FAIL%

:node
echo --- %1
for /d %%D in ("%NODES%\*") do if /i "%%~nxD"=="%1" (echo [Skip] Already installed. & exit /b 0)
git clone %2 "%NODES%\%1" || (set "FAIL=1" & exit /b 0)
if exist "%NODES%\%1\requirements.txt" "%PY%" -s -m pip install -r "%NODES%\%1\requirements.txt" -c "%CON%" --no-warn-script-location || set "FAIL=1"
exit /b 0
