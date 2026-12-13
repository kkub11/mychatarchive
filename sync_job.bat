@'
@echo off
set "LOG=C:\Tools\mychatarchive\data\sync.log"
echo --- Sync started %date% %time% as %username% --- >> "%LOG%"
net use \\192.168.1.137\mychatarchive /delete /y >nul 2>&1
net use \\192.168.1.137\mychatarchive /user:kanon xyzzy /persistent:no >> "%LOG%" 2>&1
if errorlevel 1 (
  echo --- Share login failed --- >> "%LOG%"
  exit /b 1
)
C:\Tools\mychatarchive\.venv\Scripts\mychatarchive.exe sync --embed --db C:\Tools\mychatarchive\data\archive.db >> "%LOG%" 2>&1
set "RC=%errorlevel%"
echo --- Exit code: %RC% --- >> "%LOG%"
exit /b %RC%
'@ | Set-Content C:\Tools\mychatarchive\sync_job.bat -Encoding ASCII
