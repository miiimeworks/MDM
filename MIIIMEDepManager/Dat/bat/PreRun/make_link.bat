@echo off
chcp 65001 >nul
setlocal
if not defined COMFY_DIR (echo [오류] MDM 에서 실행해 주세요. & pause & exit /b 1)

:: [설정] 연결할 위치(LINK)와 실제 프롬프트 폴더(SRC)
set "NODE=%COMFY_DIR%\..\Dat\custom_nodes\ComfyUI-Inspire-Pack"
set "LINK=%NODE%\prompts\wan22"
set "SRC=%COMFY_DIR%\..\Dat\prompts"

if not exist "%NODE%\" (echo [건너뜀] Inspire Pack 이 없습니다. & exit /b 0)
if not exist "%SRC%\" mkdir "%SRC%"
if not exist "%NODE%\prompts\" mkdir "%NODE%\prompts"
if not exist "%LINK%" goto :make

for %%A in ("%LINK%") do echo %%~aA| findstr /c:"l" >nul && (echo [건너뜀] 이미 연결됨 & exit /b 0)
echo [백업] 기존 폴더 이름을 wan22_bak_* 로 바꿉니다.
ren "%LINK%" "wan22_bak_%RANDOM%" || (pause & exit /b 1)

:make
mklink /J "%LINK%" "%SRC%" || (echo [실패] 정션 생성 실패 & pause & exit /b 1)
exit /b 0
