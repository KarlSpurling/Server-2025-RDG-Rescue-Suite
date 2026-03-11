#Requires -Version 5.1
#Requires -RunAsAdministrator

$ScriptDir = Split-Path -Parent $MyInvocation.MyCommand.Definition
Set-Location $ScriptDir

# Global Folder Prep
$RequiredFolders = @("$ScriptDir\Backups")
foreach ($Folder in $RequiredFolders) {
    if (-not (Test-Path $Folder)) {
        try { New-Item -Path $Folder -ItemType Directory -ErrorAction Stop | Out-Null }
        catch { Write-Error "Fatal: Could not create $Folder. Check permissions."; exit }
    }
}

Function Show-Menu {
    Clear-Host
    Write-Host "==============================================" -ForegroundColor Cyan
    Write-Host "   SERVER 2025 RD GATEWAY RESCUE SUITE v1.0   " -ForegroundColor Cyan
    Write-Host "==============================================" -ForegroundColor Cyan
    Write-Host "1. [AUDIT]   Run Health Check"
    Write-Host "2. [DEBUG]   Enable Verbose Logging"
    Write-Host "3. [QUIET]   Disable Verbose Logging"
    Write-Host "4. [WATCH]   Monitor Handshake (Live)"
    Write-Host "5. [FIX-KDC] Repair KDC Proxy LibNames"
    Write-Host "6. [FIX-AD]  Register Server in RAS/IAS"
    Write-Host "7. [EXPORT]  Package Logs for Support"
    Write-Host "8. [RESTORE] Rollback from a Backup File"
    Write-Host "Q. Quit"
    Write-Host "=============================================="
}

do {
    Show-Menu
    $Selection = Read-Host "Select an option"
    switch ($Selection) {
        '1' { & "$ScriptDir\Diagnostics\Invoke-RDG2025Audit.ps1" }
        '2' { & "$ScriptDir\Remediation\Enable-DebugLogging.ps1" }
        '3' { & "$ScriptDir\Remediation\Disable-DebugLogging.ps1" }
        '4' { 
                $dc = Read-Host "Enter Domain Controller Hostname"
                & "$ScriptDir\Diagnostics\Watch-RDGHandshake.ps1" -GatewayServer $env:COMPUTERNAME -DomainController $dc 
            }
        '5' { & "$ScriptDir\Remediation\Fix-KDCProxy.ps1" }
        '6' { & "$ScriptDir\Remediation\Fix-RASRegistration.ps1" }
        '7' { & "$ScriptDir\Diagnostics\Export-RDGDebugPackage.ps1" }
        '8' { & "$ScriptDir\Remediation\Restore-Backup.ps1" }
    }
    if ($Selection -ne 'q') { Read-Host "`nPress Enter to return to menu..." }
} while ($Selection -ne 'q' -and $Selection -ne 'Q')