@echo off
chcp 65001 >nul
setlocal
if not defined COMFY_DIR (echo [오류] MDM 에서 실행해 주세요. & pause & exit /b 1)

:: [설정] make_link.bat 의 LINK 와 같은 경로
set "LINK=%COMFY_DIR%\..\Dat\custom_nodes\ComfyUI-Inspire-Pack\prompts\wan22"

if not exist "%LINK%" (echo [건너뜀] 정션이 없습니다. & exit /b 0)

:: 정션인지 확인 (일반 폴더는 지우지 않음)
for %%A in ("%LINK%") do set "ATTR=%%~aA"
echo %ATTR%| findstr /c:"l" >nul
if errorlevel 1 (echo [건너뜀] 정션이 아닌 일반 폴더입니다: "%LINK%" & exit /b 0)

:: /s 를 붙이지 않고 연결만 삭제 (원본 Dat\prompts 는 유지)
rmdir "%LINK%"
if errorlevel 1 (echo [실패] 정션 삭제 실패: "%LINK%" & exit /b 1)

echo [완료] 정션을 삭제했습니다.
exit /b 0