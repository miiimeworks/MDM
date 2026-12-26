@echo off
chcp 65001 >nul
setlocal
echo ComfyUI 작업 큐 감시 중... (중단하려면 이 창을 닫으세요)

set "MISS=0"
set "EMPTY=0"

:CHECK
powershell -NoProfile -Command "try { $q = Invoke-RestMethod -Uri 'http://127.0.0.1:8188/queue' -ErrorAction Stop } catch { exit 2 }; if ($q.queue_running.Count -eq 0 -and $q.queue_pending.Count -eq 0) { exit 0 } else { exit 1 }"
:: 2=접속 실패, 1=작업 중, 0=큐 비어 있음
if errorlevel 2 goto OFFLINE
if errorlevel 1 goto BUSY

:: 큐가 연속 2번 비어 있으면 완료
set "MISS=0"
set /a EMPTY+=1
if %EMPTY% GEQ 2 goto DONE
goto WAIT

:BUSY
set "MISS=0"
set "EMPTY=0"
goto WAIT

:OFFLINE
:: 접속 실패가 연속 10번(약 5분 이상)이면 중단. 뒤 작업(종료 등)은 실행되지 않음
set "EMPTY=0"
set /a MISS+=1
if %MISS% GEQ 10 goto LOST

:WAIT
timeout /t 30 /nobreak >nul
goto CHECK

:LOST
echo [중단] ComfyUI 에 접속할 수 없어 뒤 작업을 실행하지 않습니다.
exit /b 1

:DONE
echo 모든 작업이 완료되었습니다.
exit /b 0
