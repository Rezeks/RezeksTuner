# Uninstall Microsoft Edge (Chromium) with its own setup.exe.
# EdgeWebView2 is NOT touched: other apps depend on it.
# Plain ASCII on purpose: Windows PowerShell 5.1 misreads BOM-less UTF-8.

$ErrorActionPreference = 'SilentlyContinue'

# Safety: never leave the system without a browser.
$chromePaths = @(
    (Join-Path $env:ProgramFiles 'Google\Chrome\Application\chrome.exe'),
    (Join-Path ${env:ProgramFiles(x86)} 'Google\Chrome\Application\chrome.exe'),
    (Join-Path $env:LOCALAPPDATA 'Google\Chrome\Application\chrome.exe')
)
if (-not ($chromePaths | Where-Object { Test-Path $_ })) {
    Write-Output 'WARNING: Google Chrome is not installed. Edge is kept so the system still has a browser.'
    exit 0
}

Get-Process -Name 'msedge', 'MicrosoftEdgeUpdate' | Stop-Process -Force

# Edge's setup refuses to uninstall outside the EEA unless this dev flag exists.
$devKey = 'HKLM:\SOFTWARE\WOW6432Node\Microsoft\EdgeUpdateDev'
New-Item -Path $devKey -Force | Out-Null
New-ItemProperty -Path $devKey -Name 'AllowUninstall' -Value '' -PropertyType String -Force | Out-Null

# setup.exe also checks that the legacy Edge stub exists. Create it only if missing,
# and remove only what we created.
$legacyDir = Join-Path $env:SystemRoot 'SystemApps\Microsoft.MicrosoftEdge_8wekyb3d8bbwe'
$legacyExe = Join-Path $legacyDir 'MicrosoftEdge.exe'
$createdStub = $false
if (-not (Test-Path $legacyExe)) {
    New-Item -Path $legacyDir -ItemType Directory -Force | Out-Null
    New-Item -Path $legacyExe -ItemType File -Force | Out-Null
    $createdStub = $true
}

$edgeRoot = Join-Path ${env:ProgramFiles(x86)} 'Microsoft\Edge\Application'
$setups = Get-ChildItem -Path $edgeRoot -Filter 'setup.exe' -Recurse
if (-not $setups) {
    Write-Output 'Edge setup.exe not found, nothing to uninstall.'
}
foreach ($setup in $setups) {
    Write-Output "Running $($setup.FullName)"
    Start-Process -FilePath $setup.FullName -ArgumentList '--uninstall', '--system-level', '--verbose-logging', '--force-uninstall' -Wait
}

if ($createdStub) { Remove-Item -Path $legacyExe -Force }
Remove-ItemProperty -Path $devKey -Name 'AllowUninstall' -Force

# Leftover shortcuts
$shortcuts = @(
    (Join-Path $env:PUBLIC 'Desktop\Microsoft Edge.lnk'),
    (Join-Path $env:ProgramData 'Microsoft\Windows\Start Menu\Programs\Microsoft Edge.lnk'),
    (Join-Path $env:APPDATA 'Microsoft\Internet Explorer\Quick Launch\User Pinned\TaskBar\Microsoft Edge.lnk')
)
foreach ($s in $shortcuts) { Remove-Item -Path $s -Force }

if (Test-Path (Join-Path $edgeRoot 'msedge.exe')) {
    Write-Output 'WARNING: Edge is still present. Uninstall was blocked by setup.exe.'
} else {
    Write-Output 'Edge removed.'
}
exit 0
