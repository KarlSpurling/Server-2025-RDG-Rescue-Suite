#Requires -Version 5.1
#Requires -RunAsAdministrator

Write-Host "[*] Registering Server in 'RAS and IAS Servers' AD Group..." -ForegroundColor Yellow
try {
    netsh ras add registeredserver
    Write-Host "SUCCESS: Active Directory registration updated." -ForegroundColor Green
} catch {
    Write-Host "ERROR: Could not update AD registration. Check Domain Admin permissions." -ForegroundColor Red
}