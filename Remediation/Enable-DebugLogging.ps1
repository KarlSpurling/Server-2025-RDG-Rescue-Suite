#Requires -Version 5.1
#Requires -RunAsAdministrator

$BackupDir = Join-Path $PSScriptRoot "..\Backups"
$Timestamp = Get-Date -Format "yyyyMMdd_HHmm"

# 1. Safety Check
if (-not (Test-Path $BackupDir)) { New-Item $BackupDir -ItemType Directory | Out-Null }

Write-Host "[*] Backing up current log levels..." -ForegroundColor Gray
reg export "HKLM\SOFTWARE\Microsoft\Windows NT\CurrentVersion\TerminalServerGateway\Config\Core" "$BackupDir\LogBackup_Core_$Timestamp.reg" /y | Out-Null
reg export "HKLM\SYSTEM\CurrentControlSet\Services\KPSSVC\Settings" "$BackupDir\LogBackup_KDC_$Timestamp.reg" /y | Out-Null

# 2. Set Verbose
Write-Host "[!] Enabling Maximum Trace Levels..." -ForegroundColor Red
Set-ItemProperty -Path "HKLM:\SOFTWARE\Microsoft\Windows NT\CurrentVersion\TerminalServerGateway\Config\Core" -Name "TraceLevel" -Value 5
Set-ItemProperty -Path "HKLM:\SYSTEM\CurrentControlSet\Services\KPSSVC\Settings" -Name "VerboseLogging" -Value 1

Restart-Service kpssvc, TSGateway -Force
Write-Host "Status: Verbose Logging Enabled." -ForegroundColor Cyan