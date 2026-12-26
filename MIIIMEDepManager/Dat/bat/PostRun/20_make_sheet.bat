@echo off
chcp 65001 >nul
setlocal
if not defined COMFY_DIR (echo [오류] MDM 에서 실행해 주세요. & exit /b 1)

set "FFMPEG=%MDM_DIR%\Dat\Tools\ffmpeg.exe"
for %%I in ("%COMFY_DIR%\..\Dat\output") do set "OUT_DIR=%%~fI"

if not exist "%FFMPEG%" (echo [오류] FFmpeg 없음: "%FFMPEG%" & exit /b 1)
if not exist "%OUT_DIR%\" (echo [오류] 폴더 없음: "%OUT_DIR%" & exit /b 1)

set "FAIL=0"
for /r "%OUT_DIR%" %%F in (*.mp4) do (
    if not exist "%%~dpnF_sheet.jpg" (
        echo [생성 중] %%~nxF
        "%FFMPEG%" -nostdin -y -loglevel error -i "%%~fF" -vf "fps=1.8,scale=320:-1,tile=3x3" -frames:v 1 -q:v 3 "%%~dpnF_sheet.jpg"
        if errorlevel 1 set "FAIL=1"
    )
)
echo 시트 생성 완료.
exit /b %FAIL%
