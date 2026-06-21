@echo off
setlocal enabledelayedexpansion
for /f "delims=" %%i in ('powershell -command "Get-Date -Format 'yyyyMMdd_HHmmss'"') do set timestamp=%%i
echo y | plink.exe -ssh clus1.example.com -l admin -pw password "row 0 ; node show -fields serial ; date ; exit ;" > C:\Users\admin\Desktop\logs\adhoc\"clus1_singlecommandadhoc_!timestamp!.txt" 2>&1
echo y | plink.exe -ssh clus2.example.com -l admin -pw password "row 0 ; node show -fields serial ; date ; exit ;" > C:\Users\admin\Desktop\logs\adhoc\"clus2_singlecommandadhoc_!timestamp!.txt" 2>&1
echo y | plink.exe -ssh clus3.example.com -l admin -pw password "row 0 ; node show -fields serial ; date ; exit ;" > C:\Users\admin\Desktop\logs\adhoc\"clus3_singlecommandadhoc_!timestamp!.txt" 2>&1
echo y | plink.exe -ssh clus4.example.com -l admin -pw password "row 0 ; node show -fields serial ; date ; exit ;" > C:\Users\admin\Desktop\logs\adhoc\"clus4_singlecommandadhoc_!timestamp!.txt" 2>&1
echo y | plink.exe -ssh clus5.example.com -l admin -pw password "row 0 ; node show -fields serial ; date ; exit ;" > C:\Users\admin\Desktop\logs\adhoc\"clus5_singlecommandadhoc_!timestamp!.txt" 2>&1
echo y | plink.exe -ssh clus6.example.com -l admin -pw password "row 0 ; node show -fields serial ; date ; exit ;" > C:\Users\admin\Desktop\logs\adhoc\"clus6_singlecommandadhoc_!timestamp!.txt" 2>&1
echo y | plink.exe -ssh clus7.example.com -l admin -pw password "row 0 ; node show -fields serial ; date ; exit ;" > C:\Users\admin\Desktop\logs\adhoc\"clus7_singlecommandadhoc_!timestamp!.txt" 2>&1
echo y | plink.exe -ssh clus8.example.com -l admin -pw password "row 0 ; node show -fields serial ; date ; exit ;" > C:\Users\admin\Desktop\logs\adhoc\"clus8_singlecommandadhoc_!timestamp!.txt" 2>&1
echo y | plink.exe -ssh clus9.example.com -l admin -pw password "row 0 ; node show -fields serial ; date ; exit ;" > C:\Users\admin\Desktop\logs\adhoc\"clus9_singlecommandadhoc_!timestamp!.txt" 2>&1
echo y | plink.exe -ssh clus10.example.com -l admin -pw password "row 0 ; node show -fields serial ; date ; exit ;" > C:\Users\admin\Desktop\logs\adhoc\"clus10_singlecommandadhoc_!timestamp!.txt" 2>&1
echo y | plink.exe -ssh clus11.example.com -l admin -pw password "row 0 ; node show -fields serial ; date ; exit ;" > C:\Users\admin\Desktop\logs\adhoc\"clus11_singlecommandadhoc_!timestamp!.txt" 2>&1
echo y | plink.exe -ssh clus12.example.com -l admin -pw password "row 0 ; node show -fields serial ; date ; exit ;" > C:\Users\admin\Desktop\logs\adhoc\"clus12_singlecommandadhoc_!timestamp!.txt" 2>&1
echo y | plink.exe -ssh clus13.example.com -l admin -pw password "row 0 ; node show -fields serial ; date ; exit ;" > C:\Users\admin\Desktop\logs\adhoc\"clus13_singlecommandadhoc_!timestamp!.txt" 2>&1
echo y | plink.exe -ssh clus14.example.com -l admin -pw password "row 0 ; node show -fields serial ; date ; exit ;" > C:\Users\admin\Desktop\logs\adhoc\"clus14_singlecommandadhoc_!timestamp!.txt" 2>&1
echo y | plink.exe -ssh clus15.example.com -l admin -pw password "row 0 ; node show -fields serial ; date ; exit ;" > C:\Users\admin\Desktop\logs\adhoc\"clus15_singlecommandadhoc_!timestamp!.txt" 2>&1
echo y | plink.exe -ssh clus16.example.com -l admin -pw password "row 0 ; node show -fields serial ; date ; exit ;" > C:\Users\admin\Desktop\logs\adhoc\"clus16_singlecommandadhoc_!timestamp!.txt" 2>&1
echo y | plink.exe -ssh clus17.example.com -l admin -pw password "row 0 ; node show -fields serial ; date ; exit ;" > C:\Users\admin\Desktop\logs\adhoc\"clus17_singlecommandadhoc_!timestamp!.txt" 2>&1
echo y | plink.exe -ssh clus18.example.com -l admin -pw password "row 0 ; node show -fields serial ; date ; exit ;" > C:\Users\admin\Desktop\logs\adhoc\"clus18_singlecommandadhoc_!timestamp!.txt" 2>&1
echo y | plink.exe -ssh clus19.example.com -l admin -pw password "row 0 ; node show -fields serial ; date ; exit ;" > C:\Users\admin\Desktop\logs\adhoc\"clus19_singlecommandadhoc_!timestamp!.txt" 2>&1
echo y | plink.exe -ssh clus20.example.com -l admin -pw password "row 0 ; node show -fields serial ; date ; exit ;" > C:\Users\admin\Desktop\logs\adhoc\"clus20_singlecommandadhoc_!timestamp!.txt" 2>&1
echo y | plink.exe -ssh clus21.example.com -l admin -pw password "row 0 ; node show -fields serial ; date ; exit ;" > C:\Users\admin\Desktop\logs\adhoc\"clus21_singlecommandadhoc_!timestamp!.txt" 2>&1
echo y | plink.exe -ssh clus22.example.com -l admin -pw password "row 0 ; node show -fields serial ; date ; exit ;" > C:\Users\admin\Desktop\logs\adhoc\"clus22_singlecommandadhoc_!timestamp!.txt" 2>&1
echo y | plink.exe -ssh clus23.example.com -l admin -pw password "row 0 ; node show -fields serial ; date ; exit ;" > C:\Users\admin\Desktop\logs\adhoc\"clus23_singlecommandadhoc_!timestamp!.txt" 2>&1
echo y | plink.exe -ssh clus24.example.com -l admin -pw password "row 0 ; node show -fields serial ; date ; exit ;" > C:\Users\admin\Desktop\logs\adhoc\"clus24_singlecommandadhoc_!timestamp!.txt" 2>&1
echo y | plink.exe -ssh clus25.example.com -l admin -pw password "row 0 ; node show -fields serial ; date ; exit ;" > C:\Users\admin\Desktop\logs\adhoc\"clus25_singlecommandadhoc_!timestamp!.txt" 2>&1
endlocal