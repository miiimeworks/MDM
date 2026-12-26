@echo off
chcp 65001 >nul
echo 60초 후 시스템을 종료합니다. 취소하려면 CMD 에서 shutdown /a 를 입력하세요.
shutdown /s /t 60
exit /b 0
