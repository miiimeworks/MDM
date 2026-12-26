@echo off
chcp 65001 >nul
setlocal
if not defined COMFY_DIR (echo [오류] MDM 에서 실행해 주세요. & exit /b 1)

:: ffmpeg 위치: Tools\ffmpeg\bin → Tools\ffmpeg → Tools
if not defined MDM_DAT set "MDM_DAT=%MDM_DIR%\Dat"
set "FFMPEG=%MDM_DAT%\Tools\ffmpeg\bin\ffmpeg.exe"
if not exist "%FFMPEG%" set "FFMPEG=%MDM_DAT%\Tools\ffmpeg\ffmpeg.exe"
if not exist "%FFMPEG%" set "FFMPEG=%MDM_DAT%\Tools\ffmpeg.exe"
for %%I in ("%COMFY_DIR%\..\Dat\output") do set "OUT_DIR=%%~fI"

if not exist "%FFMPEG%" (echo [오류] FFmpeg 없음: "%FFMPEG%" & exit /b 1)
if not exist "%OUT_DIR%\" (echo [오류] 폴더 없음: "%OUT_DIR%" & exit /b 1)

set "FAIL=0"
for /r "%OUT_DIR%" %%F in (*.mp4) do (
    if not exist "%%~dpnF_sheet.jpg" (
        echo [생성 중] %%~nxF
        "%FFMPEG%" -nostdin -y -loglevel error -i "%%~fF" -vf "fps=1.8,scale=320:-1,tile=3x3" -frames:v 1 -q:v 3 "%%~dpnF_sheet.jpg"
        if errorlevel 1 (
            set "FAIL=1"
            del "%%~dpnF_sheet.jpg" 2>nul
        )
    )
)
if "%FAIL%"=="0" (echo 시트 생성 완료.) else (echo [실패] 일부 시트를 만들지 못했습니다.)
exit /b %FAIL%
