#Requires -Version 5.1
#Requires -RunAsAdministrator

$BackupDir = Join-Path $PSScriptRoot "..\Backups"
if (-not (Test-Path $BackupDir)) { Write-Host "No Backups folder found."; return }

$Files = Get-ChildItem $BackupDir -Filter "*.reg"
if ($Files.Count -eq 0) { Write-Host "No .reg files found in $BackupDir"; return }

Write-Host "--- Restore Point Selection ---" -ForegroundColor Cyan
for ($i=0; $i -lt $Files.Count; $i++) {
    Write-Host "[$i] $($Files[$i].Name) ($($Files[$i].CreationTime))"
}

$Choice = Read-Host "`nEnter Index to Restore (c to cancel)"
if ($Choice -eq 'c') { return }

try {
    $Target = $Files[[int]$Choice].FullName
    Write-Host "[!] Restoring: $Target" -ForegroundColor Yellow
    reg import "$Target"
    Restart-Service kpssvc, TSGateway -Force -ErrorAction SilentlyContinue
    Write-Host "SUCCESS: Rollback complete." -ForegroundColor Green
} catch {
    Write-Host "Restoration failed. Invalid choice or file." -ForegroundColor Red
}