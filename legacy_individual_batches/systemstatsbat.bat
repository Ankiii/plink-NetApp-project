@echo off
setlocal enabledelayedexpansion

rem Define the list of servers and the command file
set "servers=clus1 clus2 clus3 clus4 clus5 clus6 clus7 clus8 clus9 clus10 clus11 clus12 clus13 clus14 clus15 clus16 clus17 clus18 clus19 clus20 clus21 clus22 clus23 clus24 clus25"
set "commandFile=C:\Users\admin\Desktop\workspace\commands\systemstatistics.txt"
set "logDir=C:\Users\admin\Desktop\logs\Daily_Health_checks\systemstats"

rem Get the current timestamp
for /f "delims=" %%i in ('powershell -command "Get-Date -Format 'yyyyMMdd_HHmmss'"') do set timestamp=%%i

rem Create log directory if it doesn't exist
if not exist "%logDir%" (
    mkdir "%logDir%"
)

rem Loop through each server and execute commands
for %%s in (%servers%) do (
    set "logFile=%logDir%\sysstat_%%s_!timestamp!.log"
    echo Opening SSH session to %%s and logging to !logFile!
    
    rem Execute plink with the command file and log output
    plink -ssh admin@%%s -pw password -batch -m "%commandFile%" > "!logFile!" 2>&1
)

endlocal