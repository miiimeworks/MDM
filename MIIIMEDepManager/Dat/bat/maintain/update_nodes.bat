@echo off
setlocal EnableExtensions DisableDelayedExpansion
if not defined COMFY_DIR (echo [ERROR] Run this from MIIIMEDepManager. & pause & exit /b 1)
cd /d "%COMFY_DIR%" || exit /b 1
where git >nul 2>nul || (echo [ERROR] git not found. & pause & exit /b 1)
set "FAIL=0"
for /d %%D in ("%COMFY_DIR%\..\Dat\custom_nodes\*") do (
    if exist "%%D\.git" if /i not "%%~xD"==".disabled" (
        echo --- %%~nxD
        git -C "%%D" pull --ff-only || (echo [WARN] Update failed: %%~nxD & set "FAIL=1")
    )
)
echo.
echo Done. Run install_node_deps.bat if requirements changed.
pause
exit /b %FAIL%
