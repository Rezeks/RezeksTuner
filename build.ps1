# Builds dist\RezeksTuner.apbx from src\ (zip with the standard AME password "malte").
$ErrorActionPreference = 'Stop'
$root = $PSScriptRoot
$src = Join-Path $root 'src'
$dist = Join-Path $root 'dist'
$out = Join-Path $dist 'RezeksTuner.apbx'

$py = Get-Command python -ErrorAction SilentlyContinue
if ($py) {
    & python (Join-Path $root 'validate.py')
    if ($LASTEXITCODE -ne 0) { throw 'Validation failed' }
}

$7z = Join-Path $env:ProgramFiles '7-Zip\7z.exe'
if (-not (Test-Path $7z)) { throw '7-Zip not found' }

New-Item -ItemType Directory -Path $dist -Force | Out-Null
if (Test-Path $out) { Remove-Item $out -Force }

Push-Location $src
try {
    & $7z a -tzip -mx1 -pmalte $out '*' | Out-Null
    if ($LASTEXITCODE -ne 0) { throw "7z exit code $LASTEXITCODE" }
} finally { Pop-Location }

Write-Output "Built: $out"
