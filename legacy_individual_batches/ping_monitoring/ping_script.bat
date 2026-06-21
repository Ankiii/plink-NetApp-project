@echo off
setlocal enabledelayedexpansion
for /f "delims=" %%i in ('powershell -command "Get-Date -Format 'yyyyMMdd_HHmmss'"') do set timestamp=%%i
SET "ServerList=C:\Users\admin\Desktop\workspace\ping_monitoring\all_IP_list.txt"
SET "LogFile=C:\Users\admin\Desktop\workspace\ping_monitoring\logs\all_IP_ping_results!timestamp!.txt"
FOR /F "usebackq delims=" %%a IN ("%ServerList%") DO (
  echo Processing %%a...
  ping -n 1 %%a | find "TTL=" > NUL
  IF !ERRORLEVEL! NEQ 0 (
    echo %%a is NOT reachable. >> %LogFile%
  ) ELSE (
    echo %%a is reachable. >> %LogFile%
    )
  )
  echo. >> %LogFile%
)
endlocal

