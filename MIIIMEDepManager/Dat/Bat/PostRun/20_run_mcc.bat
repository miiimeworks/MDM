@echo off
setlocal
set "MCC_EXE=D:\_Apps\_MIIIME\MIIIMEContactsheetCreator2\MIIIMEContactsheetCreator.exe"

if not exist "%MCC_EXE%" (
    echo [ERROR] MCC not found: %MCC_EXE%
    pause
    exit /b 1
)

tasklist /fi "imagename eq MIIIMEContactsheetCreator.exe" | find /i "MIIIMEContactsheetCreator" >nul
if not errorlevel 1 exit /b 0

start "" "%MCC_EXE%" --watch
