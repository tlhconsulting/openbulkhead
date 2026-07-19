param(
    [string]$Version = "1.0.0"
)

$ErrorActionPreference = "Stop"
$Root = Split-Path -Parent (Split-Path -Parent $MyInvocation.MyCommand.Path)
$Dist = Join-Path $Root "dist"
$Archive = Join-Path $Dist "OpenBulkhead-v$Version.zip"

New-Item -ItemType Directory -Force -Path $Dist | Out-Null
if (Test-Path $Archive) { Remove-Item $Archive -Force }

$Items = Get-ChildItem $Root -Force |
    Where-Object { $_.Name -notin @(".git", "build", "dist") }

Compress-Archive -Path $Items.FullName -DestinationPath $Archive
Write-Host "Created: $Archive"
