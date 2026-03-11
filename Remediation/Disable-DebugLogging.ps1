#Requires -Version 5.1
#Requires -RunAsAdministrator

Write-Host "[*] Resetting Logging to Default Levels..." -ForegroundColor Green
Set-ItemProperty -Path "HKLM:\SOFTWARE\Microsoft\Windows NT\CurrentVersion\TerminalServerGateway\Config\Core" -Name "TraceLevel" -Value 2
Set-ItemProperty -Path "HKLM:\SYSTEM\CurrentControlSet\Services\KPSSVC\Settings" -Name "VerboseLogging" -Value 0

Restart-Service kpssvc, TSGateway -Force
Write-Host "Status: Logging reset to quiet mode." -ForegroundColor Gray