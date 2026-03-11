#Requires -Version 5.1
$Desktop = [Environment]::GetFolderPath("Desktop")
$Timestamp = Get-Date -Format "yyyyMMdd_HHmm"
$ExportPath = Join-Path $Desktop "RDG_Debug_$Timestamp"

try { New-Item -ItemType Directory -Path $ExportPath -ErrorAction Stop | Out-Null }
catch { Write-Host "Permission Error: Desktop unreachable." -ForegroundColor Red; return }

Get-WinEvent -LogName "System" -MaxEvents 100 | Export-Clixml (Join-Path $ExportPath "System.xml")
$ZipFile = "$Desktop\RDG_Bundle_$Timestamp.zip"
Compress-Archive -Path "$ExportPath\*" -DestinationPath $ZipFile -Force
Remove-Item $ExportPath -Recurse -Force
Write-Host "Package ready at: $ZipFile" -ForegroundColor Green
