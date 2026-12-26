@echo off
chcp 65001 >nul
shutdown /s /t 60
if errorlevel 1 (echo [실패] 종료를 예약하지 못했습니다. & exit /b 1)
echo 60초 후 시스템을 종료합니다.
choice /C C /N /M "취소하려면 C 키를 누르세요."
shutdown /a
echo 종료를 취소했습니다.
timeout /t 5 >nul
exit /b 0
