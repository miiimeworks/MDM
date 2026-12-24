========================================================================
             MIIIME Dep Manager (MDM™)
             ComfyUI Portable Dependency Manager
========================================================================

Manages dependency installation and launching for ComfyUI Windows Portable in one window.

ComfyUI 윈도우 포터블의 의존성 설치와 실행을 한 창에서 관리하는 도구입니다.

========================================================================
Key Features
========================================================================

1. Version Folder
    - Select the ComfyUI version folder by drag and drop. The path is saved to the INI.

2. Install / Maintain
    - Switches between two lists: Dat/bat/install/ and Dat/bat/maintain/. Checked items run in order.
    - Maintain covers backup, restore, status check, update and temp cleanup.
    - Asks whether to continue when a task returns an error code.

3. Run / Shutdown
    - Runs ComfyUI, or shuts down the PC when the queue is empty.
    - Opens the MDM Dat folder. Right-click a list to open the output, models or custom_nodes folder.

4. Portable Cache
    - Keeps download and temporary caches in one folder outside the version folder.

[주요 기능]

1. 버전 폴더
    - ComfyUI 버전 폴더를 드래그 앤 드롭으로 지정함. 경로는 INI 에 저장함.

2. 설치 / 유지보수
    - Dat/bat/install/ 과 Dat/bat/maintain/ 두 목록을 전환하며, 체크한 항목을 차례로 실행함.
    - 유지보수 목록은 백업, 복원, 상태 점검, 업데이트, 임시 파일 정리를 담당함.
    - 작업이 오류 코드를 반환하면 계속할지 확인함.

3. 실행 / 종료
    - ComfyUI 를 실행하거나, 큐가 비면 PC 를 종료함.
    - MDM 의 Dat 폴더를 염. 목록을 우클릭하면 output, models, custom_nodes 폴더를 열 수 있음.

4. 포터블 캐시
    - 다운로드 / 임시 캐시를 버전 폴더 밖의 한 폴더에 모음.

========================================================================
Usage
========================================================================

1. Drop the version folder, choose Install or Maintain, check tasks, then click Run checked.
2. Click Run ComfyUI. Queue your jobs before using Shutdown when done.

1. 버전 폴더를 끌어다 놓고 Install 또는 Maintain 에서 작업을 체크한 뒤 Run checked 를 누름.
2. Run ComfyUI 로 실행함. Shutdown when done 은 작업을 큐에 넣은 뒤 사용함.

Requires Git. The scripts in Dat/bat/ and Dat/run/ assume a specific folder layout, so edit the paths for your setup. --debug records a full log.

Git 이 필요함. Dat/bat/, Dat/run/ 의 스크립트는 특정 폴더 구성을 전제하므로 환경에 맞게 경로를 수정해야 함. --debug 인수는 전체 로그를 기록함.

========================================================================
Configuration (MIIIMEDepManager.ini)
========================================================================

LogLevel        : 0=Off 1=DEBUG+ 2=INFO+ 3=WARN+ 4=ERROR. Default: 0
LogRotationSize : Maximum log size in bytes / 로그 최대 크기. Default: 5242880
ComfyDir        : ComfyUI version folder / 버전 폴더. Default: ..\0.49.0
CacheDir        : Cache folder / 캐시 폴더. Default: ..\Temp
RunFile         : Run script in Dat/run/ / 실행 파일. Default: run_portable.bat
ShutdownFile    : Shutdown script in Dat/run/ / 종료 파일. Default: comfy_auto_shutdown.bat
[Tasks]         : filename=1 is checked at start / 파일명=1 이면 기본 체크

========================================================================
File Organization
========================================================================

MIIIMEDepManager/
  ├─ MIIIMEDepManager.exe        실행 파일 / Executable
  ├─ MIIIMEDepManager.ini        설정 파일 / Configuration file
  └─ Dat/
      ├─ bat/
      │   ├─ install/            설치 작업 / Install tasks
      │   └─ maintain/           유지보수 작업 / Maintenance tasks
      ├─ run/                    실행, 종료 / Run and shutdown scripts
      └─ files/                  복사할 파일 / Files to copy
______________________________________________________________________________________________________________________

This program was created with AutoIt. Some antivirus programs may incorrectly detect it as a virus.
본 프로그램은 AutoIt으로 제작되었습니다. 일부 백신이 바이러스로 오진 할 수 있습니다.

========================================================================
Disclaimer
========================================================================

Provided "AS IS", without warranty.
This is a private project. No technical support is provided.
본 프로그램은 "있는 그대로" 제공되며, 사용 중 발생하는 문제에 대해 제작자는 책임을 지지 않습니다.
기술 지원은 제공되지 않습니다.

Developer	: MIIIME 
Website		: https://www.miiime.com 
GitHub		: @miiimeworks 
Update		: 2026.12.23