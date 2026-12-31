========================================================================
             MIIIME Dep Manager (MDM™)
             ComfyUI Portable Dependency Manager
========================================================================

Manages dependency installation and launching for ComfyUI Windows Portable in one window.

ComfyUI 윈도우 포터블의 의존성 설치와 실행을 한 창에서 관리하는 도구입니다.

========================================================================
Key Features
========================================================================

1. Version Dir
    - Select the ComfyUI version Dir by drag and drop. The path is saved to the INI.

2. Install / Maintain / Pre-run / Post-run
    - Each category lists the bat files in its Dir (Dat/Bat/). Run checked runs checked items in order.
    - Maintain covers backup, restore, status check, update and temp cleanup.
    - Checked Pre-run items run automatically before ComfyUI starts.
    - Post-run works only while ComfyUI is running: queue wait, contact sheets, link removal, shutdown.

3. Run
    - Run ComfyUI starts ComfyUI. Right-click the button for other run files (legacy Manager).
    - Right-click Run checked to open a terminal (PowerShell or CMD).
    - Right-click a list to open the output, models, custom_nodes or MDM Dat Dir.
    - Open Dir opens the main Dir (right-click: Dir list). Open Web opens the ComfyUI page (right-click: server menu).

4. Portable Cache
    - Keeps download and temporary caches in one Dir outside the version Dir.

[주요 기능]

1. 버전 폴더
    - ComfyUI 버전 폴더를 드래그 앤 드롭으로 지정함. 경로는 INI 에 저장함.

2. 설치 / 유지보수 / 실행 전 / 실행 후
    - 카테고리별 폴더(Dat/Bat/)의 bat 를 표시하며, Run checked 는 체크한 항목을 차례로 실행함.
    - 유지보수(Maintain)는 백업, 복원, 상태 점검, 업데이트, 임시 파일 정리를 담당함.
    - 체크한 Pre-run 항목은 ComfyUI 실행 전에 자동으로 실행함.
    - Post-run 은 ComfyUI 실행 중에만 동작함: 큐 대기, 시트 생성, 링크 제거, 종료.

3. 실행
    - Run ComfyUI 로 실행함. 버튼을 우클릭하면 다른 실행 파일(레거시 매니저)을 고름.
    - Run checked 를 우클릭하면 터미널(PowerShell / CMD)을 엶.
    - 목록을 우클릭하면 output, models, custom_nodes, MDM 의 Dat 폴더를 열 수 있음.
    - Open Dir 는 기본 폴더를 엶 (우클릭: 폴더 목록). Open Web 은 ComfyUI 화면을 엶 (우클릭: 서버 메뉴).

4. 포터블 캐시
    - 다운로드 / 임시 캐시를 버전 폴더 밖의 한 폴더에 모음.

========================================================================
Usage
========================================================================

1. Drop the version Dir, choose a category, check tasks, then click Run checked.
2. Click Run ComfyUI. Checked Pre-run items run first.
3. Queue your jobs, then run the Post-run items. To shut down when done, check both 10_wait_queue.bat and 90_shutdown.bat.

1. 버전 폴더를 끌어다 놓고 카테고리에서 작업을 체크한 뒤 Run checked 를 누름.
2. Run ComfyUI 로 실행함. 체크한 Pre-run 항목이 먼저 실행됨.
3. 작업을 큐에 넣은 뒤 Post-run 항목을 실행함. 완료 후 종료하려면 10_wait_queue.bat 와 90_shutdown.bat 를 함께 체크함.

Requires Git (installed, or portable in Bin/Git or _MIIIMEBin/Git). Contact sheets need ffmpeg (Bin/ffmpeg/bin or _MIIIMEBin/ffmpeg/bin). The scripts in Dat/Bat/ and Dat/Run/ assume a specific Dir layout, so edit the paths for your setup. --debug records a full log.

Git 이 필요하며(설치본, 또는 Bin/Git / _MIIIMEBin/Git 의 포터블), 시트 생성에는 ffmpeg (Bin/ffmpeg/bin 또는 _MIIIMEBin/ffmpeg/bin)가 필요함. Dat/Bat/, Dat/Run/ 의 스크립트는 특정 폴더 구성을 전제하므로 환경에 맞게 경로를 수정해야 함. --debug 인수는 전체 로그를 기록함.

========================================================================
Configuration (MIIIMEDepManager.ini)
========================================================================

[Options]     	LogLevel        	: 0=Off, 1=DEBUG+ ... 4=ERROR. Default: 0
[Options]     	AlwaysOnTop     	: 1=keep the window on top. Default: 0
[Advanced]    	LogRotationSize 	: Maximum log size (bytes). Default: 5242880
[Directories] 	ComfyDir        	: ComfyUI version Dir. Default: ..\0.49.0
[Directories] 	CacheDir        	: Cache Dir. Default: {ComfyUI}\..\Temp
[Directories] 	DataDir         		: {Dat} Dir. Default: Dat
[Directories] 	InstallDir      		: Install tasks. Default: {Dat}\Bat\Install
[Directories] 	MaintainDir     	: Maintenance tasks. Default: {Dat}\Bat\Maintain
[Directories] 	PreRunDir       	: Pre-run tasks. Default: {Dat}\Bat\PreRun
[Directories] 	PostRunDir      	: Post-run tasks. Default: {Dat}\Bat\PostRun
[Directories] 	_MIIIMEEnvDir   	: Candidates for {_MIIIMEEnv}. Default: ..\_MIIIME\_MIIIMEEnv|...
[Directories] 	_MIIIMEBinDir   	: Candidates for {_MIIIMEBin}. Default: ..\_MIIIME\_MIIIMEBin|...
[Directories] 	FfmpegPath      	: ffmpeg Dir, falls back to Bin\ffmpeg\bin. Default: {_MIIIMEBin}\ffmpeg\bin
[Directories] 	GitPath         	: Git Dir, falls back to Bin\Git\cmd. Default: {_MIIIMEBin}\Git\cmd
[Terminal]    	RunPath         	: Terminal start Dir. Default: {ComfyUI}
[Run]         	MainRun         	: Run script. Default: {Dat}\Run\run_portable.bat
[OpenDir]     	MainDir         	: Dir for left click. Default: {Dat}
[OpenDir]     	Explorer        	: File manager (empty = Windows Explorer). Default: (empty)
[Menus]       	number          	: name|value in [Terminal] [Run] [OpenDir] [Web] (right-click menu)
[Web]         	URL, Browser    	: Page and browser for Open Web
Macros        	{ComfyUI}, {Dat}, {_MIIIMEEnv}, {_MIIIMEBin}
[Tasks]       	filename=1      	: checked at start / 파일명=1 이면 기본 체크 (Maintain 은 항상 해제)

========================================================================
File Organization
========================================================================

MIIIMEDepManager/
  ├─ MIIIMEDepManager.exe   	실행 파일 / Executable
  ├─ MIIIMEDepManager.ini   	설정 파일 / Configuration file
  ├─ Bin/                       		ffmpeg/bin, Git/cmd (PATH)
  ├─ Set/                       		원본 설정 파일 (선택) / Original.ini (optional)
  └─ Dat/
      ├─ Bat/
      │   ├─ Install/           		설치 작업 / Install tasks
      │   ├─ Maintain/          	유지보수 작업 / Maintenance tasks
      │   ├─ PreRun/            	실행 전 작업 / Pre-run tasks
      │   └─ PostRun/            	실행 후 작업 / Post-run tasks
      ├─ Run/                    	실행 / Run scripts
      └─ files/                  		복사할 파일 / Files to copy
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
Update		: 2026.12.31