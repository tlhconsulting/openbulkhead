$ErrorActionPreference = "Stop"

$Root = Split-Path -Parent (Split-Path -Parent $MyInvocation.MyCommand.Path)
$Model = Join-Path $Root "src\ob-pci-fullheight-usb3-v1.0.0.scad"
$Build = Join-Path $Root "build"
$Output = Join-Path $Build "openbulkhead-usb3-v1.0.0.stl"

if (-not (Get-Command openscad -ErrorAction SilentlyContinue)) {
    throw "OpenSCAD CLI was not found in PATH."
}

New-Item -ItemType Directory -Force -Path $Build | Out-Null
& openscad -o $Output $Model

if (-not (Test-Path $Output) -or (Get-Item $Output).Length -eq 0) {
    throw "OpenSCAD did not generate a valid STL."
}

Write-Host "Validated: $Output"
