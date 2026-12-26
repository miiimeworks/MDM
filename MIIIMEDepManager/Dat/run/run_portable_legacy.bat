@echo off
setlocal EnableExtensions
if not defined COMFY_DIR (echo [ERROR] Run this from MIIIMEDepManager. & pause & exit /b 1)
cd /d "%COMFY_DIR%" || exit /b 1

set "OLLAMA_BAT=%COMFY_DIR%\..\..\LLM\Ollama\ollama_start.bat"
set "BROWSER_EXE=%COMFY_DIR%\..\..\CentClean_M\CentBrowser_x64_M.exe"
set "COMFY_URL=http://127.0.0.1:8188"

if /i "%~1"=="--wait" goto :wait

".\python_embeded\python.exe" -c "import sys,torch;sys.exit(0 if torch.cuda.is_available() else 1)" 2>nul
if errorlevel 1 (
    echo [ERROR] CUDA PyTorch not available. Run torch_check.bat first.
    pause
    exit /b 1
)

rem Start Ollama and browser BEFORE changing TEMP, so they are not affected
if exist "%OLLAMA_BAT%" start "Ollama" /min "%OLLAMA_BAT%"
if exist "%BROWSER_EXE%" start "" /min cmd /c ""%~f0" --wait"

rem Cache folder: D:\Ai\Cui\Temp  (COMFY_CACHE overrides it)
if not defined COMFY_CACHE set "COMFY_CACHE=%COMFY_DIR%\..\Temp"
for %%I in ("%COMFY_CACHE%") do set "CACHE=%%~fI"
if not exist "%CACHE%\temp" mkdir "%CACHE%\temp"

set "HF_HOME=%CACHE%\huggingface"
set "TORCH_HOME=%CACHE%\torch"
set "PIP_CACHE_DIR=%CACHE%\pip"
set "XDG_CACHE_HOME=%CACHE%"
set "TEMP=%CACHE%\temp"
set "TMP=%CACHE%\temp"
set "PYTHONNOUSERSITE=1"
if defined MDM_DIR set "PATH=%MDM_DIR%\Dat\Tools;%PATH%"

".\python_embeded\python.exe" -s ComfyUI\main.py --windows-standalone-build --disable-auto-launch --cache-none --enable-manager --enable-manager-legacy-ui --output-directory ..\Dat\output --input-directory ..\Dat\input --user-directory ..\Dat\user

echo.
echo If ComfyUI did not start, check the messages above.
pause
exit /b

:wait
for /l %%i in (1,1,300) do (
    netstat -ano -p TCP | findstr /r /c:"127\.0\.0\.1:8188 .*LISTENING" >nul && (
        start "" "%BROWSER_EXE%" "%COMFY_URL%"
        exit /b 0
    )
    >nul ping -n 2 127.0.0.1
)
exit /b 1
