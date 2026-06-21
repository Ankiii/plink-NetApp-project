@echo off
setlocal enabledelayedexpansion
for /f "delims=" %%i in ('powershell -command "Get-Date -Format 'yyyyMMdd_HHmmss'"') do set timestamp=%%i
SET "ServerList=C:\Users\admin\Desktop\workspace\commands\servers\storageservers.txt"
SET "LogFile=C:\Users\admin\Desktop\logs\Daily_Health_checks\ping\ping_results!timestamp!.txt"

IF EXIST "%LogFile%" DEL "%LogFile%"

echo Pinging servers and logging results to %LogFile%... >> %LogFile%
echo. >> %LogFile%

FOR /F "usebackq delims=" %%a IN ("%ServerList%") DO (
  echo Processing %%a...
  ping -n 1 %%a | find "TTL=" > NUL
  IF !ERRORLEVEL! NEQ 0 (
    echo %%a is NOT reachable. >> %LogFile%
  ) ELSE (
    for /f "tokens=2,3 delims=[]" %%b in ('ping -n 1 %%a') do (
      echo %%a is reachable. IP Address: %%b >> %LogFile%
    )
  )
  echo. >> %LogFile%
)

echo. >> %LogFile%
echo Finished pinging servers.  Results in %LogFile%
echo.
pause
exit