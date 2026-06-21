@echo off
setlocal enabledelayedexpansion
for /f "delims=" %%i in ('powershell -command "Get-Date -Format 'yyyyMMdd_HHmmss'"') do set timestamp=%%i
plink.exe -ssh clus10.example.com -l admin -pw password -batch -m C:\Users\admin\Desktop\workspace\commands\commoncommands.txt > C:\Users\admin\Desktop\logs\Daily_Health_checks\2026\"clus10_healthcheck_!timestamp!.txt" 2>&1
endlocal