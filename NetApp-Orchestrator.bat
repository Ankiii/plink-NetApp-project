@echo off
setlocal enabledelayedexpansion

echo ==========================================
echo    NetApp Parallel Job Orchestrator
echo ==========================================

:: 1. Interactive Prompts
set /p logDir="Enter the directory to save logs (e.g., C:\Users\admin\Desktop\logs\2026): "
if not exist "%logDir%" mkdir "%logDir%"

set /p roUser="Enter the Read-Only Username: "
set /p roPass="Enter the Password: "

echo.
echo Select the type of job you want to run:
echo 1. Full Health Check (commoncommands.txt)
echo 2. System Stats (systemstatistics.txt)
echo 3. Trigger ASUP (Asup_cmd.txt)
set /p jobChoice="Enter option (1-3): "

:: 2. Set the payload file based on choice
if "%jobChoice%"=="1" set "commandFile=%~dp0commands\commoncommands.txt" & set "prefix=HealthCheck"
if "%jobChoice%"=="2" set "commandFile=%~dp0commands\systemstatistics.txt" & set "prefix=SysStat"
if "%jobChoice%"=="3" set "commandFile=%~dp0commands\Asup_cmd.txt" & set "prefix=ASUP"

:: 3. Generate ONE master timestamp for all parallel jobs
for /f "delims=" %%i in ('powershell -command "Get-Date -Format 'yyyyMMdd_HHmmss'"') do set timestamp=%%i

:: 4. Define the server list
set "serverList=%~dp0commands\servers\storageservers.txt"

echo.
echo Dispatching parallel jobs...
echo ------------------------------------------

:: 5. The Multithreaded Engine
for /f "usebackq delims=" %%a in ("%serverList%") do (
    echo Spawning independent thread for %%a...
    
    :: This replicates your exact "start cmd" logic, but does it dynamically for however many IPs are in the text file.
    :: We use /c instead of /k so the window automatically closes when that specific cluster's job finishes.
    start "NetApp_Job_%%a" cmd /c "echo y | plink.exe -ssh %%a -l %roUser% -pw %roPass% -batch -m "%commandFile%" > "%logDir%\%%a_%prefix%_%timestamp%.log" 2>&1"
)

echo ------------------------------------------
echo All jobs have been dispatched in the background!
echo You can close this window. The background windows will close automatically as each cluster finishes.
pause