#Requires -Version 5.1
$BackupDir = Join-Path $PSScriptRoot "..\Backups"
if (-not (Test-Path $BackupDir)) { New-Item $BackupDir -ItemType Directory | Out-Null }

$RegPath = "HKLM:\SYSTEM\CurrentControlSet\Services\KPSSVC\Settings"
$Timestamp = Get-Date -Format "yyyyMMdd_HHmm"

try {
    reg export "HKLM\SYSTEM\CurrentControlSet\Services\KPSSVC\Settings" "$BackupDir\KDC_Fix_$Timestamp.reg" /y | Out-Null
    Set-ItemProperty -Path $RegPath -Name "LibNames" -Value @("kerberos.dll") -Type MultiString -ErrorAction Stop
    Restart-Service kpssvc -Force
    Write-Host "KDC Proxy Repaired." -ForegroundColor Green
} catch { Write-Host "Permission Denied: Registry write failed." -ForegroundColor Red }