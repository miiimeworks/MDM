@echo off
chcp 65001 >nul
echo ComfyUI 작업 큐 감시 중... (중단하려면 이 창을 닫으세요)

:CHECK
powershell -NoProfile -Command "try { $q = Invoke-RestMethod -Uri 'http://127.0.0.1:8188/queue' -ErrorAction Stop } catch { exit 1 }; if ($q.queue_running.Count -eq 0 -and $q.queue_pending.Count -eq 0) { exit 0 } else { exit 1 }"
if not errorlevel 1 goto DONE
timeout /t 30 /nobreak >nul
goto CHECK

:DONE
echo 모든 작업이 완료되었습니다.
exit /b 0
