#Requires -Version 5.1
Write-Host "--- RD Gateway 2025 Health Audit ---" -ForegroundColor Cyan

$kdcPath = "HKLM:\SYSTEM\CurrentControlSet\Services\KPSSVC\Settings"
try {
    $val = Get-ItemProperty -Path $kdcPath -ErrorAction Stop
    $lib = [string[]]$val.LibNames
    $kdcStatus = if ($lib -contains "kerberos.dll") { "PASS" } else { "FAIL: LibNames empty" }
} catch { $kdcStatus = "FAIL: Registry Key Missing" }

$binding = netsh http show sslcert ipport=0.0.0.0:443 | Out-String
$sslStatus = if ($binding -match "{ba195980-cd49-458b-9e23-c84ee0adcd75}") { "PASS" } else { "FAIL: Not bound" }

Write-Host "KDC Proxy: $kdcStatus"
Write-Host "SSL Port : $sslStatus"