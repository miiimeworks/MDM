@echo off
setlocal EnableExtensions DisableDelayedExpansion
if not defined COMFY_DIR (echo [ERROR] Run this from MIIIMEDepManager. & pause & exit /b 1)
cd /d "%COMFY_DIR%" || exit /b 1
".\python_embeded\python.exe" -s -m pip check
set "ERR=%errorlevel%"
".\python_embeded\python.exe" -s -c "import torch;print('torch', torch.__version__, '| CUDA available:', torch.cuda.is_available())"
pause
exit /b %ERR%
