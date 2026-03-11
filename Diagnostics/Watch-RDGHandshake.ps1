#Requires -Version 5.1
Param([string]$GatewayServer, [string]$DomainController)

Write-Host "[*] Validating connectivity to $DomainController..." -ForegroundColor Gray
if (-not (Test-Connection -ComputerName $DomainController -Count 1 -Quiet)) {
    Write-Host "FATAL: Domain Controller $DomainController is unreachable. Bailing." -ForegroundColor Red
    return
}

Write-Host "--- Monitoring Started (Ctrl+C to stop) ---" -ForegroundColor Cyan
$GwyQuery = "*[System[(EventID=200 or EventID=300 or EventID=312 or EventID=201 or EventID=301)]]"
$DCQuery  = "*[System[(EventID=4769)]]"
$SeenEvents = @{}

while ($true) {
    try {
        $GwyEvents = Invoke-Command -ComputerName $GatewayServer -ScriptBlock {
            Get-WinEvent -LogName 'Microsoft-Windows-TerminalServices-Gateway/Operational' -FilterXPath $using:GwyQuery -MaxEvents 5 -ErrorAction SilentlyContinue
        } -ErrorAction Stop

        $DCEvents = Invoke-Command -ComputerName $DomainController -ScriptBlock {
            Get-WinEvent -LogName 'Security' -FilterXPath $using:DCQuery -MaxEvents 5 -ErrorAction SilentlyContinue
        } -ErrorAction Stop

        foreach ($e in ($GwyEvents + $DCEvents)) {
            if ($e -and -not $SeenEvents.ContainsKey($e.RecordId)) {
                $msg = "[$($e.TimeCreated.ToString('HH:mm:ss'))] "
                if ($e.LogName -contains "Security") {
                    $status = $e.Properties[6].Value
                    if ($status -ne 0) { Write-Host "$msg [DC-FAIL] Kerberos Code $status" -ForegroundColor Red }
                } else {
                    $color = if ($e.Id -match '201|301') { "Red" } else { "Green" }
                    Write-Host "$msg [GWY-$($e.Id)] $($e.Message)" -ForegroundColor $color
                }
                $SeenEvents[$e.RecordId] = $true
            }
        }
    } catch { Write-Warning "Polling error: $($_.Exception.Message)"; return }
    Start-Sleep -Seconds 2
}