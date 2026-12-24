@echo off
chcp 65001 >nul
echo ComfyUI 작업 큐 감시 중...
echo 모든 큐가 끝나고 대기 상태가 되면 60초 후 PC를 종료합니다.
echo (중단하려면 이 창을 닫으세요)
echo.

:CHECK
powershell -NoProfile -Command "try { $q = Invoke-RestMethod -Uri 'http://127.0.0.1:8188/queue' -ErrorAction Stop } catch { exit 1 }; if ($q.queue_running.Count -eq 0 -and $q.queue_pending.Count -eq 0) { exit 0 } else { exit 1 }"
if %errorlevel%==0 goto DONE
timeout /t 30 /nobreak >nul
goto CHECK

:DONE
echo 모든 작업이 완료되었습니다. 60초 후 시스템을 종료합니다.
echo 종료를 취소하려면 CMD에서 shutdown /a 를 입력하세요.
shutdown /s /t 60
pause

